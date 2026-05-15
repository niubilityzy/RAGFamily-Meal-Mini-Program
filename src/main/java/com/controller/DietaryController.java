package com.controller;

import com.algorithm.NutritionCalculator;
import com.common.Result;
import com.domain.DietRecords;
import com.domain.Foods;
import com.domain.Recipes;
import com.service.DietaryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.util.Date;
import java.util.List;

@RestController
public class DietaryController {

    @Autowired
    private DietaryService dietaryService;

    @GetMapping("/food/list")
    public Result<List<Foods>> getFoodList(
            @RequestParam(required = false) Long categoryId,
            @RequestParam(required = false) String keyword) {
        List<Foods> list = dietaryService.getFoodList(categoryId, keyword);
        return Result.success(list);
    }

    @GetMapping("/food/{id}")
    public Result<Foods> getFoodDetail(@PathVariable Long id) {
        Foods food = dietaryService.getFoodDetail(id);
        return Result.success(food);
    }

    @GetMapping("/recipe/list")
    public Result<List<Recipes>> getRecipeList(
            @RequestParam(required = false) Integer difficulty,
            @RequestParam(required = false) Byte suitableDiet,
            @RequestParam(required = false) String keyword) {
        List<Recipes> list = dietaryService.getRecipeList(difficulty, suitableDiet, keyword);
        return Result.success(list);
    }

    @GetMapping("/recipe/{id}")
    public Result<Recipes> getRecipeDetail(@PathVariable Long id) {
        Recipes recipe = dietaryService.getRecipeDetail(id);
        return Result.success(recipe);
    }

    @GetMapping("/nutrition/calculate")
    public Result<NutritionCalculator.NutrientNeeds> calculateNutrientNeeds(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        NutritionCalculator.NutrientNeeds needs = dietaryService.calculateNutrientNeeds(userId);
        return Result.success(needs);
    }

    @GetMapping("/recommend/recipes")
    public Result<List<Long>> getRecommendRecipes(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        List<Long> recipeIds = dietaryService.getRecommendRecipes(userId);
        return Result.success(recipeIds);
    }

    @PostMapping("/diet/record")
    public Result<Void> addDietRecord(HttpServletRequest request, @RequestBody DietRecords record) {
        Long userId = (Long) request.getAttribute("userId");
        dietaryService.addDietRecord(userId, record);
        return Result.success();
    }

    @GetMapping("/diet/records")
    public Result<List<DietRecords>> getDietRecordList(
            HttpServletRequest request,
            @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd") Date startDate,
            @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd") Date endDate) {
        Long userId = (Long) request.getAttribute("userId");
        List<DietRecords> list = dietaryService.getDietRecordList(userId, startDate, endDate);
        return Result.success(list);
    }
}
