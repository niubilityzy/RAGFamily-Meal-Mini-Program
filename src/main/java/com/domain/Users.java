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
public class Users {
    /**
    * 用户ID
    */
    private Long id;

    /**
    * 用户名
    */
    private String username;

    /**
    * 加密密码
    */
    private String password;

    /**
    * 昵称
    */
    private String nickname;

    /**
    * 头像URL
    */
    private String avatarUrl;

    /**
    * 性别(0-未知,1-男,2-女)
    */
    private Byte gender;

    /**
    * 年龄
    */
    private Integer age;

    /**
    * 身高(单位:米)
    */
    private BigDecimal height;

    /**
    * 体重(单位:千克)
    */
    private BigDecimal weight;

    /**
    * 活动量(1- sedentary,2- light,3- moderate,4- active,5- very active)
    */
    private Byte activityLevel;

    /**
    * 健康目标(1-减脂,2-增重,3-维持健康)
    */
    private Byte healthGoal;

    /**
    * 目标体重(单位:千克)
    */
    private BigDecimal targetWeight;

    /**
    * 每周目标(如减重0.5kg)
    */
    private BigDecimal weeklyGoal;

    /**
    * 基础代谢率(单位:大卡)
    */
    private BigDecimal basalMetabolicRate;

    /**
    * 总能量消耗(单位:大卡)
    */
    private BigDecimal totalEnergyExpenditure;

    /**
    * 手机号
    */
    private String phone;

    /**
    * 邮箱
    */
    private String email;

    /**
    * 状态(0-禁用,1-正常)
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