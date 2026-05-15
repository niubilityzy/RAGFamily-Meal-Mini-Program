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
public class FoodCategories {
    /**
    * 分类ID
    */
    private Long id;

    /**
    * 分类名称
    */
    private String name;

    /**
    * 父分类ID
    */
    private Long parentId;

    /**
    * 排序
    */
    private Integer sortOrder;

    /**
    * 图标
    */
    private String icon;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;


    /**
    * 描述
    */
    private String description;
}