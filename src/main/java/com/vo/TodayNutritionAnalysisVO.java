package com.vo;

import lombok.Data;

import java.math.BigDecimal;
import java.util.List;

/**
 * 今日营养分析VO
 */
@Data
public class TodayNutritionAnalysisVO {

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 健康目标: 1-减脂, 2-增重, 3-维持健康
     */
    private Byte healthGoal;

    /**
     * 健康目标文本
     */
    private String healthGoalText;

    // ============== 每日目标 ==============

    /**
     * 每日目标热量(大卡)
     */
    private BigDecimal targetCalories;

    /**
     * 每日目标蛋白质(克)
     */
    private BigDecimal targetProtein;

    /**
     * 每日目标碳水化合物(克)
     */
    private BigDecimal targetCarbs;

    /**
     * 每日目标脂肪(克)
     */
    private BigDecimal targetFat;

    // ============== 今日已摄入 ==============

    /**
     * 今日已摄入热量(大卡)
     */
    private BigDecimal consumedCalories;

    /**
     * 今日已摄入蛋白质(克)
     */
    private BigDecimal consumedProtein;

    /**
     * 今日已摄入碳水化合物(克)
     */
    private BigDecimal consumedCarbs;

    /**
     * 今日已摄入脂肪(克)
     */
    private BigDecimal consumedFat;

    // ============== 营养缺口 ==============

    /**
     * 热量缺口(大卡), 正值表示还需摄入, 负值表示已超标
     */
    private BigDecimal caloriesGap;

    /**
     * 蛋白质缺口(克)
     */
    private BigDecimal proteinGap;

    /**
     * 碳水化合物缺口(克)
     */
    private BigDecimal carbsGap;

    /**
     * 脂肪缺口(克)
     */
    private BigDecimal fatGap;

    // ============== 完成度 ==============

    /**
     * 热量完成度(%)
     */
    private BigDecimal caloriesProgress;

    /**
     * 蛋白质完成度(%)
     */
    private BigDecimal proteinProgress;

    /**
     * 碳水化合物完成度(%)
     */
    private BigDecimal carbsProgress;

    /**
     * 脂肪完成度(%)
     */
    private BigDecimal fatProgress;

    // ============== 今日饮食记录 ==============

    /**
     * 今日饮食记录列表
     */
    private List<TodayDietRecordVO> todayRecords;

    /**
     * 饮食记录数量
     */
    private Integer recordCount;

    // ============== AI建议 ==============

    /**
     * AI生成的营养建议
     */
    private String aiRecommendations;

    /**
     * 今日饮食评价
     */
    private String dietEvaluation;

    /**
     * 下一步建议
     */
    private String nextSteps;

    /**
     * 今日饮食记录VO
     */
    @Data
    public static class TodayDietRecordVO {
        /**
         * 记录ID
         */
        private Long recordId;

        /**
         * 餐次: 1-早餐, 2-午餐, 3-晚餐, 4-加餐
         */
        private Byte mealType;

        /**
         * 餐次文本
         */
        private String mealTypeText;

        /**
         * 菜谱名称
         */
        private String recipeName;

        /**
         * 热量(大卡)
         */
        private BigDecimal calories;

        /**
         * 蛋白质(克)
         */
        private BigDecimal protein;

        /**
         * 碳水化合物(克)
         */
        private BigDecimal carbs;

        /**
         * 脂肪(克)
         */
        private BigDecimal fat;

        /**
         * 备注
         */
        private String notes;

        /**
         * 记录时间
         */
        private String recordTime;
    }
}
