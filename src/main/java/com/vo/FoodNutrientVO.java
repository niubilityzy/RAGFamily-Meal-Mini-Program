package com.vo;

import lombok.Data;
import java.math.BigDecimal;

@Data
public class FoodNutrientVO {
    /**
     * 营养成分ID
     */
    private Long nutrientId;

    /**
     * 营养成分名称
     */
    private String nutrientName;

    /**
     * 单位
     */
    private String unit;

    /**
     * 含量(每100克)
     */
    private BigDecimal content;
}
