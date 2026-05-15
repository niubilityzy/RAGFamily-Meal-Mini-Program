package com.service;

import com.common.BusinessException;
import com.domain.*;
import com.mapper.*;
import com.vo.FamilyFoodVO;
import com.vo.FamilyGroupVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

@Service
public class FamilyService {

    @Autowired
    private FamilyGroupsMapper familyGroupsMapper;

    @Autowired
    private FamilyMembersMapper familyMembersMapper;

    @Autowired
    private FamilyFoodsMapper familyFoodsMapper;

    @Autowired
    private UsersMapper usersMapper;

    @Autowired
    private FoodsMapper foodsMapper;

    /**
     * 创建家庭群组
     */
    @Transactional
    public FamilyGroupVO createFamilyGroup(Long userId, String groupName, String description) {
        // 检查用户是否已创建过家庭群组（一个用户只能创建一个家庭）
        // 这里可以根据业务需求调整

        // 创建家庭群组
        FamilyGroups familyGroup = new FamilyGroups();
        familyGroup.setGroupName(groupName);
        familyGroup.setCreatorId(userId);
        familyGroup.setDescription(description);
        familyGroup.setCreatedTime(new Date());
        familyGroup.setUpdatedTime(new Date());
        familyGroupsMapper.insertSelective(familyGroup);

        // 创建者自动成为管理员
        FamilyMembers member = new FamilyMembers();
        member.setFamilyId(familyGroup.getId());
        member.setUserId(userId);
        member.setRole((byte) 1); // 1-管理员
        member.setJoinTime(new Date());
        member.setStatus((byte) 1); // 1-正常
        familyMembersMapper.insertSelective(member);

        return convertToGroupVO(familyGroup, userId);
    }

    /**
     * 获取用户所在的家庭群组列表
     */
    public List<FamilyGroupVO> getUserFamilyGroups(Long userId) {
        // 查询用户所有有效的家庭组成员记录
        List<FamilyMembers> memberships = familyMembersMapper.selectByUserId(userId);

        List<FamilyGroupVO> result = new ArrayList<>();
        for (FamilyMembers membership : memberships) {
            if (membership.getStatus() != null && membership.getStatus() == 1) {
                FamilyGroups group = familyGroupsMapper.selectByPrimaryKey(membership.getFamilyId());
                if (group != null) {
                    FamilyGroupVO vo = convertToGroupVO(group, userId);
                    vo.setCurrentUserRole(membership.getRole());
                    result.add(vo);
                }
            }
        }
        return result;
    }

    /**
     * 获取家庭群组详情
     */
    public FamilyGroupVO getFamilyGroupDetail(Long familyId, Long userId) {
        // 检查用户是否属于该家庭
        checkFamilyMembership(familyId, userId);

        FamilyGroups group = familyGroupsMapper.selectByPrimaryKey(familyId);
        if (group == null) {
            throw new BusinessException("家庭群组不存在");
        }

        FamilyGroupVO vo = convertToGroupVO(group, userId);

        // 获取成员列表
        List<FamilyMembers> members = familyMembersMapper.selectByFamilyId(familyId);
        List<FamilyGroupVO.FamilyMemberVO> memberVOList = new ArrayList<>();

        for (FamilyMembers member : members) {
            FamilyGroupVO.FamilyMemberVO memberVO = new FamilyGroupVO.FamilyMemberVO();
            memberVO.setId(member.getId());
            memberVO.setUserId(member.getUserId());
            memberVO.setRole(member.getRole());
            memberVO.setRoleText(member.getRole() != null && member.getRole() == 1 ? "管理员" : "普通成员");
            memberVO.setJoinTime(member.getJoinTime());
            memberVO.setStatus(member.getStatus());

            // 获取用户信息
            Users user = usersMapper.selectByPrimaryKey(member.getUserId());
            if (user != null) {
                memberVO.setNickname(user.getNickname());
            }

            memberVOList.add(memberVO);

            // 设置当前用户的角色
            if (member.getUserId().equals(userId)) {
                vo.setCurrentUserRole(member.getRole());
            }
        }

        vo.setMembers(memberVOList);
        vo.setMemberCount(memberVOList.size());

        return vo;
    }

