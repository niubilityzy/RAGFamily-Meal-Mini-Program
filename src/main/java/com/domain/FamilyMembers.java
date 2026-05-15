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
public class FamilyMembers {
    /**
    * ID
    */
    private Long id;

    /**
    * 家庭组ID
    */
    private Long familyId;

    /**
    * 用户ID
    */
    private Long userId;

    /**
    * 角色(1-管理员,2-普通成员)
    */
    private Byte role;

    /**
    * 加入时间
    */
    private Date joinTime;

    /**
    * 状态(0-已退出,1-正常)
    */
    private Byte status;
}