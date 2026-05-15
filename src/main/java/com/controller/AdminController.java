package com.controller;

import com.common.Result;
import com.domain.*;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import com.mapper.*;
import com.vo.FoodDetailVO;
import com.vo.FoodListVO;
import com.vo.FoodNutrientVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@RestController
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private RecipesMapper recipesMapper;

    @Autowired
    private FoodsMapper foodsMapper;

    @Autowired
    private FoodCategoriesMapper foodCategoriesMapper;

    @Autowired
    private NutrientsMapper nutrientsMapper;

    @Autowired
    private FeedbacksMapper feedbacksMapper;

    @Autowired
    private UsersMapper usersMapper;

    @Autowired
    private RecipeFoodsMapper recipeFoodsMapper;

    @Autowired
    private RecipeStepsMapper recipeStepsMapper;

    @Autowired
    private FoodNutrientsMapper foodNutrientsMapper;

    // ==================== 菜谱管理 ====================

    @GetMapping("/recipe/list")
    public Result<PageInfo<Recipes>> getRecipeList(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) Integer difficulty,
            @RequestParam(required = false) Byte suitableDiet) {
        PageHelper.startPage(pageNum, pageSize);
        List<Recipes> list = recipesMapper.selectByCondition(keyword, difficulty, suitableDiet);
        return Result.success(new PageInfo<>(list));
    }

    @GetMapping("/recipe/{id}")
    public Result<Recipes> getRecipeDetail(@PathVariable Long id) {
        Recipes recipe = recipesMapper.selectByPrimaryKey(id);
        if (recipe != null) {
            // 查询食材和步骤
            List<RecipeFoods> foods = recipeFoodsMapper.selectByRecipeId(id);
            List<RecipeSteps> steps = recipeStepsMapper.selectByRecipeId(id);
            recipe.setFoods(foods);
            recipe.setSteps(steps);
        }
        return Result.success(recipe);
    }

    @PostMapping("/recipe")
    public Result<Void> createRecipe(@RequestBody Recipes recipe) {
        recipe.setStatus((byte) 1);
        recipe.setCreatedTime(new Date());
        recipe.setUpdatedTime(new Date());
        recipesMapper.insertSelective(recipe);

        // 保存食材
        if (recipe.getFoods() != null) {
            for (RecipeFoods food : recipe.getFoods()) {
                food.setRecipeId(recipe.getId());
                recipeFoodsMapper.insertSelective(food);
            }
        }

        // 保存步骤
        if (recipe.getSteps() != null) {
            for (RecipeSteps step : recipe.getSteps()) {
                step.setRecipeId(recipe.getId());
                recipeStepsMapper.insertSelective(step);
            }
        }

        return Result.success();
    }

    @PutMapping("/recipe/{id}")
    public Result<Void> updateRecipe(@PathVariable Long id, @RequestBody Recipes recipe) {
        recipe.setId(id);
        recipe.setUpdatedTime(new Date());
        recipesMapper.updateByPrimaryKeySelective(recipe);

        // 删除旧食材和步骤
        recipeFoodsMapper.deleteByRecipeId(id);
        recipeStepsMapper.deleteByRecipeId(id);

        // 保存新食材
        if (recipe.getFoods() != null) {
            for (RecipeFoods food : recipe.getFoods()) {
                food.setRecipeId(id);
                recipeFoodsMapper.insertSelective(food);
            }
        }

        // 保存新步骤
        if (recipe.getSteps() != null) {
            for (RecipeSteps step : recipe.getSteps()) {
                step.setRecipeId(id);
                recipeStepsMapper.insertSelective(step);
            }
        }

        return Result.success();
    }

    @DeleteMapping("/recipe/{id}")
    public Result<Void> deleteRecipe(@PathVariable Long id) {
        recipesMapper.deleteByPrimaryKey(id);
        return Result.success();
    }

    // ==================== 食材管理 ====================

    @GetMapping("/food/list")
    public Result<PageInfo<FoodListVO>> getFoodList(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) Long categoryId,
            @RequestParam(required = false) String season) {
        PageHelper.startPage(pageNum, pageSize);
        List<FoodListVO> list = foodsMapper.selectFoodListWithNutrients(keyword, categoryId, season);
        return Result.success(new PageInfo<>(list));
    }

    @GetMapping("/food/{id}")
    public Result<FoodDetailVO> getFoodDetail(@PathVariable Long id) {
        FoodDetailVO food = foodsMapper.selectFoodDetailById(id);
        if (food != null) {
            // 查询营养成分
            List<FoodNutrientVO> nutrients = foodsMapper.selectFoodNutrients(id);
            food.setNutrients(nutrients);
        }
        return Result.success(food);
    }

    @PostMapping("/food")
    public Result<Void> createFood(@RequestBody Foods food) {
        food.setStatus((byte) 1);
        food.setCreatedTime(new Date());
        food.setUpdatedTime(new Date());
        foodsMapper.insertSelective(food);
        return Result.success();
    }

    @PutMapping("/food/{id}")
    public Result<Void> updateFood(@PathVariable Long id, @RequestBody Foods food) {
        food.setId(id);
        food.setUpdatedTime(new Date());
        foodsMapper.updateByPrimaryKeySelective(food);
        return Result.success();
    }

    @DeleteMapping("/food/{id}")
    public Result<Void> deleteFood(@PathVariable Long id) {
        foodsMapper.deleteByPrimaryKey(id);
        return Result.success();
    }

    // ==================== 食材营养成分管理 ====================

    @GetMapping("/food/{foodId}/nutrients")
    public Result<List<FoodNutrients>> getFoodNutrients(@PathVariable Long foodId) {
        List<FoodNutrients> list = foodNutrientsMapper.selectByFoodId(foodId);
        return Result.success(list);
    }

    @PostMapping("/food/{foodId}/nutrients")
    public Result<Void> saveFoodNutrients(@PathVariable Long foodId, @RequestBody List<FoodNutrients> nutrients) {
        // 删除旧的营养成分
        foodNutrientsMapper.deleteByFoodId(foodId);
        
        // 保存新的营养成分
        if (nutrients != null) {
            for (FoodNutrients nutrient : nutrients) {
                nutrient.setFoodId(foodId);
                nutrient.setCreatedTime(new Date());
                nutrient.setUpdatedTime(new Date());
                foodNutrientsMapper.insertSelective(nutrient);
            }
        }
        return Result.success();
    }

    // ==================== 分类管理 ====================

    @GetMapping("/category/list")
    public Result<List<FoodCategories>> getCategoryList() {
        List<FoodCategories> list = foodCategoriesMapper.selectAll();
        return Result.success(list);
    }

    @PostMapping("/category")
    public Result<Void> createCategory(@RequestBody FoodCategories category) {
        category.setCreatedTime(new Date());
        category.setUpdatedTime(new Date());
        foodCategoriesMapper.insertSelective(category);
        return Result.success();
    }

    @PutMapping("/category/{id}")
    public Result<Void> updateCategory(@PathVariable Long id, @RequestBody FoodCategories category) {
        category.setId(id);
        category.setUpdatedTime(new Date());
        foodCategoriesMapper.updateByPrimaryKeySelective(category);
        return Result.success();
    }

    @DeleteMapping("/category/{id}")
    public Result<Void> deleteCategory(@PathVariable Long id) {
        foodCategoriesMapper.deleteByPrimaryKey(id);
        return Result.success();
    }

    // ==================== 营养成分管理 ====================

    @GetMapping("/nutrient/list")
    public Result<List<Nutrients>> getNutrientList() {
        List<Nutrients> list = nutrientsMapper.selectAll();
        return Result.success(list);
    }

    @PostMapping("/nutrient")
    public Result<Void> createNutrient(@RequestBody Nutrients nutrient) {
        nutrient.setCreatedTime(new Date());
        nutrient.setUpdatedTime(new Date());
        nutrientsMapper.insertSelective(nutrient);
        return Result.success();
    }

    @PutMapping("/nutrient/{id}")
    public Result<Void> updateNutrient(@PathVariable Long id, @RequestBody Nutrients nutrient) {
        nutrient.setId(id);
        nutrient.setUpdatedTime(new Date());
        nutrientsMapper.updateByPrimaryKeySelective(nutrient);
        return Result.success();
    }

    @DeleteMapping("/nutrient/{id}")
    public Result<Void> deleteNutrient(@PathVariable Long id) {
        nutrientsMapper.deleteByPrimaryKey(id);
        return Result.success();
    }

    // ==================== 用户反馈管理 ====================

    @GetMapping("/feedback/list")
    public Result<PageInfo<Feedbacks>> getFeedbackList(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) Integer feedbackType,
            @RequestParam(required = false) Integer status) {
        PageHelper.startPage(pageNum, pageSize);
        List<Feedbacks> list = feedbacksMapper.selectByCondition(feedbackType, status);
        return Result.success(new PageInfo<>(list));
    }

    @PutMapping("/feedback/{id}/status")
    public Result<Void> updateFeedbackStatus(@PathVariable Long id, @RequestBody StatusRequest request) {
        Feedbacks feedback = new Feedbacks();
        feedback.setId(id);
        feedback.setStatus(request.getStatus().byteValue());
        feedback.setUpdatedTime(new Date());
        feedbacksMapper.updateByPrimaryKeySelective(feedback);
        return Result.success();
    }

    @PostMapping("/feedback/{id}/reply")
    public Result<Void> replyFeedback(@PathVariable Long id, @RequestBody ReplyRequest request) {
        Feedbacks feedback = new Feedbacks();
        feedback.setId(id);
        feedback.setReply(request.getReply());
        feedback.setStatus((byte) 1);
        feedback.setUpdatedTime(new Date());
        feedbacksMapper.updateByPrimaryKeySelective(feedback);
        return Result.success();
    }

    @DeleteMapping("/feedback/{id}")
    public Result<Void> deleteFeedback(@PathVariable Long id) {
        feedbacksMapper.deleteByPrimaryKey(id);
        return Result.success();
    }

    // ==================== 用户管理 ====================

    @GetMapping("/user/list")
    public Result<PageInfo<Users>> getUserList(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String phone,
            @RequestParam(required = false) Integer status) {
        PageHelper.startPage(pageNum, pageSize);
        List<Users> list = usersMapper.selectByCondition(username, phone, status);
        return Result.success(new PageInfo<>(list));
    }

    @PutMapping("/user/{id}/status")
    public Result<Void> updateUserStatus(@PathVariable Long id, @RequestBody StatusRequest request) {
        Users user = new Users();
        user.setId(id);
        user.setStatus(request.getStatus().byteValue());
        user.setUpdatedTime(new Date());
        usersMapper.updateByPrimaryKeySelective(user);
        return Result.success();
    }

    // ==================== 请求DTO ====================

    public static class StatusRequest {
        private Integer status;

        public Integer getStatus() {
            return status;
        }

        public void setStatus(Integer status) {
            this.status = status;
        }
    }

    public static class ReplyRequest {
        private String reply;

        public String getReply() {
            return reply;
        }

        public void setReply(String reply) {
            this.reply = reply;
        }
    }
}