    /**
     * 更新家庭群组信息
     */
    @Transactional
    public FamilyGroupVO updateFamilyGroup(Long familyId, Long userId, String groupName, String description) {
        // 检查是否是管理员
        checkFamilyAdmin(familyId, userId);

        FamilyGroups group = familyGroupsMapper.selectByPrimaryKey(familyId);
        if (group == null) {
            throw new BusinessException("家庭群组不存在");
        }

        if (groupName != null && !groupName.isEmpty()) {
            group.setGroupName(groupName);
        }
        if (description != null) {
            group.setDescription(description);
        }
        group.setUpdatedTime(new Date());
        familyGroupsMapper.updateByPrimaryKeySelective(group);

        return convertToGroupVO(group, userId);
    }

    /**
     * 解散家庭群组
     */
    @Transactional
    public void deleteFamilyGroup(Long familyId, Long userId) {
        // 检查是否是管理员
        checkFamilyAdmin(familyId, userId);

        // 删除家庭食材
        // 这里可以根据需求决定是否保留历史记录

        // 删除家庭成员（软删除）
        List<FamilyMembers> members = familyMembersMapper.selectByFamilyId(familyId);
        for (FamilyMembers member : members) {
            member.setStatus((byte) 0); // 0-已退出
            familyMembersMapper.updateByPrimaryKeySelective(member);
        }

        // 删除家庭群组
        familyGroupsMapper.deleteByPrimaryKey(familyId);
    }

    /**
     * 邀请成员加入家庭
     */
    @Transactional
    public void inviteMember(Long familyId, Long userId, Long inviteUserId) {
        // 检查邀请者是否属于该家庭
        checkFamilyMembership(familyId, userId);

        // 检查被邀请用户是否存在
        Users inviteUser = usersMapper.selectByPrimaryKey(inviteUserId);
        if (inviteUser == null) {
            throw new BusinessException("被邀请用户不存在");
        }

        // 检查用户是否已经是家庭成员
        List<FamilyMembers> existingMembers = familyMembersMapper.selectByFamilyId(familyId);
        for (FamilyMembers member : existingMembers) {
            if (member.getUserId().equals(inviteUserId) && member.getStatus() == 1) {
                throw new BusinessException("该用户已经是家庭成员");
            }
        }

        // 添加成员
        FamilyMembers member = new FamilyMembers();
        member.setFamilyId(familyId);
        member.setUserId(inviteUserId);
        member.setRole((byte) 2); // 2-普通成员
        member.setJoinTime(new Date());
        member.setStatus((byte) 1); // 1-正常
        familyMembersMapper.insertSelective(member);
    }

    /**
     * 移除家庭成员
     */
    @Transactional
    public void removeMember(Long familyId, Long userId, Long memberUserId) {
        // 检查是否是管理员
        checkFamilyAdmin(familyId, userId);

        // 不能移除自己
        if (userId.equals(memberUserId)) {
            throw new BusinessException("不能移除自己，如需退出请使用退出功能");
        }

        // 查找成员记录
        List<FamilyMembers> members = familyMembersMapper.selectByFamilyId(familyId);
        for (FamilyMembers member : members) {
            if (member.getUserId().equals(memberUserId)) {
                member.setStatus((byte) 0); // 0-已退出
                familyMembersMapper.updateByPrimaryKeySelective(member);
                return;
            }
        }

        throw new BusinessException("该用户不是家庭成员");
    }

    /**
     * 退出家庭群组
     */
    @Transactional
    public void quitFamilyGroup(Long familyId, Long userId) {
        // 检查是否是成员
        checkFamilyMembership(familyId, userId);

        // 检查是否是管理员
        FamilyMembers adminMember = null;
        List<FamilyMembers> members = familyMembersMapper.selectByFamilyId(familyId);
        for (FamilyMembers member : members) {
            if (member.getUserId().equals(userId)) {
                adminMember = member;
                break;
            }
        }

        if (adminMember != null && adminMember.getRole() == 1) {
            // 是管理员，检查是否还有其他管理员
            boolean hasOtherAdmin = false;
            for (FamilyMembers member : members) {
                if (!member.getUserId().equals(userId) && member.getRole() == 1 && member.getStatus() == 1) {
                    hasOtherAdmin = true;
                    break;
                }
            }
            if (!hasOtherAdmin) {
                throw new BusinessException("您是唯一管理员，请先指定其他管理员或解散家庭群组");
            }
        }

        // 退出
        for (FamilyMembers member : members) {
            if (member.getUserId().equals(userId)) {
                member.setStatus((byte) 0); // 0-已退出
                familyMembersMapper.updateByPrimaryKeySelective(member);
                return;
            }
        }
    }

