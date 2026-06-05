package com.rag;

import com.algorithm.NutritionCalculator;
import com.domain.DietRecordNutrients;
import com.domain.DietRecords;
import com.domain.Recipes;
import com.domain.Users;
import com.mapper.DietRecordNutrientsMapper;
import com.mapper.DietRecordsMapper;
import com.mapper.RecipesMapper;
import com.mapper.UsersMapper;
import com.service.FamilyService;
import com.vo.TodayNutritionAnalysisVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Slf4j
@Service
public class DietPlanRAGService {

    @Autowired
    private VectorSearchService vectorSearchService;

    @Autowired
    private RAGService ragService;

    @Autowired
    private UsersMapper usersMapper;

    @Autowired
    private DietRecordsMapper dietRecordsMapper;

    @Autowired
    private DietRecordNutrientsMapper dietRecordNutrientsMapper;

    @Autowired
    private RecipesMapper recipesMapper;

    @Autowired
    private NutritionCalculator nutritionCalculator;

    @Autowired
    private FamilyService familyService;

    private static final String SYSTEM_PROMPT_DIET_PLAN = """
            你是一位专业的营养师和膳食规划专家。基于用户的身体数据、健康目标、家庭现有食材库存和膳食指南，生成个性化的膳食方案。
            请包含以下内容：
            1. 每日营养目标（热量、蛋白质、碳水化合物、脂肪）
            2. 每日三餐+加餐的具体安排（优先使用家庭现有食材）
            3. 每周膳食计划概览
            4. 食材搭配建议（充分利用现有食材，减少浪费）
            5. 需要补充购买的食材清单
            6. 营养缺口自动补齐方案
            7. 烹饪建议
            8. 注意事项
            
            回答要专业、详细、实用，优先考虑使用家庭现有食材，避免浪费。
            """;

    private static final String SYSTEM_PROMPT_TODAY_ANALYSIS = """
            你是一位专业的营养师。请基于用户的健康目标、今日已摄入营养情况和营养缺口，提供个性化的饮食建议。
            
            请按以下格式输出：
            
            【今日饮食评价】
            - 分析今日饮食结构是否合理
            - 评价各营养素摄入是否均衡
            - 指出存在的问题（如有）
            
            【AI营养建议】
            - 针对当前营养缺口，推荐具体的食物
            - 提供简单易做的食谱建议
            - 考虑用户的健康目标（减脂/增重/维持）
            
            【下一步行动建议】
            - 今天剩余时间应该如何安排饮食
            - 具体的餐次建议和时间安排
            - 需要避免的食物
            
            建议要具体、实用、易于执行。
            """;

    /**
     * 生成个性化膳食方案（结合家庭食材库存）
     * @param userId 用户ID
     * @param dietaryRestrictions 饮食禁忌
     * @param preferences 饮食偏好
     * @return 个性化膳食方案
     */
    public DietPlan generatePersonalizedDietPlan(Long userId, List<String> dietaryRestrictions, List<String> preferences) {
        Users user = usersMapper.selectByPrimaryKey(userId);
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }

        // 计算营养需求
        String genderStr = user.getGender() != null && user.getGender() == 1 ? "male" : "female";
        NutritionCalculator.NutrientNeeds nutrientNeeds = NutritionCalculator.calculateNutrientNeeds(
                genderStr,
                user.getAge(),
                user.getHeight(),
                user.getWeight(),
                user.getActivityLevel() != null ? user.getActivityLevel().intValue() : 1
        );

        // 获取用户家庭食材库存
        List<String> familyFoods = new ArrayList<>();
        try {
            familyFoods = familyService.getUserFamilyFoodNames(userId);
            log.info("用户 {} 的家庭食材库存: {}", userId, familyFoods);
        } catch (Exception e) {
            log.warn("获取用户家庭食材失败: {}", e.getMessage());
        }

        // 构建查询文本
        String healthGoal = getHealthGoalText(user.getHealthGoal());
        StringBuilder queryBuilder = new StringBuilder();
        queryBuilder.append("生成").append(healthGoal).append("膳食方案");
        queryBuilder.append("，身高").append(user.getHeight()).append("米");
        queryBuilder.append("，体重").append(user.getWeight()).append("千克");
        queryBuilder.append("，每日热量需求").append(nutrientNeeds.getTdee()).append("大卡");

