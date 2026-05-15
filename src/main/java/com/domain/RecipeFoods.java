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
public class RecipeFoods {
    /**
    * ID
    */
    private Long id;

    /**
    * 菜谱ID
    */
    private Long recipeId;

    /**
    * 食材ID
    */
    private Long foodId;

    /**
    * 数量
    */
    private BigDecimal quantity;

    /**
    * 单位
    */
    private String unit;

    /**
    * 用途描述
    */
    private String usageDesc;

    /**
    * 食材名称（非数据库字段，用于展示）
    */
    private String foodName;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}