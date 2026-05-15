package com.controller;

import com.common.Result;
import com.rag.*;
import com.vo.TodayNutritionAnalysisVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.math.BigDecimal;
import java.util.Arrays;
import java.util.List;

@RestController
@RequestMapping("/rag")
public class RAGController {

    @Autowired
    private RecipeRAGService recipeRAGService;

    @Autowired
    private FoodRAGService foodRAGService;

    @Autowired
    private DietPlanRAGService dietPlanRAGService;

    @Autowired
    private ReminderRAGService reminderRAGService;

    @Autowired
    private HealthReportRAGService healthReportRAGService;

    @Autowired
    private FamilyRAGService familyRAGService;

    @Autowired
    private SimpleCollaborativeService simpleCollaborativeService;

    // ==================== 菜谱智能推荐 ====================

    @PostMapping("/recipe/recommend")
    public Result<List<RecipeRAGService.RecipeRecommendation>> recommendRecipesWithRAG(
            HttpServletRequest request,
            @RequestBody RecipeRecommendRequest recommendRequest) {
        Long userId = (Long) request.getAttribute("userId");
        List<RecipeRAGService.RecipeRecommendation> recommendations =
                recipeRAGService.recommendRecipesWithRAG(
                        userId,
                        recommendRequest.getAvailableIngredients(),
                        recommendRequest.getDietaryRestrictions(),
                        recommendRequest.getHealthGoal(),
                        recommendRequest.getMealScene(),
                        recommendRequest.getTopK() != null ? recommendRequest.getTopK() : 5
                );
        return Result.success(recommendations);
    }

    @GetMapping("/recipe/search")
    public Result<List<RecipeRAGService.RecipeRecommendation>> semanticSearchRecipes(
            @RequestParam String query,
            @RequestParam(defaultValue = "5") int topK) {
        List<RecipeRAGService.RecipeRecommendation> results =
                recipeRAGService.semanticSearchRecipes(query, topK);
        return Result.success(results);
    }

    // ==================== 食材语义检索 ====================

    @GetMapping("/food/search")
    public Result<List<FoodRAGService.FoodSearchResult>> semanticSearchFoods(
            @RequestParam String query,
            @RequestParam(defaultValue = "5") int topK) {
        List<FoodRAGService.FoodSearchResult> results =
                foodRAGService.semanticSearchFoods(query, topK);
        return Result.success(results);
    }

    @GetMapping("/food/search-by-context")
    public Result<List<FoodRAGService.FoodSearchResult>> searchFoodsByContext(
            @RequestParam(required = false) String season,
            @RequestParam(required = false) String targetGroup,
            @RequestParam(required = false) String condition,
            @RequestParam(defaultValue = "5") int topK) {
        List<FoodRAGService.FoodSearchResult> results =
                foodRAGService.searchFoodsByContext(season, targetGroup, condition, topK);
        return Result.success(results);
    }

    // ==================== 个性化膳食方案 ====================

    @PostMapping("/diet-plan/generate")
    public Result<DietPlanRAGService.DietPlan> generateDietPlan(
            HttpServletRequest request,
            @RequestBody DietPlanRequest planRequest) {
        Long userId = (Long) request.getAttribute("userId");
        DietPlanRAGService.DietPlan plan = dietPlanRAGService.generatePersonalizedDietPlan(
                userId,
                planRequest.getDietaryRestrictions(),
                planRequest.getPreferences()
        );
        return Result.success(plan);
    }

    @PostMapping("/diet-plan/weekly")
    public Result<DietPlanRAGService.WeeklyDietPlan> generateWeeklyDietPlan(
            HttpServletRequest request,
            @RequestBody WeeklyPlanRequest planRequest) {
        Long userId = (Long) request.getAttribute("userId");
        DietPlanRAGService.WeeklyDietPlan plan = dietPlanRAGService.generateWeeklyDietPlan(
                userId,
                planRequest.getDietaryRestrictions()
        );
        return Result.success(plan);
    }

