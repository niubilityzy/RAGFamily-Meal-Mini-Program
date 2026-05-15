package com.vo;

import lombok.Data;

import java.util.Date;
import java.util.List;

/**
 * 家庭群组VO
 */
@Data
public class FamilyGroupVO {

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
     * 创建者昵称
     */
    private String creatorNickname;

    /**
     * 描述
     */
    private String description;

    /**
     * 成员数量
     */
    private Integer memberCount;

    /**
     * 食材数量
     */
    private Integer foodCount;

    /**
     * 创建时间
     */
    private Date createdTime;

    /**
     * 更新时间
     */
    private Date updatedTime;

    /**
     * 成员列表
     */
    private List<FamilyMemberVO> members;

    /**
     * 当前用户在该家庭的角色：1-管理员，2-普通成员
     */
    private Byte currentUserRole;

    /**
     * 家庭组成员VO
     */
    @Data
    public static class FamilyMemberVO {
        /**
         * 成员ID
         */
        private Long id;

        /**
         * 用户ID
         */
        private Long userId;

        /**
         * 用户昵称
         */
        private String nickname;

        /**
         * 角色：1-管理员，2-普通成员
         */
        private Byte role;

        /**
         * 角色文本
         */
        private String roleText;

        /**
         * 加入时间
         */
        private Date joinTime;

        /**
         * 状态：0-已退出，1-正常
         */
        private Byte status;
    }
}
