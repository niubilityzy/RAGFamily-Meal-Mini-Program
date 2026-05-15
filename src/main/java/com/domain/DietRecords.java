package com.domain;

import java.math.BigDecimal;
import java.util.Date;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class DietRecords {
    /**
    * 记录ID
    */
    private Long id;

    /**
    * 用户ID
    */
    private Long userId;

    /**
    * 记录日期
    */
    private Date recordDate;

    /**
    * 餐次(1-早餐,2-午餐,3-晚餐,4-加餐)
    */
    private Byte mealType;

    /**
    * 记录时间
    */
    private Date recordTime;

    /**
    * 菜谱ID
    */
    private Long recipeId;

    /**
    * 总热量(大卡)
    */
    private BigDecimal totalCalories;

    /**
    * 总蛋白质(克)
    */
    private BigDecimal totalProtein;

    /**
    * 总碳水化合物(克)
    */
    private BigDecimal totalCarbs;

    /**
    * 总脂肪(克)
    */
    private BigDecimal totalFat;

    /**
    * 备注
    */
    private String notes;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}