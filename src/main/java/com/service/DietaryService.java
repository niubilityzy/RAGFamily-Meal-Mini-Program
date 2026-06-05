package com.service;

import com.algorithm.CollaborativeFiltering;
import com.algorithm.NutritionCalculator;
import com.common.BusinessException;
import com.domain.*;
import com.mapper.*;
import com.rag.RAGService;
import cn.hutool.json.JSONUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.*;

@Slf4j
@Service
public class DietaryService {

    @Autowired
    private FoodsMapper foodsMapper;

    @Autowired
    private RecipesMapper recipesMapper;

    @Autowired
    private DietRecordsMapper dietRecordsMapper;

    @Autowired
    private UsersMapper usersMapper;

    @Autowired
    private DietRecordDetailsMapper dietRecordDetailsMapper;

    @Autowired
    private RecipeStepsMapper recipeStepsMapper;

    @Autowired
    private RecipeFoodsMapper recipeFoodsMapper;

    @Autowired
    private DietRecordNutrientsMapper dietRecordNutrientsMapper;

    @Autowired
    private RAGService ragService;

    public List<Foods> getFoodList(Long categoryId, String keyword) {
        return foodsMapper.selectByCondition(keyword, categoryId, null);
    }

    public Foods getFoodDetail(Long foodId) {
        Foods food = foodsMapper.selectByPrimaryKey(foodId);
        if (food == null) {
            throw new BusinessException("食材不存在");
        }
        return food;
    }

    public List<Recipes> getRecipeList(Integer difficulty, Byte suitableDiet, String keyword) {
        return recipesMapper.selectByCondition(keyword, difficulty, suitableDiet);
    }

    public Recipes getRecipeDetail(Long recipeId) {
        Recipes recipe = recipesMapper.selectByPrimaryKey(recipeId);
        if (recipe == null) {
            throw new BusinessException("菜谱不存在");
        }
        // 查询菜谱步骤
        List<RecipeSteps> steps = recipeStepsMapper.selectByRecipeId(recipeId);
        recipe.setSteps(steps);
        return recipe;
    }

    public NutritionCalculator.NutrientNeeds calculateNutrientNeeds(Long userId) {
        Users user = usersMapper.selectByPrimaryKey(userId);
        if (user == null) {
            throw new BusinessException("用户不存在");
        }
        if (user.getHeight() == null || user.getWeight() == null || user.getAge() == null || user.getGender() == null) {
            throw new BusinessException("请先完善个人信息");
        }
        String genderStr = user.getGender() == 1 ? "male" : "female";
        return NutritionCalculator.calculateNutrientNeeds(
                genderStr,
                user.getAge(),
                user.getHeight(),
                user.getWeight(),
                user.getActivityLevel() != null ? user.getActivityLevel().intValue() : 1
        );
    }

    /**
     * 从饮食记录构建用户-菜谱评分矩阵
     * 使用隐式评分：基于用户消费菜谱的频率
     * @return 用户-菜谱评分映射
     */
    private Map<Long, Map<Long, Double>> buildUserRecipeRatings() {
        List<DietRecordDetails> allConsumptions = dietRecordDetailsMapper.selectAllRecipeConsumption();
        
        Map<Long, Map<Long, Integer>> userRecipeCounts = new HashMap<>();
        for (DietRecordDetails detail : allConsumptions) {
            Long userId = getRecordUserId(detail.getRecordId());
            if (userId == null || detail.getRecipeId() == null) {
                continue;
            }
            
            userRecipeCounts
                .computeIfAbsent(userId, k -> new HashMap<>())
                .merge(detail.getRecipeId(), 1, Integer::sum);
        }
        
        Map<Long, Map<Long, Double>> userRecipeRatings = new HashMap<>();
        for (Map.Entry<Long, Map<Long, Integer>> userEntry : userRecipeCounts.entrySet()) {
            Long userId = userEntry.getKey();
            Map<Long, Double> ratings = new HashMap<>();
            
            for (Map.Entry<Long, Integer> recipeEntry : userEntry.getValue().entrySet()) {
                Long recipeId = recipeEntry.getKey();
                int count = recipeEntry.getValue();
                double rating = 1 + Math.log(count) / Math.log(2);
                ratings.put(recipeId, rating);
            }
            
            userRecipeRatings.put(userId, ratings);
        }
        
        return userRecipeRatings;
    }
    
