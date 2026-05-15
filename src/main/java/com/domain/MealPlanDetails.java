package com.domain;

import java.util.Date;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class MealPlanDetails {
    /**
    * ID
    */
    private Long id;

    /**
    * 计划ID
    */
    private Long planId;

    /**
    * 计划日期
    */
    private Date planDate;

    /**
    * 餐次(1-早餐,2-午餐,3-晚餐,4-加餐)
    */
    private Byte mealType;

    /**
    * 菜谱ID
    */
    private Long recipeId;

    /**
    * 备注说明
    */
    private String description;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}