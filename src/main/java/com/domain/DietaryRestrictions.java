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
public class DietaryRestrictions {
    /**
    * ID
    */
    private Long id;

    /**
    * 用户ID
    */
    private Long userId;

    /**
    * 禁忌类型(1-过敏,2-宗教禁忌,3-个人偏好)
    */
    private Byte restrictionType;

    /**
    * 禁忌食材ID
    */
    private Long foodId;

    /**
    * 详细描述
    */
    private String description;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}