    /**
     * 根据记录ID获取用户ID
     */
    private Long getRecordUserId(Long recordId) {
        DietRecords record = dietRecordsMapper.selectByPrimaryKey(recordId);
        return record != null ? record.getUserId() : null;
    }

    public List<Long> getRecommendRecipes(Long userId) {
        Map<Long, Map<Long, Double>> userRecipeRatings = buildUserRecipeRatings();
        
        List<Recipes> allRecipes = recipesMapper.selectAll();
        List<Long> allRecipeIds = new ArrayList<>();
        for (Recipes recipe : allRecipes) {
            allRecipeIds.add(recipe.getId());
        }

        CollaborativeFiltering.RecommendResult result = CollaborativeFiltering.recommendRecipes(
                userRecipeRatings,
                userId,
                allRecipeIds,
                10
        );

        if (result.getRecommendedRecipeIds().isEmpty()) {
            return getPopularRecipes(allRecipeIds, 10);
        }
        return result.getRecommendedRecipeIds();
    }
    
    /**
     * 获取热门菜谱作为降级推荐
     */
    private List<Long> getPopularRecipes(List<Long> allRecipeIds, int topN) {
        Map<Long, Map<Long, Double>> userRecipeRatings = buildUserRecipeRatings();
        
        Map<Long, Double> recipeTotalScores = new HashMap<>();
        Map<Long, Integer> recipeCounts = new HashMap<>();
        
        for (Map<Long, Double> ratings : userRecipeRatings.values()) {
            for (Map.Entry<Long, Double> entry : ratings.entrySet()) {
                Long recipeId = entry.getKey();
                Double rating = entry.getValue();
                recipeTotalScores.merge(recipeId, rating, Double::sum);
                recipeCounts.merge(recipeId, 1, Integer::sum);
            }
        }
        
        List<Map.Entry<Long, Double>> sortedRecipes = new ArrayList<>();
        for (Long recipeId : recipeTotalScores.keySet()) {
            double avgScore = recipeTotalScores.get(recipeId) / recipeCounts.get(recipeId);
            sortedRecipes.add(new AbstractMap.SimpleEntry<>(recipeId, avgScore));
        }
        
        sortedRecipes.sort((a, b) -> b.getValue().compareTo(a.getValue()));
        
        List<Long> result = new ArrayList<>();
        for (int i = 0; i < Math.min(topN, sortedRecipes.size()); i++) {
            result.add(sortedRecipes.get(i).getKey());
        }
        
        return result;
    }

    // nutrients表中的营养成分ID（与init.sql初始化数据对应）
    private static final long NUTRIENT_ID_PROTEIN = 2L;
    private static final long NUTRIENT_ID_FAT = 3L;
    private static final long NUTRIENT_ID_CARB = 4L;

    public void addDietRecord(Long userId, DietRecords record) {
        record.setUserId(userId);
        record.setCreatedTime(new Date());

        // 1. 插入饮食记录主表
        dietRecordsMapper.insertSelective(record);

        // 2. 调用AI估算营养素，写入 diet_record_nutrients 关联表
        try {
            Map<String, BigDecimal> nutrients = estimateNutrients(record);
            if (nutrients != null) {
                Date now = new Date();
                insertNutrientRecord(record.getId(), NUTRIENT_ID_PROTEIN, nutrients.get("protein"), now);
                insertNutrientRecord(record.getId(), NUTRIENT_ID_FAT, nutrients.get("fat"), now);
                insertNutrientRecord(record.getId(), NUTRIENT_ID_CARB, nutrients.get("carbs"), now);
            }
        } catch (Exception e) {
            log.warn("AI营养素估算失败，仅保存热量数据: {}", e.getMessage());
        }
    }

    private void insertNutrientRecord(Long recordId, Long nutrientId, BigDecimal intake, Date now) {
        if (intake == null) return;
        DietRecordNutrients drn = new DietRecordNutrients();
        drn.setRecordId(recordId);
        drn.setNutrientId(nutrientId);
        drn.setIntake(intake);
        drn.setCreatedTime(now);
        drn.setUpdatedTime(now);
        dietRecordNutrientsMapper.insertSelective(drn);
    }

