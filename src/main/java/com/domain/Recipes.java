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
public class Recipes {
    /**
    * 菜谱ID
    */
    private Long id;

    /**
    * 菜谱名称
    */
    private String name;

    /**
    * 菜谱描述
    */
    private String description;

    /**
    * 封面图片URL
    */
    private String coverImageUrl;

    /**
    * 烹饪时间(分钟)
    */
    private Integer cookingTime;

    /**
    * 难度(1-简单,2-中等,3-困难)
    */
    private Byte difficulty;

    /**
    * 份量(人份)
    */
    private Integer servings;

    /**
    * 总热量(大卡)
    */
    private BigDecimal totalCalories;

    /**
    * 菜系
    */
    private String cuisineType;

    /**
    * 烹饪方式
    */
    private String cookingMethod;

    /**
    * 适合饮食(1-减脂,2-增重,3-普通)
    */
    private Byte suitableDiet;

    /**
    * 浏览次数
    */
    private Integer views;

    /**
    * 点赞数
    */
    private Integer likes;

    /**
    * 创建者ID
    */
    private Long creatorId;

    /**
    * 状态(0-下架,1-正常)
    */
    private Byte status;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;

    /**
    * 食材列表（非数据库字段）
    */
    private java.util.List<RecipeFoods> foods;

    /**
    * 步骤列表（非数据库字段）
    */
    private java.util.List<RecipeSteps> steps;
}