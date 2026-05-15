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
public class DietDiaries {
    /**
     * 日记ID
     */
    private Long id;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 内容
     */
    private String content;

    /**
     * 图片URLs,逗号分隔
     */
    private String imageUrls;

    /**
     * 关联饮食记录ID
     */
    private Long recordId;

    /**
     * 点赞数
     */
    private Integer likes;

    /**
     * 状态(0-删除,1-正常)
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