package com.mapper;

import com.domain.FoodCategories;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface FoodCategoriesMapper {
    int deleteByPrimaryKey(Long id);

    int insert(FoodCategories record);

    int insertSelective(FoodCategories record);

    FoodCategories selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(FoodCategories record);

    int updateByPrimaryKey(FoodCategories record);

    /**
     * 查询所有分类
     */
    java.util.List<FoodCategories> selectAll();
}