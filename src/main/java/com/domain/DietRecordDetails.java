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
public class DietRecordDetails {
    /**
    * ID
    */
    private Long id;

    /**
    * 记录ID
    */
    private Long recordId;

    /**
    * 食材ID
    */
    private Long foodId;

    /**
    * 菜谱ID
    */
    private Long recipeId;

    /**
    * 数量
    */
    private BigDecimal quantity;

    /**
    * 单位
    */
    private String unit;

    /**
    * 热量(大卡)
    */
    private BigDecimal calories;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}