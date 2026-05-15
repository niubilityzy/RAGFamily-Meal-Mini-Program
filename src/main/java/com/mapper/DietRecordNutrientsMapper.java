package com.mapper;

import com.domain.DietRecordNutrients;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface DietRecordNutrientsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(DietRecordNutrients record);

    int insertSelective(DietRecordNutrients record);

    DietRecordNutrients selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(DietRecordNutrients record);

    int updateByPrimaryKey(DietRecordNutrients record);
}