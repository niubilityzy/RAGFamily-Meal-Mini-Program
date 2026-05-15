package com.mapper;

import com.domain.FamilyGroups;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface FamilyGroupsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(FamilyGroups record);

    int insertSelective(FamilyGroups record);

    FamilyGroups selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(FamilyGroups record);

    int updateByPrimaryKey(FamilyGroups record);
}