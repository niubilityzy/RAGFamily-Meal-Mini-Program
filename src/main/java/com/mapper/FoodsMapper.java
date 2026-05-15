package com.mapper;

import com.domain.Foods;
import com.vo.FoodDetailVO;
import com.vo.FoodListVO;
import com.vo.FoodNutrientVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface FoodsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(Foods record);

    int insertSelective(Foods record);

    Foods selectByPrimaryKey(Long id);

    List<Foods> selectAll();

    int updateByPrimaryKeySelective(Foods record);

    int updateByPrimaryKey(Foods record);

    /**
     * 根据条件查询食材
     */
    List<Foods> selectByCondition(String keyword, Long categoryId, String season);

    /**
     * 查询食材详情（包含分类名称）
     */
    FoodDetailVO selectFoodDetailById(@Param("id") Long id);

    /**
     * 查询食材的营养成分列表
     */
    List<FoodNutrientVO> selectFoodNutrients(@Param("foodId") Long foodId);

    /**
     * 查询食材列表（包含主要营养成分）
     */
    List<FoodListVO> selectFoodListWithNutrients(@Param("keyword") String keyword,
                                                  @Param("categoryId") Long categoryId,
                                                  @Param("season") String season);
}