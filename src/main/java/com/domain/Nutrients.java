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
public class Nutrients {
    /**
    * 营养成分ID
    */
    private Long id;

    /**
    * 营养成分名称
    */
    private String name;

    /**
    * 单位
    */
    private String unit;

    /**
    * 缩写
    */
    private String abbreviation;

    /**
    * 描述
    */
    private String description;

    /**
    * 排序
    */
    private Integer sortOrder;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;

}