    // ==================== 家庭食材管理 ====================

    /**
     * 添加家庭食材
     */
    @Transactional
    public FamilyFoodVO addFamilyFood(Long familyId, Long userId, FamilyFoods food) {
        // 检查是否属于该家庭
        checkFamilyMembership(familyId, userId);

        // 检查食材是否存在
        Foods baseFood = foodsMapper.selectByPrimaryKey(food.getFoodId());
        if (baseFood == null) {
            throw new BusinessException("食材不存在");
        }

        food.setFamilyId(familyId);
        food.setAddedBy(userId);
        food.setCreatedTime(new Date());
        food.setUpdatedTime(new Date());
        familyFoodsMapper.insertSelective(food);

        return convertToFoodVO(food, baseFood);
    }

    /**
     * 获取家庭食材列表
     */
    public List<FamilyFoodVO> getFamilyFoods(Long familyId, Long userId) {
        // 检查是否属于该家庭
        checkFamilyMembership(familyId, userId);

        List<FamilyFoods> foods = familyFoodsMapper.selectByFamilyId(familyId);
        List<FamilyFoodVO> result = new ArrayList<>();

        for (FamilyFoods food : foods) {
            Foods baseFood = foodsMapper.selectByPrimaryKey(food.getFoodId());
            result.add(convertToFoodVO(food, baseFood));
        }

        return result;
    }

    /**
     * 更新家庭食材
     */
    @Transactional
    public FamilyFoodVO updateFamilyFood(Long foodId, Long userId, FamilyFoods foodUpdate) {
        FamilyFoods existingFood = familyFoodsMapper.selectByPrimaryKey(foodId);
        if (existingFood == null) {
            throw new BusinessException("家庭食材不存在");
        }

        // 检查是否属于该家庭
        checkFamilyMembership(existingFood.getFamilyId(), userId);

        // 更新字段
        if (foodUpdate.getQuantity() != null) {
            existingFood.setQuantity(foodUpdate.getQuantity());
        }
        if (foodUpdate.getUnit() != null) {
            existingFood.setUnit(foodUpdate.getUnit());
        }
        if (foodUpdate.getPurchaseDate() != null) {
            existingFood.setPurchaseDate(foodUpdate.getPurchaseDate());
        }
        if (foodUpdate.getExpiryDate() != null) {
            existingFood.setExpiryDate(foodUpdate.getExpiryDate());
        }
        if (foodUpdate.getStorageMethod() != null) {
            existingFood.setStorageMethod(foodUpdate.getStorageMethod());
        }
        existingFood.setUpdatedTime(new Date());

        familyFoodsMapper.updateByPrimaryKeySelective(existingFood);

        Foods baseFood = foodsMapper.selectByPrimaryKey(existingFood.getFoodId());
        return convertToFoodVO(existingFood, baseFood);
    }

    /**
     * 删除家庭食材
     */
    @Transactional
    public void deleteFamilyFood(Long foodId, Long userId) {
        FamilyFoods food = familyFoodsMapper.selectByPrimaryKey(foodId);
        if (food == null) {
            throw new BusinessException("家庭食材不存在");
        }

        // 检查是否属于该家庭
        checkFamilyMembership(food.getFamilyId(), userId);

        familyFoodsMapper.deleteByPrimaryKey(foodId);
    }

    /**
     * 获取家庭食材库存中的食材名称列表（用于推荐菜谱）
     */
    public List<String> getFamilyFoodNames(Long familyId) {
        List<FamilyFoods> foods = familyFoodsMapper.selectByFamilyId(familyId);
        List<String> foodNames = new ArrayList<>();

        for (FamilyFoods food : foods) {
            Foods baseFood = foodsMapper.selectByPrimaryKey(food.getFoodId());
            if (baseFood != null) {
                foodNames.add(baseFood.getName());
            }
        }

        return foodNames;
    }

