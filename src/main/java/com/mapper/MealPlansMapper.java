package com.mapper;

import com.domain.MealPlans;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface MealPlansMapper {
    int deleteByPrimaryKey(Long id);

    int insert(MealPlans record);

    int insertSelective(MealPlans record);

    MealPlans selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(MealPlans record);

    int updateByPrimaryKey(MealPlans record);
}