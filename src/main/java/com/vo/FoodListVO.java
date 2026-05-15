package com.vo;

import lombok.Data;
import java.math.BigDecimal;
import java.util.Date;

@Data
public class FoodListVO {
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
     * 分类名称
     */
    private String categoryName;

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
     * 图片URL
     */
    private String imageUrl;

    /**
     * 状态
     */
    private Byte status;

    /**
     * 创建时间
     */
    private Date createdTime;

    /**
     * 热量(每100克)
     */
    private BigDecimal calories;

    /**
     * 蛋白质(每100克)
     */
    private BigDecimal protein;
}
