package com.rag;

import com.domain.Foods;
import com.domain.RecipeFoods;
import com.domain.RecipeSteps;
import com.domain.Recipes;
import com.mapper.FoodsMapper;
import com.mapper.RecipeFoodsMapper;
import com.mapper.RecipeStepsMapper;
import com.mapper.RecipesMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.annotation.PostConstruct;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 向量数据初始化服务
 * 用于将现有数据库中的数据向量化并入库到Milvus
 */
@Slf4j
@Service
public class VectorDataInitService {

    @Autowired
    private RecipesMapper recipesMapper;

    @Autowired
    private FoodsMapper foodsMapper;

    @Autowired
    private RecipeFoodsMapper recipeFoodsMapper;

    @Autowired
    private RecipeStepsMapper recipeStepsMapper;

    @Autowired
    private RecipeRAGService recipeRAGService;

    @Autowired
    private FoodRAGService foodRAGService;

    @Autowired
    private VectorSearchService vectorSearchService;

    @Autowired
    private EmbeddingService embeddingService;

    private static final int BATCH_SIZE = 10; // 每批处理的数量

    /**
     * 初始化所有向量数据
     * 应用启动时自动执行
     */
    @PostConstruct
    public void init() {
        log.info("开始初始化向量数据...");
        try {
            // 延迟执行，等待Milvus连接就绪
            Thread.sleep(5000);
            initRecipeVectorsBatch();
            initFoodVectorsBatch();
            log.info("向量数据初始化完成");
        } catch (Exception e) {
            log.error("向量数据初始化失败: {}", e.getMessage(), e);
        }
    }

    /**
     * 批量初始化菜谱向量数据
     */
    public void initRecipeVectorsBatch() {
        log.info("开始批量初始化菜谱向量数据...");
        List<Recipes> recipes = recipesMapper.selectAll();
        int totalCount = 0;
        int successCount = 0;
        List<VectorSearchService.VectorData> batchData = new ArrayList<>();

        for (int i = 0; i < recipes.size(); i++) {
            Recipes recipe = recipes.get(i);
            try {
                // 获取菜谱食材
                List<RecipeFoods> recipeFoods = recipeFoodsMapper.selectByRecipeId(recipe.getId());
                String ingredients = recipeFoods.stream()
                        .map(RecipeFoods::getFoodName)
                        .collect(Collectors.joining("、"));

                // 获取菜谱步骤
                List<RecipeSteps> steps = recipeStepsMapper.selectByRecipeId(recipe.getId());
                String stepsText = steps.stream()
                        .map(s -> s.getStepOrder() + ". " + s.getDescription())
                        .collect(Collectors.joining("\n"));

                // 构建向量数据
                VectorSearchService.VectorData vectorData = buildRecipeVectorData(recipe, ingredients, stepsText);
                if (vectorData != null) {
                    batchData.add(vectorData);
                    successCount++;
                }

                // 批量插入
                if (batchData.size() >= BATCH_SIZE || i == recipes.size() - 1) {
                    if (!batchData.isEmpty()) {
                        vectorSearchService.insertVectors(MilvusCollectionManager.COLLECTION_RECIPE, batchData);
                        totalCount += batchData.size();
                        log.info("已批量插入 {} 条菜谱向量数据，累计 {}/{}", batchData.size(), totalCount, recipes.size());
                        batchData.clear();
                    }
                }
            } catch (Exception e) {
                log.error("菜谱 {} 向量化失败: {}", recipe.getName(), e.getMessage());
            }
        }

        log.info("菜谱向量数据初始化完成，共 {} 条，成功 {} 条", totalCount, successCount);
    }

