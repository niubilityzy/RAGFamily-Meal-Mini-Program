package com.mapper;

import com.domain.RecipeFoods;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface RecipeFoodsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(RecipeFoods record);

    int insertSelective(RecipeFoods record);

    RecipeFoods selectByPrimaryKey(Long id);

    /**
     * 根据菜谱ID查询食材列表
     */
    java.util.List<RecipeFoods> selectByRecipeId(Long recipeId);

    int updateByPrimaryKeySelective(RecipeFoods record);

    int updateByPrimaryKey(RecipeFoods record);

    /**
     * 根据菜谱ID删除食材
     */
    int deleteByRecipeId(Long recipeId);
}