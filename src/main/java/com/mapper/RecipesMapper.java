package com.mapper;

import com.domain.Recipes;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface RecipesMapper {
    int deleteByPrimaryKey(Long id);

    int insert(Recipes record);

    int insertSelective(Recipes record);

    Recipes selectByPrimaryKey(Long id);

    List<Recipes> selectAll();

    int updateByPrimaryKeySelective(Recipes record);

    int updateByPrimaryKey(Recipes record);

    /**
     * 最简协同过滤：推荐相似菜谱
     * 同食材、同烹饪方式、同口味的其他热门菜谱
     */
    List<Recipes> selectSimilarRecipes(Long recipeId, int limit);

    /**
     * 获取热门菜谱（按收藏数排序）
     */
    List<Recipes> selectPopularRecipes(int limit);

    /**
     * 获取同烹饪方式的菜谱
     */
    List<Recipes> selectBySameCookingMethod(Long recipeId, int limit);

    /**
     * 获取同菜系的菜谱
     */
    List<Recipes> selectBySameCuisineType(Long recipeId, int limit);

    /**
     * 根据条件查询菜谱
     */
    List<Recipes> selectByCondition(String keyword, Integer difficulty, Byte suitableDiet);
}