package com.mapper;

import com.domain.FoodNutrients;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface FoodNutrientsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(FoodNutrients record);

    int insertSelective(FoodNutrients record);

    FoodNutrients selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(FoodNutrients record);

    int updateByPrimaryKey(FoodNutrients record);

    /**
     * 根据食材ID查询营养成分
     */
    List<FoodNutrients> selectByFoodId(@Param("foodId") Long foodId);

    /**
     * 根据食材ID删除营养成分
     */
    int deleteByFoodId(@Param("foodId") Long foodId);
}