    /**
     * 调用AI估算一餐的蛋白质、碳水、脂肪含量
     */
    private Map<String, BigDecimal> estimateNutrients(DietRecords record) {
        StringBuilder foodDesc = new StringBuilder();

        // 如果关联了菜谱，获取菜谱及食材信息
        if (record.getRecipeId() != null) {
            Recipes recipe = recipesMapper.selectByPrimaryKey(record.getRecipeId());
            if (recipe != null) {
                foodDesc.append("菜谱: ").append(recipe.getName());
                if (recipe.getDescription() != null) {
                    foodDesc.append("，").append(recipe.getDescription());
                }
                if (recipe.getCuisineType() != null) {
                    foodDesc.append("，菜系: ").append(recipe.getCuisineType());
                }
                if (recipe.getCookingMethod() != null) {
                    foodDesc.append("，烹饪方式: ").append(recipe.getCookingMethod());
                }

                // 获取食材列表
                List<RecipeFoods> foods = recipeFoodsMapper.selectByRecipeId(recipe.getId());
                if (foods != null && !foods.isEmpty()) {
                    foodDesc.append("\n食材组成: ");
                    for (int i = 0; i < foods.size(); i++) {
                        RecipeFoods rf = foods.get(i);
                        if (i > 0) foodDesc.append("、");
                        foodDesc.append(rf.getFoodName() != null ? rf.getFoodName() : "食材" + rf.getFoodId());
                        if (rf.getQuantity() != null) {
                            foodDesc.append(rf.getQuantity()).append(rf.getUnit() != null ? rf.getUnit() : "克");
                        }
                    }
                }
            }
        }

        // 如果有备注，补充说明
        if (record.getNotes() != null && !record.getNotes().isEmpty()) {
            if (foodDesc.length() > 0) foodDesc.append("\n");
            foodDesc.append("备注: ").append(record.getNotes());
        }

        // 如果没有任何食物描述信息，无法估算
        if (foodDesc.length() == 0) {
            return null;
        }

        String calories = record.getTotalCalories() != null ? record.getTotalCalories().toPlainString() : "未知";

        String systemPrompt = "你是一位专业的营养师。用户会提供一顿饭的食物信息和总热量，请按正常一餐的量估算这顿饭的蛋白质(克)、碳水化合物(克)、脂肪(克)含量。\n\n"
                + "请严格返回以下JSON格式，不要包含任何其他文字:\n"
                + "{\"protein\": 数值, \"carbs\": 数值, \"fat\": 数值}\n\n"
                + "注意: 蛋白质+碳水+脂肪对应的热量之和应与总热量基本一致(1g蛋白质=4大卡, 1g碳水=4大卡, 1g脂肪=9大卡)。";

        String userQuery = "食物信息: " + foodDesc.toString() + "\n总热量: " + calories + "大卡\n请估算这顿饭的蛋白质、碳水、脂肪含量。";

        String response = ragService.generateStructuredResponse(systemPrompt, userQuery, Collections.emptyList());

        // 解析JSON响应
        String jsonStr = response.trim();
        // 提取JSON部分（兼容AI返回包含```json```包裹的情况）
        int jsonStart = jsonStr.indexOf("{");
        int jsonEnd = jsonStr.lastIndexOf("}");
        if (jsonStart >= 0 && jsonEnd > jsonStart) {
            jsonStr = jsonStr.substring(jsonStart, jsonEnd + 1);
        }

        Map<String, BigDecimal> result = new HashMap<>();
        cn.hutool.json.JSONObject json = JSONUtil.parseObj(jsonStr);
        result.put("protein", BigDecimal.valueOf(json.getDouble("protein")));
        result.put("carbs", BigDecimal.valueOf(json.getDouble("carbs")));
        result.put("fat", BigDecimal.valueOf(json.getDouble("fat")));

        log.info("AI营养素估算成功 - 菜谱ID:{}, 热量:{}, 蛋白质:{}, 碳水:{}, 脂肪:{}",
                record.getRecipeId(), calories, result.get("protein"), result.get("carbs"), result.get("fat"));

        return result;
    }

    public List<DietRecords> getDietRecordList(Long userId, Date startDate, Date endDate) {
        // 如果提供了时间范围，则按时间范围查询
        if (startDate != null && endDate != null) {
            return dietRecordsMapper.selectByUserIdAndDateRange(userId, startDate, endDate);
        }
        // 否则查询所有记录
        return dietRecordsMapper.selectByUserId(userId);
    }
}
