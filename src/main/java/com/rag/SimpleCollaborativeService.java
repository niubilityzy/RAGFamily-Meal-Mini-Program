package com.rag;

import com.domain.Recipes;
import com.mapper.RecipesMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 最简协同过滤服务
 * 基于SQL统计，无复杂算法
 * 仅用于相似菜谱推荐/热门菜谱推荐
 */
@Slf4j
@Service
public class SimpleCollaborativeService {

    @Autowired
    private RecipesMapper recipesMapper;

    /**
     * 基于物品的最简协同过滤
     * 逻辑：用户查看某道菜 → 推荐同食材、同口味、同烹饪方式的热门菜谱
     * 本质：SQL分组统计 + 排序
     */
    public List<Recipes> recommendSimilarRecipes(Long recipeId, int limit) {
        log.info("基于物品协同过滤推荐，菜谱ID: {}, 数量: {}", recipeId, limit);

        // 直接调用Mapper中的SQL查询
        return recipesMapper.selectSimilarRecipes(recipeId, limit);
    }

    /**
     * 获取热门菜谱（基于收藏数排序）
     */
    public List<Recipes> getPopularRecipes(int limit) {
        log.info("获取热门菜谱，数量: {}", limit);
        return recipesMapper.selectPopularRecipes(limit);
    }

    /**
     * 获取同烹饪方式的菜谱
     */
    public List<Recipes> getRecipesBySameMethod(Long recipeId, int limit) {
        log.info("获取同烹饪方式菜谱，菜谱ID: {}, 数量: {}", recipeId, limit);
        return recipesMapper.selectBySameCookingMethod(recipeId, limit);
    }

    /**
     * 获取同菜系的菜谱
     */
    public List<Recipes> getRecipesBySameCuisine(Long recipeId, int limit) {
        log.info("获取同菜系菜谱，菜谱ID: {}, 数量: {}", recipeId, limit);
        return recipesMapper.selectBySameCuisineType(recipeId, limit);
    }
}
