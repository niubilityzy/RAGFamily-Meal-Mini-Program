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
public class Foods {
    /**
    * 食材ID
    */
    private Long id;

    /**
    * 食材名称
    */
    private String name;

    /**
    * 分类ID
    */
    private Long categoryId;

    /**
    * 学名
    */
    private String scientificName;

    /**
    * 产地
    */
    private String origin;

    /**
    * 时令季节
    */
    private String season;

    /**
    * 保质期
    */
    private String shelfLife;

    /**
    * 适宜人群
    */
    private String suitablePeople;

    /**
    * 禁忌人群
    */
    private String tabooPeople;

    /**
    * 食材描述
    */
    private String description;

    /**
    * 图片URL
    */
    private String imageUrl;

    /**
    * 条形码
    */
    private String barcode;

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
    * 分类名称(非数据库字段)
    */
    private String categoryName;
}