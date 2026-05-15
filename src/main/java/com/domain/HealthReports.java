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
public class HealthReports {
    /**
    * 报告ID
    */
    private Long id;

    /**
    * 用户ID
    */
    private Long userId;

    /**
    * 报告类型(1-每日,2-每周,3-每月)
    */
    private Byte reportType;

    /**
    * 周期开始日期
    */
    private Date periodStart;

    /**
    * 周期结束日期
    */
    private Date periodEnd;

    /**
    * 健康评分
    */
    private Integer score;

    /**
    * 总结
    */
    private String summary;

    /**
    * 建议
    */
    private String suggestions;

    /**
    * 下周重点
    */
    private String nextFocus;

    /**
    * 报告详情URL
    */
    private String reportUrl;

    /**
    * 创建时间
    */
    private Date createdTime;

    /**
    * 更新时间
    */
    private Date updatedTime;
}