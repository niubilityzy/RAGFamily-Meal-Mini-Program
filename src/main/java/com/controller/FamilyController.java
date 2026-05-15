package com.controller;

import com.common.Result;
import com.domain.FamilyFoods;
import com.service.FamilyService;
import com.vo.FamilyFoodVO;
import com.vo.FamilyGroupVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.util.List;

/**
 * 家庭群组管理Controller
 */
@RestController
@RequestMapping("/family")
public class FamilyController {

    @Autowired
    private FamilyService familyService;

    // ==================== 家庭群组管理 ====================

    /**
     * 创建家庭群组
     */
    @PostMapping("/group")
    public Result<FamilyGroupVO> createFamilyGroup(
            HttpServletRequest request,
            @RequestBody CreateFamilyGroupRequest createRequest) {
        Long userId = (Long) request.getAttribute("userId");
        FamilyGroupVO group = familyService.createFamilyGroup(
                userId,
                createRequest.getGroupName(),
                createRequest.getDescription()
        );
        return Result.success(group);
    }

    /**
     * 获取用户所在的家庭群组列表
     */
    @GetMapping("/group/list")
    public Result<List<FamilyGroupVO>> getUserFamilyGroups(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        List<FamilyGroupVO> groups = familyService.getUserFamilyGroups(userId);
        return Result.success(groups);
    }

    /**
     * 获取家庭群组详情
     */
    @GetMapping("/group/{familyId}")
    public Result<FamilyGroupVO> getFamilyGroupDetail(
            HttpServletRequest request,
            @PathVariable Long familyId) {
        Long userId = (Long) request.getAttribute("userId");
        FamilyGroupVO group = familyService.getFamilyGroupDetail(familyId, userId);
        return Result.success(group);
    }

    /**
     * 更新家庭群组信息
     */
    @PutMapping("/group/{familyId}")
    public Result<FamilyGroupVO> updateFamilyGroup(
            HttpServletRequest request,
            @PathVariable Long familyId,
            @RequestBody UpdateFamilyGroupRequest updateRequest) {
        Long userId = (Long) request.getAttribute("userId");
        FamilyGroupVO group = familyService.updateFamilyGroup(
                familyId,
                userId,
                updateRequest.getGroupName(),
                updateRequest.getDescription()
        );
        return Result.success(group);
    }

    /**
     * 解散家庭群组
     */
    @DeleteMapping("/group/{familyId}")
    public Result<Void> deleteFamilyGroup(
            HttpServletRequest request,
            @PathVariable Long familyId) {
        Long userId = (Long) request.getAttribute("userId");
        familyService.deleteFamilyGroup(familyId, userId);
        return Result.success();
    }

    // ==================== 家庭成员管理 ====================

    /**
     * 邀请成员加入家庭
     */
    @PostMapping("/group/{familyId}/invite")
    public Result<Void> inviteMember(
            HttpServletRequest request,
            @PathVariable Long familyId,
            @RequestBody InviteMemberRequest inviteRequest) {
        Long userId = (Long) request.getAttribute("userId");
        familyService.inviteMember(familyId, userId, inviteRequest.getUserId());
        return Result.success();
    }

    /**
     * 移除家庭成员
     */
    @PostMapping("/group/{familyId}/remove")
    public Result<Void> removeMember(
            HttpServletRequest request,
            @PathVariable Long familyId,
            @RequestBody RemoveMemberRequest removeRequest) {
        Long userId = (Long) request.getAttribute("userId");
        familyService.removeMember(familyId, userId, removeRequest.getUserId());
        return Result.success();
    }

    /**
     * 退出家庭群组
     */
    @PostMapping("/group/{familyId}/quit")
    public Result<Void> quitFamilyGroup(
            HttpServletRequest request,
            @PathVariable Long familyId) {
        Long userId = (Long) request.getAttribute("userId");
        familyService.quitFamilyGroup(familyId, userId);
        return Result.success();
    }

    // ==================== 家庭食材管理 ====================

    /**
     * 添加家庭食材
     */
    @PostMapping("/group/{familyId}/food")
    public Result<FamilyFoodVO> addFamilyFood(
            HttpServletRequest request,
            @PathVariable Long familyId,
            @RequestBody FamilyFoods food) {
        Long userId = (Long) request.getAttribute("userId");
        FamilyFoodVO result = familyService.addFamilyFood(familyId, userId, food);
        return Result.success(result);
    }

    /**
     * 获取家庭食材列表
     */
    @GetMapping("/group/{familyId}/food/list")
    public Result<List<FamilyFoodVO>> getFamilyFoods(
            HttpServletRequest request,
            @PathVariable Long familyId) {
        Long userId = (Long) request.getAttribute("userId");
        List<FamilyFoodVO> foods = familyService.getFamilyFoods(familyId, userId);
        return Result.success(foods);
    }

    /**
     * 更新家庭食材
     */
    @PutMapping("/food/{foodId}")
    public Result<FamilyFoodVO> updateFamilyFood(
            HttpServletRequest request,
            @PathVariable Long foodId,
            @RequestBody FamilyFoods foodUpdate) {
        Long userId = (Long) request.getAttribute("userId");
        FamilyFoodVO result = familyService.updateFamilyFood(foodId, userId, foodUpdate);
        return Result.success(result);
    }

    /**
     * 删除家庭食材
     */
    @DeleteMapping("/food/{foodId}")
    public Result<Void> deleteFamilyFood(
            HttpServletRequest request,
            @PathVariable Long foodId) {
        Long userId = (Long) request.getAttribute("userId");
        familyService.deleteFamilyFood(foodId, userId);
        return Result.success();
    }

    // ==================== 请求DTO ====================

    public static class CreateFamilyGroupRequest {
        private String groupName;
        private String description;

        public String getGroupName() { return groupName; }
        public void setGroupName(String groupName) { this.groupName = groupName; }
        public String getDescription() { return description; }
        public void setDescription(String description) { this.description = description; }
    }

    public static class UpdateFamilyGroupRequest {
        private String groupName;
        private String description;

        public String getGroupName() { return groupName; }
        public void setGroupName(String groupName) { this.groupName = groupName; }
        public String getDescription() { return description; }
        public void setDescription(String description) { this.description = description; }
    }

    public static class InviteMemberRequest {
        private Long userId;

        public Long getUserId() { return userId; }
        public void setUserId(Long userId) { this.userId = userId; }
    }

    public static class RemoveMemberRequest {
        private Long userId;

        public Long getUserId() { return userId; }
        public void setUserId(Long userId) { this.userId = userId; }
    }
}
