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
public class RecipeSteps {
    /**
    * 步骤ID
    */
    private Long id;

    /**
    * 菜谱ID
    */
    private Long recipeId;

    /**
    * 步骤序号
    */
    private Integer stepNumber;

    /**
    * 步骤顺序（用于排序）
    */
    private Integer stepOrder;

    /**
    * 步骤描述
    */
    private String description;

    /**
    * 步骤图片
    */
    private String imageUrl;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}