package com.service;

import com.algorithm.CollaborativeFiltering;
import com.algorithm.NutritionCalculator;
import com.common.BusinessException;
import com.domain.*;
import com.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;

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

    public void addDietRecord(Long userId, DietRecords record) {
        record.setUserId(userId);
        record.setCreatedTime(new Date());
        dietRecordsMapper.insertSelective(record);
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