    /**
     * 批量初始化食材向量数据
     */
    public void initFoodVectorsBatch() {
        log.info("开始批量初始化食材向量数据...");
        List<Foods> foods = foodsMapper.selectAll();
        int totalCount = 0;
        int successCount = 0;
        List<VectorSearchService.VectorData> batchData = new ArrayList<>();

        for (int i = 0; i < foods.size(); i++) {
            Foods food = foods.get(i);
            try {
                // 构建营养成分描述（简化版，实际应从food_nutrients表查询）
                String nutrients = "营养成分待补充";
                String effects = "功效待补充";

                // 构建向量数据
                VectorSearchService.VectorData vectorData = buildFoodVectorData(food, nutrients, effects);
                if (vectorData != null) {
                    batchData.add(vectorData);
                    successCount++;
                }

                // 批量插入
                if (batchData.size() >= BATCH_SIZE || i == foods.size() - 1) {
                    if (!batchData.isEmpty()) {
                        vectorSearchService.insertVectors(MilvusCollectionManager.COLLECTION_FOOD, batchData);
                        totalCount += batchData.size();
                        log.info("已批量插入 {} 条食材向量数据，累计 {}/{}", batchData.size(), totalCount, foods.size());
                        batchData.clear();
                    }
                }
            } catch (Exception e) {
                log.error("食材 {} 向量化失败: {}", food.getName(), e.getMessage());
            }
        }

        log.info("食材向量数据初始化完成，共 {} 条，成功 {} 条", totalCount, successCount);
    }

    /**
     * 构建菜谱向量数据
     */
    private VectorSearchService.VectorData buildRecipeVectorData(Recipes recipe, String ingredients, String stepsText) {
        try {
            StringBuilder contentBuilder = new StringBuilder();
            contentBuilder.append(recipe.getId()).append(" | ");
            contentBuilder.append("菜谱名称：").append(recipe.getName()).append(" | ");
            contentBuilder.append("菜系：").append(recipe.getCuisineType()).append(" | ");
            contentBuilder.append("烹饪方式：").append(recipe.getCookingMethod()).append(" | ");
            contentBuilder.append("难度：").append(recipe.getDifficulty()).append(" | ");
            contentBuilder.append("烹饪时间：").append(recipe.getCookingTime()).append("分钟 | ");
            contentBuilder.append("食材：").append(ingredients).append(" | ");
            contentBuilder.append("步骤：").append(stepsText).append(" | ");
            contentBuilder.append("描述：").append(recipe.getDescription());

            String content = contentBuilder.toString();
            List<Float> embedding = embeddingService.generateEmbedding(content);

            VectorSearchService.VectorData vectorData = new VectorSearchService.VectorData();
            vectorData.setId(recipe.getId());
            vectorData.setEntityId(recipe.getId());
            vectorData.setContentType("recipe_full");
            vectorData.setContentText(content);
            vectorData.setEmbedding(embedding);

            return vectorData;
        } catch (Exception e) {
            log.error("构建菜谱向量数据失败: {}", e.getMessage());
            return null;
        }
    }

    /**
     * 构建食材向量数据
     */
    private VectorSearchService.VectorData buildFoodVectorData(Foods food, String nutrients, String effects) {
        try {
            StringBuilder contentBuilder = new StringBuilder();
            contentBuilder.append(food.getId()).append(" | ");
            contentBuilder.append("食材名称：").append(food.getName()).append(" | ");
            contentBuilder.append("学名：").append(food.getScientificName()).append(" | ");
            contentBuilder.append("产地：").append(food.getOrigin()).append(" | ");
            contentBuilder.append("时令季节：").append(food.getSeason()).append(" | ");
            contentBuilder.append("适宜人群：").append(food.getSuitablePeople()).append(" | ");
            contentBuilder.append("禁忌人群：").append(food.getTabooPeople()).append(" | ");
            contentBuilder.append("描述：").append(food.getDescription()).append(" | ");
            contentBuilder.append("营养成分：").append(nutrients).append(" | ");
            contentBuilder.append("功效：").append(effects);

            String content = contentBuilder.toString();
            List<Float> embedding = embeddingService.generateEmbedding(content);

            VectorSearchService.VectorData vectorData = new VectorSearchService.VectorData();
            vectorData.setId(food.getId());
            vectorData.setEntityId(food.getId());
            vectorData.setContentType("food_full");
            vectorData.setContentText(content);
            vectorData.setEmbedding(embedding);

            return vectorData;
        } catch (Exception e) {
            log.error("构建食材向量数据失败: {}", e.getMessage());
            return null;
        }
    }

    /**
     * 手动触发重新初始化
     */
    public void reinitializeAll() {
        log.info("手动触发向量数据重新初始化...");
        initRecipeVectorsBatch();
        initFoodVectorsBatch();
    }
}
