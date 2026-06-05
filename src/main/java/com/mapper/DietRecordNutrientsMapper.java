package com.mapper;

import com.domain.DietRecordNutrients;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface DietRecordNutrientsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(DietRecordNutrients record);

    int insertSelective(DietRecordNutrients record);

    DietRecordNutrients selectByPrimaryKey(Long id);

    List<DietRecordNutrients> selectByRecordId(Long recordId);

    int updateByPrimaryKeySelective(DietRecordNutrients record);

    int updateByPrimaryKey(DietRecordNutrients record);
}
