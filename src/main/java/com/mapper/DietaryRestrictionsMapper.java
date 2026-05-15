package com.mapper;

import com.domain.DietaryRestrictions;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface DietaryRestrictionsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(DietaryRestrictions record);

    int insertSelective(DietaryRestrictions record);

    DietaryRestrictions selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(DietaryRestrictions record);

    int updateByPrimaryKey(DietaryRestrictions record);
}