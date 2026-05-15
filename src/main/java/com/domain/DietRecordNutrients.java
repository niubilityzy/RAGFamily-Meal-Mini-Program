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
public class DietRecordNutrients {
    /**
    * ID
    */
    private Long id;

    /**
    * 记录ID
    */
    private Long recordId;

    /**
    * 营养成分ID
    */
    private Long nutrientId;

    /**
    * 摄入量
    */
    private BigDecimal intake;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}