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
public class MealPlans {
    /**
    * 计划ID
    */
    private Long id;

    /**
    * 用户ID
    */
    private Long userId;

    /**
    * 计划名称
    */
    private String planName;

    /**
    * 开始日期
    */
    private Date startDate;

    /**
    * 结束日期
    */
    private Date endDate;

    /**
    * 目标类型(1-减脂,2-增重,3-维持健康)
    */
    private Byte goalType;

    /**
    * 计划描述
    */
    private String description;

    /**
    * 状态(0-已完成,1-进行中,2-未开始)
    */
    private Byte status;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}