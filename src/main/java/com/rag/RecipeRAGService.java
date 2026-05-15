package com.rag;

import com.domain.Recipes;
import com.mapper.RecipesMapper;
import com.service.FamilyService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Slf4j
@Service
public class RecipeRAGService {

    @Autowired
    private VectorSearchService vectorSearchService;

    @Autowired
    private RAGService ragService;

    @Autowired
    private RecipesMapper recipesMapper;

    @Autowired
    private EmbeddingService embeddingService;

    @Autowired
    private FamilyService familyService;

    private static final String SYSTEM_PROMPT_RECIPE = """
            你是一位专业的营养师和烹饪专家。基于提供的菜谱信息，为用户生成详细的烹饪指导。
            请包含以下内容：
            1. 详细的烹饪步骤（分步骤说明）
            2. 营养标注（热量、蛋白质、碳水化合物、脂肪等）
            3. 适配理由（为什么这道菜适合用户的需求）
            4. 食材替换建议（如有）
            5. 烹饪小贴士
            
            回答要专业、实用、易懂。
            """;

    /**
     * 智能菜谱推荐（RAG）- 基础版本
     * @param availableIngredients 现有食材
     * @param dietaryRestrictions 饮食禁忌
     * @param healthGoal 健康目标（减脂/增重/控糖等）
     * @param mealScene 用餐场景
     * @param topK 推荐数量
     * @return RAG生成的推荐结果
     */
    public List<RecipeRecommendation> recommendRecipesWithRAG(
            List<String> availableIngredients,
            List<String> dietaryRestrictions,
            String healthGoal,
            String mealScene,
            int topK) {
        return recommendRecipesWithRAG(null, availableIngredients, dietaryRestrictions, healthGoal, mealScene, topK);
    }

    /**
     * 智能菜谱推荐（RAG）- 结合家庭食材库存
     * @param userId 用户ID（用于获取家庭食材库存）
     * @param availableIngredients 现有食材（用户手动输入）
     * @param dietaryRestrictions 饮食禁忌
     * @param healthGoal 健康目标（减脂/增重/控糖等）
     * @param mealScene 用餐场景
     * @param topK 推荐数量
     * @return RAG生成的推荐结果
     */
    public List<RecipeRecommendation> recommendRecipesWithRAG(
            Long userId,
            List<String> availableIngredients,
            List<String> dietaryRestrictions,
            String healthGoal,
            String mealScene,
            int topK) {

        // 合并用户输入的食材和家庭食材库存
        List<String> allIngredients = new ArrayList<>();
        
        // 添加用户手动输入的食材
        if (availableIngredients != null && !availableIngredients.isEmpty()) {
            allIngredients.addAll(availableIngredients);
        }
        
        // 添加用户家庭食材库存中的食材
        if (userId != null) {
            try {
                List<String> familyFoods = familyService.getUserFamilyFoodNames(userId);
                if (familyFoods != null && !familyFoods.isEmpty()) {
                    allIngredients.addAll(familyFoods);
                    log.info("用户 {} 的家庭食材库存: {}", userId, familyFoods);
                }
            } catch (Exception e) {
                log.warn("获取用户家庭食材失败: {}", e.getMessage());
            }
        }

        // 构建查询文本
        StringBuilder queryBuilder = new StringBuilder();
        queryBuilder.append("推荐");
        if (healthGoal != null) {
            queryBuilder.append("适合").append(healthGoal).append("的");
        }
        queryBuilder.append("菜谱");
        if (mealScene != null) {
            queryBuilder.append("，用餐场景：").append(mealScene);
        }
        if (!allIngredients.isEmpty()) {
            // 去重
            List<String> uniqueIngredients = allIngredients.stream().distinct().collect(Collectors.toList());
            queryBuilder.append("，现有食材：").append(String.join("、", uniqueIngredients));
        }
        if (dietaryRestrictions != null && !dietaryRestrictions.isEmpty()) {
            queryBuilder.append("，饮食禁忌：").append(String.join("、", dietaryRestrictions));
        }

        String queryText = queryBuilder.toString();
        log.info("菜谱推荐查询: {}", queryText);

        // 向量检索Top-K菜谱
        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_RECIPE,
                queryText,
                topK * 2  // 检索更多，后续过滤
        );

        // 获取菜谱详情并生成RAG回复
        List<RecipeRecommendation> recommendations = new ArrayList<>();
        for (VectorSearchService.SearchResult result : searchResults) {
            try {
                Long recipeId = Long.parseLong(result.getContent().split("\\|")[0].trim());
                Recipes recipe = recipesMapper.selectByPrimaryKey(recipeId);

                if (recipe != null) {
                    // 使用RAG生成详细推荐
                    String ragResponse = generateRecipeRAGResponse(recipe, queryText, result.getContent());

                    RecipeRecommendation recommendation = new RecipeRecommendation();
                    recommendation.setRecipeId(recipeId);
                    recommendation.setRecipeName(recipe.getName());
                    recommendation.setCoverImageUrl(recipe.getCoverImageUrl());
                    recommendation.setMatchScore(result.getScore());
                    recommendation.setRagGeneratedContent(ragResponse);
                    recommendations.add(recommendation);

                    if (recommendations.size() >= topK) {
                        break;
                    }
                }
            } catch (Exception e) {
                log.error("处理菜谱推荐失败: {}", e.getMessage());
            }
        }