        // 添加家庭食材库存信息
        if (!familyFoods.isEmpty()) {
            queryBuilder.append("，家庭现有食材：").append(String.join("、", familyFoods));
        }

        if (dietaryRestrictions != null && !dietaryRestrictions.isEmpty()) {
            queryBuilder.append("，禁忌：").append(String.join("、", dietaryRestrictions));
        }
        if (preferences != null && !preferences.isEmpty()) {
            queryBuilder.append("，偏好：").append(String.join("、", preferences));
        }

        String queryText = queryBuilder.toString();
        log.info("膳食方案查询: {}", queryText);

        // 向量检索适配的膳食模板
        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_DIET_GUIDE,
                queryText,
                5
        );

        // 提取检索到的上下文
        List<String> contexts = new ArrayList<>();
        for (VectorSearchService.SearchResult result : searchResults) {
            contexts.add(result.getContent());
        }

        // 使用RAG生成膳食方案
        String ragResponse = ragService.generateRAGResponse(
                SYSTEM_PROMPT_DIET_PLAN,
                queryText,
                contexts
        );

        // 构建返回结果
        DietPlan dietPlan = new DietPlan();
        dietPlan.setUserId(userId);
        dietPlan.setDailyCalories(nutrientNeeds.getTdee());
        dietPlan.setDailyProtein(nutrientNeeds.getProtein());
        dietPlan.setDailyCarbs(nutrientNeeds.getCarbs());
        dietPlan.setDailyFat(nutrientNeeds.getFat());
        dietPlan.setGeneratedPlan(ragResponse);
        dietPlan.setHealthGoal(healthGoal);
        dietPlan.setAvailableFoods(familyFoods); // 添加现有食材列表

        return dietPlan;
    }

    /**
     * 生成每周膳食计划（结合家庭食材库存）
     */
    public WeeklyDietPlan generateWeeklyDietPlan(Long userId, List<String> dietaryRestrictions) {
        Users user = usersMapper.selectByPrimaryKey(userId);
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }

        // 获取用户家庭食材库存
        List<String> familyFoods = new ArrayList<>();
        try {
            familyFoods = familyService.getUserFamilyFoodNames(userId);
            log.info("用户 {} 的家庭食材库存: {}", userId, familyFoods);
        } catch (Exception e) {
            log.warn("获取用户家庭食材失败: {}", e.getMessage());
        }

        // 生成基础膳食方案
        DietPlan dailyPlan = generatePersonalizedDietPlan(userId, dietaryRestrictions, null);

        WeeklyDietPlan weeklyPlan = new WeeklyDietPlan();
        weeklyPlan.setUserId(userId);
        weeklyPlan.setDailyNutritionTarget(dailyPlan);
        weeklyPlan.setAvailableFoods(familyFoods);

        // 生成7天的计划，每天结合家庭食材给出不同建议
        List<DailyPlan> dailyPlans = new ArrayList<>();
        String[] weekDays = {"周一", "周二", "周三", "周四", "周五", "周六", "周日"};

        for (int i = 0; i < weekDays.length; i++) {
            String day = weekDays[i];
            DailyPlan dayPlan = new DailyPlan();
            dayPlan.setDayOfWeek(day);

            // 构建每日特定的查询文本
            StringBuilder dayQueryBuilder = new StringBuilder();
            dayQueryBuilder.append("生成").append(day).append("的膳食计划");
            dayQueryBuilder.append("，健康目标：").append(dailyPlan.getHealthGoal());
            if (!familyFoods.isEmpty()) {
                dayQueryBuilder.append("，优先使用食材：").append(String.join("、", familyFoods));
            }
            dayQueryBuilder.append("，考虑食材新鲜度和搭配");

            // 向量检索
            List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                    MilvusCollectionManager.COLLECTION_DIET_GUIDE,
                    dayQueryBuilder.toString(),
                    3
            );

            List<String> contexts = new ArrayList<>();
            for (VectorSearchService.SearchResult result : searchResults) {
                contexts.add(result.getContent());
            }

            // 使用RAG生成每日计划
            String dayPrompt = """
                    你是一位专业的营养师。请为"" + day + ""生成具体的膳食计划。
                    要求：
                    1. 优先使用家庭现有食材，避免浪费
                    2. 考虑食材的新鲜度（易腐食材优先安排）
                    3. 提供早中晚三餐+加餐的具体安排
                    4. 说明需要补充购买的食材
                    """;

            String dayPlanContent = ragService.generateRAGResponse(
                    dayPrompt,
                    dayQueryBuilder.toString(),
                    contexts
            );

            dayPlan.setPlanContent(dayPlanContent);
            dailyPlans.add(dayPlan);
        }

        weeklyPlan.setWeeklyPlans(dailyPlans);
        return weeklyPlan;
    }

    /**
     * 营养缺口分析和补齐建议（手动传入当前值）
     */
    public NutritionGapAnalysis analyzeNutritionGap(Long userId, BigDecimal currentProtein,
                                                     BigDecimal currentCarbs, BigDecimal currentFat,
                                                     BigDecimal currentCalories) {
        Users user = usersMapper.selectByPrimaryKey(userId);
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }

        // 计算需求
        String genderStr = user.getGender() != null && user.getGender() == 1 ? "male" : "female";
        NutritionCalculator.NutrientNeeds needs = NutritionCalculator.calculateNutrientNeeds(
                genderStr, user.getAge(), user.getHeight(), user.getWeight(),
                user.getActivityLevel() != null ? user.getActivityLevel().intValue() : 1
        );

        // 计算缺口
        BigDecimal proteinGap = needs.getProtein().subtract(currentProtein);
        BigDecimal carbsGap = needs.getCarbs().subtract(currentCarbs);
        BigDecimal fatGap = needs.getFat().subtract(currentFat);

        // 构建查询
        StringBuilder queryBuilder = new StringBuilder();
        queryBuilder.append("蛋白质缺口").append(proteinGap).append("克");
        queryBuilder.append("，碳水化合物缺口").append(carbsGap).append("克");
        queryBuilder.append("，脂肪缺口").append(fatGap).append("克");

        // 检索解决方案
        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_DIET_GUIDE,
                queryBuilder.toString(),
                3
        );

        List<String> contexts = new ArrayList<>();
        for (VectorSearchService.SearchResult result : searchResults) {
            contexts.add(result.getContent());
        }

        // 使用RAG生成补齐建议
        String ragResponse = ragService.generateRAGResponse(
                "你是一位营养师。基于营养缺口，推荐具体的食材和快手做法来补齐营养。",
                queryBuilder.toString(),
                contexts
        );

        NutritionGapAnalysis analysis = new NutritionGapAnalysis();
        analysis.setProteinGap(proteinGap);
        analysis.setCarbsGap(carbsGap);
        analysis.setFatGap(fatGap);
        analysis.setCaloriesGap(needs.getTdee().subtract(currentCalories));
        analysis.setRecommendations(ragResponse);

        return analysis;
    }

    /**
     * 分析今日营养摄入情况（自动从数据库获取今日饮食记录）
     * @param userId 用户ID
     * @return 今日营养分析结果
     */
    public TodayNutritionAnalysisVO analyzeTodayNutrition(Long userId) {
        Users user = usersMapper.selectByPrimaryKey(userId);
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }

        // 1. 计算每日营养目标（根据健康目标调整）
        String genderStr = user.getGender() != null && user.getGender() == 1 ? "male" : "female";
        NutritionCalculator.NutrientNeeds baseNeeds = NutritionCalculator.calculateNutrientNeeds(
                genderStr, user.getAge(), user.getHeight(), user.getWeight(),
                user.getActivityLevel() != null ? user.getActivityLevel().intValue() : 1
        );

        // 根据健康目标调整营养需求
        AdjustedNutritionTarget target = adjustNutritionByHealthGoal(
                baseNeeds, user.getHealthGoal()
        );

        // 2. 获取今日饮食记录
        Date today = new Date();
        Date startOfDay = getStartOfDay(today);
        Date endOfDay = getEndOfDay(today);

        List<DietRecords> todayRecords = dietRecordsMapper.selectByUserIdAndDateRange(
                userId, startOfDay, endOfDay
        );

        // 3. 计算今日已摄入营养
        BigDecimal consumedCalories = BigDecimal.ZERO;
        BigDecimal consumedProtein = BigDecimal.ZERO;
        BigDecimal consumedCarbs = BigDecimal.ZERO;
        BigDecimal consumedFat = BigDecimal.ZERO;

        List<TodayNutritionAnalysisVO.TodayDietRecordVO> recordVOList = new ArrayList<>();
        SimpleDateFormat timeFormat = new SimpleDateFormat("HH:mm");

        for (DietRecords record : todayRecords) {
            // 累加热量
            if (record.getTotalCalories() != null) {
                consumedCalories = consumedCalories.add(record.getTotalCalories());
            }

            // 从 diet_record_nutrients 查询该记录的营养素 (id=2蛋白质, id=3脂肪, id=4碳水)
            BigDecimal recordProtein = BigDecimal.ZERO;
            BigDecimal recordCarbs = BigDecimal.ZERO;
            BigDecimal recordFat = BigDecimal.ZERO;
            List<DietRecordNutrients> nutrients = dietRecordNutrientsMapper.selectByRecordId(record.getId());
            for (DietRecordNutrients n : nutrients) {
                if (n.getIntake() == null) continue;
                if (n.getNutrientId() == 2L) {
                    recordProtein = n.getIntake();
                    consumedProtein = consumedProtein.add(n.getIntake());
                } else if (n.getNutrientId() == 3L) {
                    recordFat = n.getIntake();
                    consumedFat = consumedFat.add(n.getIntake());
                } else if (n.getNutrientId() == 4L) {
                    recordCarbs = n.getIntake();
                    consumedCarbs = consumedCarbs.add(n.getIntake());
                }
            }

            // 构建记录VO
            TodayNutritionAnalysisVO.TodayDietRecordVO recordVO = new TodayNutritionAnalysisVO.TodayDietRecordVO();
            recordVO.setRecordId(record.getId());
            recordVO.setMealType(record.getMealType());
            recordVO.setMealTypeText(getMealTypeText(record.getMealType()));
            recordVO.setCalories(record.getTotalCalories());
            recordVO.setProtein(recordProtein);
            recordVO.setCarbs(recordCarbs);
            recordVO.setFat(recordFat);
            recordVO.setNotes(record.getNotes());

            // 获取菜谱名称
            if (record.getRecipeId() != null) {
                Recipes recipe = recipesMapper.selectByPrimaryKey(record.getRecipeId());
                if (recipe != null) {
                    recordVO.setRecipeName(recipe.getName());
                }
            }

            // 记录时间
            if (record.getRecordTime() != null) {
                recordVO.setRecordTime(timeFormat.format(record.getRecordTime()));
            }

            recordVOList.add(recordVO);
        }

        // 4. 计算营养缺口
        BigDecimal caloriesGap = target.getTargetCalories().subtract(consumedCalories);
        BigDecimal proteinGap = target.getTargetProtein().subtract(consumedProtein);
        BigDecimal carbsGap = target.getTargetCarbs().subtract(consumedCarbs);
        BigDecimal fatGap = target.getTargetFat().subtract(consumedFat);

        // 5. 计算完成度
        BigDecimal caloriesProgress = calculateProgress(consumedCalories, target.getTargetCalories());
        BigDecimal proteinProgress = calculateProgress(consumedProtein, target.getTargetProtein());
        BigDecimal carbsProgress = calculateProgress(consumedCarbs, target.getTargetCarbs());
        BigDecimal fatProgress = calculateProgress(consumedFat, target.getTargetFat());

        // 6. 构建AI查询
        StringBuilder queryBuilder = new StringBuilder();
        queryBuilder.append("用户健康目标：").append(getHealthGoalText(user.getHealthGoal())).append("\n");
        queryBuilder.append("今日已摄入：热量").append(consumedCalories).append("大卡");
        queryBuilder.append("，蛋白质").append(consumedProtein).append("克");
        queryBuilder.append("，碳水").append(consumedCarbs).append("克");
        queryBuilder.append("，脂肪").append(consumedFat).append("克\n");
        queryBuilder.append("营养缺口：热量").append(caloriesGap).append("大卡");
        queryBuilder.append("，蛋白质").append(proteinGap).append("克");
        queryBuilder.append("，碳水").append(carbsGap).append("克");
        queryBuilder.append("，脂肪").append(fatGap).append("克\n");
        queryBuilder.append("今日饮食记录数：").append(todayRecords.size()).append("条");

        // 7. 向量检索相关建议
        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_DIET_GUIDE,
                queryBuilder.toString(),
                3
        );

        List<String> contexts = new ArrayList<>();
        for (VectorSearchService.SearchResult result : searchResults) {
            contexts.add(result.getContent());
        }

        // 8. 使用AI生成建议
        String aiResponse = ragService.generateRAGResponse(
                SYSTEM_PROMPT_TODAY_ANALYSIS,
                queryBuilder.toString(),
                contexts
        );

        // 解析AI响应（简单分段）
        String dietEvaluation = extractSection(aiResponse, "【今日饮食评价】", "【AI营养建议】");
        String aiRecommendations = extractSection(aiResponse, "【AI营养建议】", "【下一步行动建议】");
        String nextSteps = extractSection(aiResponse, "【下一步行动建议】", null);

        // 9. 构建返回结果
        TodayNutritionAnalysisVO analysis = new TodayNutritionAnalysisVO();
        analysis.setUserId(userId);
        analysis.setHealthGoal(user.getHealthGoal());
        analysis.setHealthGoalText(getHealthGoalText(user.getHealthGoal()));

        // 目标值
        analysis.setTargetCalories(target.getTargetCalories());
        analysis.setTargetProtein(target.getTargetProtein());
        analysis.setTargetCarbs(target.getTargetCarbs());
        analysis.setTargetFat(target.getTargetFat());

        // 已摄入值
        analysis.setConsumedCalories(consumedCalories);
        analysis.setConsumedProtein(consumedProtein);
        analysis.setConsumedCarbs(consumedCarbs);
        analysis.setConsumedFat(consumedFat);

        // 缺口
        analysis.setCaloriesGap(caloriesGap);
        analysis.setProteinGap(proteinGap);
        analysis.setCarbsGap(carbsGap);
        analysis.setFatGap(fatGap);

        // 完成度
        analysis.setCaloriesProgress(caloriesProgress);
        analysis.setProteinProgress(proteinProgress);
        analysis.setCarbsProgress(carbsProgress);
        analysis.setFatProgress(fatProgress);

        // 记录
        analysis.setTodayRecords(recordVOList);
        analysis.setRecordCount(todayRecords.size());

        // AI建议
        analysis.setAiRecommendations(aiRecommendations);
        analysis.setDietEvaluation(dietEvaluation);
        analysis.setNextSteps(nextSteps);

        return analysis;
    }

    /**
     * 根据健康目标调整营养需求
     */
    private AdjustedNutritionTarget adjustNutritionByHealthGoal(
            NutritionCalculator.NutrientNeeds baseNeeds, Byte healthGoal) {

        BigDecimal targetCalories = baseNeeds.getTdee();
        BigDecimal targetProtein = baseNeeds.getProtein();
        BigDecimal targetCarbs = baseNeeds.getCarbs();
        BigDecimal targetFat = baseNeeds.getFat();

        if (healthGoal == null) {
            healthGoal = 3; // 默认维持健康
        }

        switch (healthGoal) {
            case 1: // 减脂
                // 热量减少20%，蛋白质增加，碳水减少
                targetCalories = targetCalories.multiply(new BigDecimal("0.8"));
                targetProtein = targetProtein.multiply(new BigDecimal("1.2"));
                targetCarbs = targetCarbs.multiply(new BigDecimal("0.7"));
                targetFat = targetFat.multiply(new BigDecimal("0.8"));
                break;
            case 2: // 增重
                // 热量增加15%，蛋白质增加
                targetCalories = targetCalories.multiply(new BigDecimal("1.15"));
                targetProtein = targetProtein.multiply(new BigDecimal("1.3"));
                targetCarbs = targetCarbs.multiply(new BigDecimal("1.2"));
                targetFat = targetFat.multiply(new BigDecimal("1.1"));
                break;
            case 3: // 维持健康
            default:
                // 保持基础需求
                break;
        }

        AdjustedNutritionTarget target = new AdjustedNutritionTarget();
        target.setTargetCalories(targetCalories.setScale(2, RoundingMode.HALF_UP));
        target.setTargetProtein(targetProtein.setScale(2, RoundingMode.HALF_UP));
        target.setTargetCarbs(targetCarbs.setScale(2, RoundingMode.HALF_UP));
        target.setTargetFat(targetFat.setScale(2, RoundingMode.HALF_UP));

        return target;
    }

    /**
     * 计算完成度百分比
     */
    private BigDecimal calculateProgress(BigDecimal consumed, BigDecimal target) {
        if (target == null || target.compareTo(BigDecimal.ZERO) == 0) {
            return BigDecimal.ZERO;
        }
        return consumed.multiply(new BigDecimal("100"))
                .divide(target, 2, RoundingMode.HALF_UP);
    }

    /**
     * 获取一天的开始时间
     */
    private Date getStartOfDay(Date date) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(date);
        calendar.set(Calendar.HOUR_OF_DAY, 0);
        calendar.set(Calendar.MINUTE, 0);
        calendar.set(Calendar.SECOND, 0);
        calendar.set(Calendar.MILLISECOND, 0);
        return calendar.getTime();
    }

    /**
     * 获取一天的结束时间
     */
    private Date getEndOfDay(Date date) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(date);
        calendar.set(Calendar.HOUR_OF_DAY, 23);
        calendar.set(Calendar.MINUTE, 59);
        calendar.set(Calendar.SECOND, 59);
        calendar.set(Calendar.MILLISECOND, 999);
        return calendar.getTime();
    }

    /**
     * 获取餐次文本
     */
    private String getMealTypeText(Byte mealType) {
        if (mealType == null) return "未知";
        switch (mealType) {
            case 1: return "早餐";
            case 2: return "午餐";
            case 3: return "晚餐";
            case 4: return "加餐";
            default: return "未知";
        }
    }

    /**
     * 从文本中提取指定部分
     */
    private String extractSection(String text, String startMarker, String endMarker) {
        if (text == null) return "";

        int startIndex = text.indexOf(startMarker);
        if (startIndex == -1) return "";

        startIndex += startMarker.length();

        int endIndex;
        if (endMarker != null) {
            endIndex = text.indexOf(endMarker, startIndex);
            if (endIndex == -1) endIndex = text.length();
        } else {
            endIndex = text.length();
        }

        return text.substring(startIndex, endIndex).trim();
    }

    private String getHealthGoalText(Byte goal) {
        if (goal == null) return "维持健康";
        switch (goal) {
            case 1: return "减脂";
            case 2: return "增重";
            case 3: return "维持健康";
            default: return "维持健康";
        }
    }

    /**
     * 膳食方案
     */
    public static class DietPlan {
        private Long userId;
        private BigDecimal dailyCalories;
        private BigDecimal dailyProtein;
        private BigDecimal dailyCarbs;
        private BigDecimal dailyFat;
        private String generatedPlan;
        private String healthGoal;
        private List<String> availableFoods; // 家庭现有食材

        public Long getUserId() { return userId; }
        public void setUserId(Long userId) { this.userId = userId; }
        public BigDecimal getDailyCalories() { return dailyCalories; }
        public void setDailyCalories(BigDecimal dailyCalories) { this.dailyCalories = dailyCalories; }
        public BigDecimal getDailyProtein() { return dailyProtein; }
        public void setDailyProtein(BigDecimal dailyProtein) { this.dailyProtein = dailyProtein; }
        public BigDecimal getDailyCarbs() { return dailyCarbs; }
        public void setDailyCarbs(BigDecimal dailyCarbs) { this.dailyCarbs = dailyCarbs; }
        public BigDecimal getDailyFat() { return dailyFat; }
        public void setDailyFat(BigDecimal dailyFat) { this.dailyFat = dailyFat; }
        public String getGeneratedPlan() { return generatedPlan; }
        public void setGeneratedPlan(String generatedPlan) { this.generatedPlan = generatedPlan; }
        public String getHealthGoal() { return healthGoal; }
        public void setHealthGoal(String healthGoal) { this.healthGoal = healthGoal; }
        public List<String> getAvailableFoods() { return availableFoods; }
        public void setAvailableFoods(List<String> availableFoods) { this.availableFoods = availableFoods; }
    }

    /**
     * 每周膳食计划
     */
    public static class WeeklyDietPlan {
        private Long userId;
        private DietPlan dailyNutritionTarget;
        private List<DailyPlan> weeklyPlans;
        private List<String> availableFoods; // 家庭现有食材

        public Long getUserId() { return userId; }
        public void setUserId(Long userId) { this.userId = userId; }
        public DietPlan getDailyNutritionTarget() { return dailyNutritionTarget; }
        public void setDailyNutritionTarget(DietPlan dailyNutritionTarget) { this.dailyNutritionTarget = dailyNutritionTarget; }
        public List<DailyPlan> getWeeklyPlans() { return weeklyPlans; }
        public void setWeeklyPlans(List<DailyPlan> weeklyPlans) { this.weeklyPlans = weeklyPlans; }
        public List<String> getAvailableFoods() { return availableFoods; }
        public void setAvailableFoods(List<String> availableFoods) { this.availableFoods = availableFoods; }
    }

    /**
     * 每日计划
     */
    public static class DailyPlan {
        private String dayOfWeek;
        private String planContent;

        public String getDayOfWeek() { return dayOfWeek; }
        public void setDayOfWeek(String dayOfWeek) { this.dayOfWeek = dayOfWeek; }
        public String getPlanContent() { return planContent; }
        public void setPlanContent(String planContent) { this.planContent = planContent; }
    }

    /**
     * 营养缺口分析
     */
    public static class NutritionGapAnalysis {
        private BigDecimal proteinGap;
        private BigDecimal carbsGap;
        private BigDecimal fatGap;
        private BigDecimal caloriesGap;
        private String recommendations;

        public BigDecimal getProteinGap() { return proteinGap; }
        public void setProteinGap(BigDecimal proteinGap) { this.proteinGap = proteinGap; }
        public BigDecimal getCarbsGap() { return carbsGap; }
        public void setCarbsGap(BigDecimal carbsGap) { this.carbsGap = carbsGap; }
        public BigDecimal getFatGap() { return fatGap; }
        public void setFatGap(BigDecimal fatGap) { this.fatGap = fatGap; }
        public BigDecimal getCaloriesGap() { return caloriesGap; }
        public void setCaloriesGap(BigDecimal caloriesGap) { this.caloriesGap = caloriesGap; }
        public String getRecommendations() { return recommendations; }
        public void setRecommendations(String recommendations) { this.recommendations = recommendations; }
    }

    /**
     * 调整后的营养目标
     */
    private static class AdjustedNutritionTarget {
        private BigDecimal targetCalories;
        private BigDecimal targetProtein;
        private BigDecimal targetCarbs;
        private BigDecimal targetFat;

        public BigDecimal getTargetCalories() { return targetCalories; }
        public void setTargetCalories(BigDecimal targetCalories) { this.targetCalories = targetCalories; }
        public BigDecimal getTargetProtein() { return targetProtein; }
        public void setTargetProtein(BigDecimal targetProtein) { this.targetProtein = targetProtein; }
        public BigDecimal getTargetCarbs() { return targetCarbs; }
        public void setTargetCarbs(BigDecimal targetCarbs) { this.targetCarbs = targetCarbs; }
        public BigDecimal getTargetFat() { return targetFat; }
        public void setTargetFat(BigDecimal targetFat) { this.targetFat = targetFat; }
    }
}