    @PostMapping("/diet-plan/nutrition-gap")
    public Result<DietPlanRAGService.NutritionGapAnalysis> analyzeNutritionGap(
            HttpServletRequest request,
            @RequestBody NutritionGapRequest gapRequest) {
        Long userId = (Long) request.getAttribute("userId");
        DietPlanRAGService.NutritionGapAnalysis analysis =
                dietPlanRAGService.analyzeNutritionGap(
                        userId,
                        gapRequest.getCurrentProtein(),
                        gapRequest.getCurrentCarbs(),
                        gapRequest.getCurrentFat(),
                        gapRequest.getCurrentCalories()
                );
        return Result.success(analysis);
    }

    /**
     * 分析今日营养摄入情况（自动从数据库获取今日饮食记录）
     */
    @GetMapping("/diet-plan/today-analysis")
    public Result<TodayNutritionAnalysisVO> analyzeTodayNutrition(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        TodayNutritionAnalysisVO analysis = dietPlanRAGService.analyzeTodayNutrition(userId);
        return Result.success(analysis);
    }

    // ==================== 智能提醒 ====================

    @PostMapping("/reminder/daily")
    public Result<List<ReminderRAGService.Reminder>> generateDailyReminders(
            HttpServletRequest request,
            @RequestBody DailyReminderRequest reminderRequest) {
        Long userId = (Long) request.getAttribute("userId");
        String userName = (String) request.getAttribute("userName");

        List<ReminderRAGService.Reminder> reminders = reminderRAGService.generateDailyReminders(
                userId,
                userName != null ? userName : "用户",
                reminderRequest.getProteinGap(),
                reminderRequest.getCarbsGap(),
                reminderRequest.getFatGap(),
                reminderRequest.getCaloriesGap(),
                reminderRequest.getExpiringFoods()
        );
        return Result.success(reminders);
    }

    // ==================== 健康报告 ====================

    @GetMapping("/health-report/weekly")
    public Result<HealthReportRAGService.HealthReport> generateWeeklyReport(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        HealthReportRAGService.HealthReport report = healthReportRAGService.generateWeeklyReport(userId);
        return Result.success(report);
    }

    @GetMapping("/health-report/monthly")
    public Result<HealthReportRAGService.HealthReport> generateMonthlyReport(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        HealthReportRAGService.HealthReport report = healthReportRAGService.generateMonthlyReport(userId);
        return Result.success(report);
    }

    // ==================== 家庭共享 ====================

    @GetMapping("/family/diet-plan/{familyId}")
    public Result<FamilyRAGService.FamilyDietPlan> generateFamilyDietPlan(
            @PathVariable Long familyId) {
        FamilyRAGService.FamilyDietPlan plan = familyRAGService.generateFamilyDietPlan(familyId);
        return Result.success(plan);
    }

    @GetMapping("/family/recipes/{familyId}")
    public Result<List<FamilyRAGService.FamilyRecipeRecommendation>> recommendFamilyRecipes(
            @PathVariable Long familyId,
            @RequestParam(defaultValue = "10") int topK) {
        List<FamilyRAGService.FamilyRecipeRecommendation> recommendations =
                familyRAGService.recommendFamilyRecipes(familyId, topK);
        return Result.success(recommendations);
    }

    @GetMapping("/family/food-analysis/{familyId}")
    public Result<FamilyRAGService.FamilyFoodAnalysis> analyzeFamilyFoodSharing(
            @PathVariable Long familyId) {
        FamilyRAGService.FamilyFoodAnalysis analysis =
                familyRAGService.analyzeFamilyFoodSharing(familyId);
        return Result.success(analysis);
    }

    // ==================== 最简协同过滤 ====================

    @GetMapping("/collaborative/similar/{recipeId}")
    public Result<List<com.domain.Recipes>> recommendSimilarRecipes(
            @PathVariable Long recipeId,
            @RequestParam(defaultValue = "5") int limit) {
        List<com.domain.Recipes> recipes = simpleCollaborativeService.recommendSimilarRecipes(recipeId, limit);
        return Result.success(recipes);
    }