        return recommendations;
    }

    /**
     * 为菜谱生成RAG详细内容
     */
    private String generateRecipeRAGResponse(Recipes recipe, String userQuery, String retrievedContext) {
        String userPrompt = String.format("""
                菜谱信息：%s
                
                用户需求：%s
                
                请生成详细的烹饪指导。
                """, retrievedContext, userQuery);

        return ragService.generateRAGResponse(SYSTEM_PROMPT_RECIPE, userPrompt,
                List.of(retrievedContext));
    }

    /**
     * 语义搜索菜谱
     */
    public List<RecipeRecommendation> semanticSearchRecipes(String query, int topK) {
        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_RECIPE,
                query,
                topK
        );

        return searchResults.stream()
                .map(result -> {
                    RecipeRecommendation rec = new RecipeRecommendation();
                    try {
                        Long recipeId = Long.parseLong(result.getContent().split("\\|")[0].trim());
                        Recipes recipe = recipesMapper.selectByPrimaryKey(recipeId);
                        if (recipe != null) {
                            rec.setRecipeId(recipeId);
                            rec.setRecipeName(recipe.getName());
                            rec.setCoverImageUrl(recipe.getCoverImageUrl());
                            rec.setMatchScore(result.getScore());
                            rec.setRagGeneratedContent(result.getContent());
                        }
                    } catch (Exception e) {
                        log.error("解析菜谱ID失败: {}", e.getMessage());
                    }
                    return rec;
                })
                .filter(r -> r.getRecipeId() != null)
                .collect(Collectors.toList());
    }

    /**
     * 将菜谱数据向量化并入库
     */
    public void indexRecipeToVectorDB(Recipes recipe, String ingredients, String steps) {
        try {
            // 构建菜谱文本描述
            StringBuilder contentBuilder = new StringBuilder();
            contentBuilder.append(recipe.getId()).append(" | ");
            contentBuilder.append("菜谱名称：").append(recipe.getName()).append(" | ");
            contentBuilder.append("描述：").append(recipe.getDescription()).append(" | ");
            contentBuilder.append("烹饪方式：").append(recipe.getCookingMethod()).append(" | ");
            contentBuilder.append("难度：").append(getDifficultyText(recipe.getDifficulty())).append(" | ");
            contentBuilder.append("适合目标：").append(getDietGoalText(recipe.getSuitableDiet())).append(" | ");
            contentBuilder.append("菜系：").append(recipe.getCuisineType()).append(" | ");
            contentBuilder.append("热量：").append(recipe.getTotalCalories()).append("大卡 | ");
            contentBuilder.append("食材：").append(ingredients).append(" | ");
            contentBuilder.append("步骤：").append(steps);

            String content = contentBuilder.toString();
            List<Float> embedding = embeddingService.generateEmbedding(content);

            VectorSearchService.VectorData vectorData = new VectorSearchService.VectorData();
            vectorData.setId(recipe.getId());
            vectorData.setEntityId(recipe.getId());
            vectorData.setContentType("recipe_full");
            vectorData.setContentText(content);
            vectorData.setEmbedding(embedding);

            vectorSearchService.insertVectors(MilvusCollectionManager.COLLECTION_RECIPE,
                    List.of(vectorData));

            log.info("菜谱 {} 向量入库成功", recipe.getName());
        } catch (Exception e) {
            log.error("菜谱向量化失败: {}", e.getMessage(), e);
        }
    }

    private String getDifficultyText(Byte difficulty) {
        if (difficulty == null) return "未知";
        switch (difficulty) {
            case 1: return "简单";
            case 2: return "中等";
            case 3: return "困难";
            default: return "未知";
        }
    }

    private String getDietGoalText(Byte goal) {
        if (goal == null) return "普通";
        switch (goal) {
            case 1: return "减脂";
            case 2: return "增重";
            case 3: return "维持健康";
            default: return "普通";
        }
    }

    /**
     * 菜谱推荐结果
     */
    public static class RecipeRecommendation {
        private Long recipeId;
        private String recipeName;
        private String coverImageUrl;
        private double matchScore;
        private String ragGeneratedContent;

        public Long getRecipeId() { return recipeId; }
        public void setRecipeId(Long recipeId) { this.recipeId = recipeId; }
        public String getRecipeName() { return recipeName; }
        public void setRecipeName(String recipeName) { this.recipeName = recipeName; }
        public String getCoverImageUrl() { return coverImageUrl; }
        public void setCoverImageUrl(String coverImageUrl) { this.coverImageUrl = coverImageUrl; }
        public double getMatchScore() { return matchScore; }
        public void setMatchScore(double matchScore) { this.matchScore = matchScore; }
        public String getRagGeneratedContent() { return ragGeneratedContent; }
        public void setRagGeneratedContent(String ragGeneratedContent) { this.ragGeneratedContent = ragGeneratedContent; }
    }
}
