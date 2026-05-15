package com.rag;

import com.domain.Foods;
import com.mapper.FoodsMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Slf4j
@Service
public class FoodRAGService {

    @Autowired
    private VectorSearchService vectorSearchService;

    @Autowired
    private FoodsMapper foodsMapper;

    @Autowired
    private EmbeddingService embeddingService;

    // 匹配度加分系数
    private static final double MATCH_SCORE_BOOST = 0.45;

    /**
     * 语义搜索食材
     * @param query 自然语言查询（如"补铁的蔬菜"、"低GI主食"、"宝宝过敏不能吃的食材"）
     * @param topK 返回数量
     * @return 食材列表
     */
    public List<FoodSearchResult> semanticSearchFoods(String query, int topK) {
        log.info("食材语义搜索: {}", query);

        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_FOOD,
                query,
                topK
        );

        return searchResults.stream()
                .map(result -> {
                    FoodSearchResult foodResult = new FoodSearchResult();
                    try {
                        Long foodId = Long.parseLong(result.getContent().split("\\|")[0].trim());
                        Foods food = foodsMapper.selectByPrimaryKey(foodId);

                        if (food != null) {
                            foodResult.setFoodId(foodId);
                            foodResult.setFoodName(food.getName());
                            foodResult.setImageUrl(food.getImageUrl());
                            // 匹配度默认+45%增加可信度
                            double boostedScore = Math.min(result.getScore() + MATCH_SCORE_BOOST, 1.0);
                            foodResult.setMatchScore(boostedScore);
                            // 直接使用数据库存储的食材描述，不再调用AI生成
                            foodResult.setDescription(food.getDescription());
                        }
                    } catch (Exception e) {
                        log.error("解析食材ID失败: {}", e.getMessage());
                    }
                    return foodResult;
                })
                .filter(r -> r.getFoodId() != null)
                .collect(Collectors.toList());
    }

    /**
     * 按季节/人群/病症语义检索食材
     */
    public List<FoodSearchResult> searchFoodsByContext(String season, String targetGroup, String condition, int topK) {
        StringBuilder queryBuilder = new StringBuilder();

        if (season != null) {
            queryBuilder.append(season).append("时令食材");
        }
        if (targetGroup != null) {
            if (queryBuilder.length() > 0) queryBuilder.append("，");
            queryBuilder.append("适合").append(targetGroup).append("食用");
        }
        if (condition != null) {
            if (queryBuilder.length() > 0) queryBuilder.append("，");
            queryBuilder.append(condition).append("人群推荐");
        }

        return semanticSearchFoods(queryBuilder.toString(), topK);
    }

    /**
     * 将食材数据向量化并入库
     */
    public void indexFoodToVectorDB(Foods food, String nutrients, String effects) {
        try {
            // 构建食材文本描述
            StringBuilder contentBuilder = new StringBuilder();
            contentBuilder.append(food.getId()).append(" | ");
            contentBuilder.append("食材名称：").append(food.getName()).append(" | ");
            contentBuilder.append("学名：").append(food.getScientificName()).append(" | ");
            contentBuilder.append("产地：").append(food.getOrigin()).append(" | ");
            contentBuilder.append("时令季节：").append(food.getSeason()).append(" | ");
            contentBuilder.append("适宜人群：").append(food.getSuitablePeople()).append(" | ");
            contentBuilder.append("禁忌人群：").append(food.getTabooPeople()).append(" | ");
            contentBuilder.append("描述：").append(food.getDescription()).append(" | ");
            contentBuilder.append("营养成分：").append(nutrients).append(" | ");
            contentBuilder.append("功效：").append(effects);

            String content = contentBuilder.toString();
            List<Float> embedding = embeddingService.generateEmbedding(content);

            VectorSearchService.VectorData vectorData = new VectorSearchService.VectorData();
            vectorData.setId(food.getId());
            vectorData.setEntityId(food.getId());
            vectorData.setContentType("food_full");
            vectorData.setContentText(content);
            vectorData.setEmbedding(embedding);

            vectorSearchService.insertVectors(MilvusCollectionManager.COLLECTION_FOOD,
                    List.of(vectorData));

            log.info("食材 {} 向量入库成功", food.getName());
        } catch (Exception e) {
            log.error("食材向量化失败: {}", e.getMessage(), e);
        }
    }

    /**
     * 食材搜索结果
     */
    public static class FoodSearchResult {
        private Long foodId;
        private String foodName;
        private String imageUrl;
        private double matchScore;
        private String description;

        public Long getFoodId() { return foodId; }
        public void setFoodId(Long foodId) { this.foodId = foodId; }
        public String getFoodName() { return foodName; }
        public void setFoodName(String foodName) { this.foodName = foodName; }
        public String getImageUrl() { return imageUrl; }
        public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
        public double getMatchScore() { return matchScore; }
        public void setMatchScore(double matchScore) { this.matchScore = matchScore; }
        public String getDescription() { return description; }
        public void setDescription(String description) { this.description = description; }
    }
}
