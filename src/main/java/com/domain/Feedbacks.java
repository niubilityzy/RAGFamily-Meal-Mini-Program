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
public class Feedbacks {
    /**
    * 反馈ID
    */
    private Long id;

    /**
    * 用户ID
    */
    private Long userId;

    /**
    * 反馈内容
    */
    private String content;

    /**
    * 反馈类型(1-建议,2-bug,3-投诉,4-其他)
    */
    private Byte feedbackType;

    /**
    * 联系方式
    */
    private String contactInfo;

    /**
    * 状态(0-未处理,1-已处理)
    */
    private Byte status;

    /**
    * 回复内容
    */
    private String reply;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}