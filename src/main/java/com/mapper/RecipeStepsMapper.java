package com.mapper;

import com.domain.RecipeSteps;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface RecipeStepsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(RecipeSteps record);

    int insertSelective(RecipeSteps record);

    RecipeSteps selectByPrimaryKey(Long id);

    /**
     * 根据菜谱ID查询步骤列表
     */
    java.util.List<RecipeSteps> selectByRecipeId(Long recipeId);

    int updateByPrimaryKeySelective(RecipeSteps record);

    int updateByPrimaryKey(RecipeSteps record);

    /**
     * 根据菜谱ID删除步骤
     */
    int deleteByRecipeId(Long recipeId);
}