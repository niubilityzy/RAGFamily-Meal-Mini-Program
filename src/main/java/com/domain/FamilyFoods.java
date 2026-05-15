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
public class FamilyFoods {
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
    * 添加人
    */
    private Long addedBy;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}