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
public class FamilyGroups {
    /**
    * 家庭组ID
    */
    private Long id;

    /**
    * 家庭组名称
    */
    private String groupName;

    /**
    * 创建者ID
    */
    private Long creatorId;

    /**
    * 描述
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