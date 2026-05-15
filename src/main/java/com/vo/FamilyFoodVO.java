package com.vo;

import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 家庭食材VO
 */
@Data
public class FamilyFoodVO {

    /**
     * ID
     */
    private Long id;

    /**
     * 家庭组ID
     */
    private Long familyId;

    /**
     * 食材ID
     */
    private Long foodId;

    /**
     * 食材名称
     */
    private String foodName;

    /**
     * 食材图片
     */
    private String foodImage;

    /**
     * 数量
     */
    private BigDecimal quantity;

    /**
     * 单位
     */
    private String unit;

    /**
     * 购买日期
     */
    private Date purchaseDate;

    /**
     * 过期日期
     */
    private Date expiryDate;

    /**
     * 储存方法
     */
    private String storageMethod;

    /**
     * 添加人ID
     */
    private Long addedBy;

    /**
     * 添加人昵称
     */
    private String addedByNickname;

    /**
     * 创建时间
     */
    private Date createdTime;

    /**
     * 更新时间
     */
    private Date updatedTime;

    /**
     * 是否即将过期（3天内）
     */
    private Boolean expiringSoon;

    /**
     * 距离过期天数
     */
    private Integer daysUntilExpiry;
}
