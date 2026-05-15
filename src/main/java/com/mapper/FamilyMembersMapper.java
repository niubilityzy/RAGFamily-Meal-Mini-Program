package com.mapper;

import com.domain.FamilyMembers;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface FamilyMembersMapper {
    int deleteByPrimaryKey(Long id);

    int insert(FamilyMembers record);

    int insertSelective(FamilyMembers record);

    FamilyMembers selectByPrimaryKey(Long id);

    /**
     * 根据家庭组ID查询成员列表
     */
    java.util.List<FamilyMembers> selectByFamilyId(Long familyId);

    /**
     * 根据用户ID查询成员列表
     */
    java.util.List<FamilyMembers> selectByUserId(Long userId);

    int updateByPrimaryKeySelective(FamilyMembers record);

    int updateByPrimaryKey(FamilyMembers record);
}