    /**
     * 获取用户所在家庭的食材名称列表
     */
    public List<String> getUserFamilyFoodNames(Long userId) {
        // 获取用户所在的家庭
        List<FamilyMembers> memberships = familyMembersMapper.selectByUserId(userId);
        Set<String> allFoodNames = new HashSet<>();

        for (FamilyMembers membership : memberships) {
            if (membership.getStatus() != null && membership.getStatus() == 1) {
                List<String> familyFoods = getFamilyFoodNames(membership.getFamilyId());
                allFoodNames.addAll(familyFoods);
            }
        }

        return new ArrayList<>(allFoodNames);
    }

    // ==================== 私有方法 ====================

    /**
     * 检查用户是否属于该家庭
     */
    private void checkFamilyMembership(Long familyId, Long userId) {
        List<FamilyMembers> members = familyMembersMapper.selectByFamilyId(familyId);
        boolean isMember = false;
        for (FamilyMembers member : members) {
            if (member.getUserId().equals(userId) && member.getStatus() == 1) {
                isMember = true;
                break;
            }
        }
        if (!isMember) {
            throw new BusinessException("您不是该家庭的成员");
        }
    }

    /**
     * 检查用户是否是家庭管理员
     */
    private void checkFamilyAdmin(Long familyId, Long userId) {
        List<FamilyMembers> members = familyMembersMapper.selectByFamilyId(familyId);
        boolean isAdmin = false;
        for (FamilyMembers member : members) {
            if (member.getUserId().equals(userId) && member.getRole() == 1 && member.getStatus() == 1) {
                isAdmin = true;
                break;
            }
        }
        if (!isAdmin) {
            throw new BusinessException("您不是该家庭的管理员");
        }
    }

    /**
     * 转换为GroupVO
     */
    private FamilyGroupVO convertToGroupVO(FamilyGroups group, Long currentUserId) {
        FamilyGroupVO vo = new FamilyGroupVO();
        vo.setId(group.getId());
        vo.setGroupName(group.getGroupName());
        vo.setCreatorId(group.getCreatorId());
        vo.setDescription(group.getDescription());
        vo.setCreatedTime(group.getCreatedTime());
        vo.setUpdatedTime(group.getUpdatedTime());

        // 获取创建者昵称
        Users creator = usersMapper.selectByPrimaryKey(group.getCreatorId());
        if (creator != null) {
            vo.setCreatorNickname(creator.getNickname());
        }

        // 获取成员数量
        List<FamilyMembers> members = familyMembersMapper.selectByFamilyId(group.getId());
        vo.setMemberCount(members.size());

        return vo;
    }

    /**
     * 转换为FoodVO
     */
    private FamilyFoodVO convertToFoodVO(FamilyFoods familyFood, Foods baseFood) {
        FamilyFoodVO vo = new FamilyFoodVO();
        vo.setId(familyFood.getId());
        vo.setFamilyId(familyFood.getFamilyId());
        vo.setFoodId(familyFood.getFoodId());
        vo.setQuantity(familyFood.getQuantity());
        vo.setUnit(familyFood.getUnit());
        vo.setPurchaseDate(familyFood.getPurchaseDate());
        vo.setExpiryDate(familyFood.getExpiryDate());
        vo.setStorageMethod(familyFood.getStorageMethod());
        vo.setAddedBy(familyFood.getAddedBy());
        vo.setCreatedTime(familyFood.getCreatedTime());
        vo.setUpdatedTime(familyFood.getUpdatedTime());

        // 食材信息
        if (baseFood != null) {
            vo.setFoodName(baseFood.getName());
            vo.setFoodImage(baseFood.getImageUrl());
        }

        // 添加人信息
        Users adder = usersMapper.selectByPrimaryKey(familyFood.getAddedBy());
        if (adder != null) {
            vo.setAddedByNickname(adder.getNickname());
        }

        // 计算过期信息
        if (familyFood.getExpiryDate() != null) {
            long diff = familyFood.getExpiryDate().getTime() - System.currentTimeMillis();
            int days = (int) (diff / (1000 * 60 * 60 * 24));
            vo.setDaysUntilExpiry(days);
            vo.setExpiringSoon(days <= 3 && days >= 0);
        }

        return vo;
    }
}
