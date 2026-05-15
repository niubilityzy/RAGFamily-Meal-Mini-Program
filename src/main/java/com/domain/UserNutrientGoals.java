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
public class UserNutrientGoals {
    /**
    * ID
    */
    private Long id;

    /**
    * 用户ID
    */
    private Long userId;

    /**
    * 营养成分ID
    */
    private Long nutrientId;

    /**
    * 目标摄入量
    */
    private BigDecimal targetAmount;

    /**
    * 最小摄入量
    */
    private BigDecimal minAmount;

    /**
    * 最大摄入量
    */
    private BigDecimal maxAmount;

    /**
    * 生效日期
    */
    private Date effectiveDate;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}