    @GetMapping("/collaborative/popular")
    public Result<List<com.domain.Recipes>> getPopularRecipes(
            @RequestParam(defaultValue = "10") int limit) {
        List<com.domain.Recipes> recipes = simpleCollaborativeService.getPopularRecipes(limit);
        return Result.success(recipes);
    }

    // ==================== 请求DTO ====================

    public static class RecipeRecommendRequest {
        private List<String> availableIngredients;
        private List<String> dietaryRestrictions;
        private String healthGoal;
        private String mealScene;
        private Integer topK;

        public List<String> getAvailableIngredients() { return availableIngredients; }
        public void setAvailableIngredients(List<String> availableIngredients) { this.availableIngredients = availableIngredients; }
        public List<String> getDietaryRestrictions() { return dietaryRestrictions; }
        public void setDietaryRestrictions(List<String> dietaryRestrictions) { this.dietaryRestrictions = dietaryRestrictions; }
        public String getHealthGoal() { return healthGoal; }
        public void setHealthGoal(String healthGoal) { this.healthGoal = healthGoal; }
        public String getMealScene() { return mealScene; }
        public void setMealScene(String mealScene) { this.mealScene = mealScene; }
        public Integer getTopK() { return topK; }
        public void setTopK(Integer topK) { this.topK = topK; }
    }

    public static class DietPlanRequest {
        private List<String> dietaryRestrictions;
        private List<String> preferences;

        public List<String> getDietaryRestrictions() { return dietaryRestrictions; }
        public void setDietaryRestrictions(List<String> dietaryRestrictions) { this.dietaryRestrictions = dietaryRestrictions; }
        public List<String> getPreferences() { return preferences; }
        public void setPreferences(List<String> preferences) { this.preferences = preferences; }
    }

    public static class WeeklyPlanRequest {
        private List<String> dietaryRestrictions;

        public List<String> getDietaryRestrictions() { return dietaryRestrictions; }
        public void setDietaryRestrictions(List<String> dietaryRestrictions) { this.dietaryRestrictions = dietaryRestrictions; }
    }

    public static class NutritionGapRequest {
        private BigDecimal currentProtein;
        private BigDecimal currentCarbs;
        private BigDecimal currentFat;
        private BigDecimal currentCalories;

        public BigDecimal getCurrentProtein() { return currentProtein; }
        public void setCurrentProtein(BigDecimal currentProtein) { this.currentProtein = currentProtein; }
        public BigDecimal getCurrentCarbs() { return currentCarbs; }
        public void setCurrentCarbs(BigDecimal currentCarbs) { this.currentCarbs = currentCarbs; }
        public BigDecimal getCurrentFat() { return currentFat; }
        public void setCurrentFat(BigDecimal currentFat) { this.currentFat = currentFat; }
        public BigDecimal getCurrentCalories() { return currentCalories; }
        public void setCurrentCalories(BigDecimal currentCalories) { this.currentCalories = currentCalories; }
    }

    public static class DailyReminderRequest {
        private BigDecimal proteinGap;
        private BigDecimal carbsGap;
        private BigDecimal fatGap;
        private BigDecimal caloriesGap;
        private List<String> expiringFoods;

        public BigDecimal getProteinGap() { return proteinGap; }
        public void setProteinGap(BigDecimal proteinGap) { this.proteinGap = proteinGap; }
        public BigDecimal getCarbsGap() { return carbsGap; }
        public void setCarbsGap(BigDecimal carbsGap) { this.carbsGap = carbsGap; }
        public BigDecimal getFatGap() { return fatGap; }
        public void setFatGap(BigDecimal fatGap) { this.fatGap = fatGap; }
        public BigDecimal getCaloriesGap() { return caloriesGap; }
        public void setCaloriesGap(BigDecimal caloriesGap) { this.caloriesGap = caloriesGap; }
        public List<String> getExpiringFoods() { return expiringFoods; }
        public void setExpiringFoods(List<String> expiringFoods) { this.expiringFoods = expiringFoods; }
    }
}
