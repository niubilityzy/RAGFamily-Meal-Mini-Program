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
public class Reminders {
    /**
    * 提醒ID
    */
    private Long id;

    /**
    * 用户ID
    */
    private Long userId;

    /**
    * 提醒类型(1-用餐提醒,2-营养缺口提醒,3-食材过期提醒)
    */
    private Byte reminderType;

    /**
    * 标题
    */
    private String title;

    /**
    * 内容
    */
    private String content;

    /**
    * 提醒时间
    */
    private Date reminderTime;

    /**
    * 重复类型(0-不重复,1-每天,2-工作日,3-自定义)
    */
    private Byte repeatType;

    /**
    * 重复日期(如1,3,5表示周一三五)
    */
    private String repeatDays;

    /**
    * 关联ID(如食材ID)
    */
    private Long relatedId;

    /**
    * 状态(0-已关闭,1-启用)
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