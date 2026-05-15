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
public class FoodNutrients {
    /**
    * ID
    */
    private Long id;

    /**
    * 食材ID
    */
    private Long foodId;

    /**
    * 营养成分ID
    */
    private Long nutrientId;

    /**
    * 含量(每100克)
    */
    private BigDecimal content;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}