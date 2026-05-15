package com.mapper;

import com.domain.UserNutrientGoals;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserNutrientGoalsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(UserNutrientGoals record);

    int insertSelective(UserNutrientGoals record);

    UserNutrientGoals selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(UserNutrientGoals record);

    int updateByPrimaryKey(UserNutrientGoals record);
}