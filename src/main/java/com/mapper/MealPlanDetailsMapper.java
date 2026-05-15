package com.mapper;

import com.domain.MealPlanDetails;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface MealPlanDetailsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(MealPlanDetails record);

    int insertSelective(MealPlanDetails record);

    MealPlanDetails selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(MealPlanDetails record);

    int updateByPrimaryKey(MealPlanDetails record);
}