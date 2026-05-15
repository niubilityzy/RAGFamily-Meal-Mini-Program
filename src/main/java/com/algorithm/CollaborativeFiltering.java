package com.algorithm;

import java.util.*;

public class CollaborativeFiltering {

    public static class RecommendResult {
        private List<Long> recommendedRecipeIds;

        public RecommendResult(List<Long> recommendedRecipeIds) {
            this.recommendedRecipeIds = recommendedRecipeIds;
        }

        public List<Long> getRecommendedRecipeIds() {
            return recommendedRecipeIds;
        }

        public void setRecommendedRecipeIds(List<Long> recommendedRecipeIds) {
            this.recommendedRecipeIds = recommendedRecipeIds;
        }
    }

    public static RecommendResult recommendRecipes(Map<Long, Map<Long, Double>> userRecipeRatings, Long targetUserId, List<Long> allRecipeIds, int topN) {
        Map<Long, Double> targetUserRatings = userRecipeRatings.get(targetUserId);
        if (targetUserRatings == null) {
            return new RecommendResult(new ArrayList<Long>());
        }

        Map<Long, Double> userSimilarities = new HashMap<Long, Double>();
        for (Map.Entry<Long, Map<Long, Double>> entry : userRecipeRatings.entrySet()) {
            Long userId = entry.getKey();
            if (!userId.equals(targetUserId)) {
                double similarity = calculateCosineSimilarity(targetUserRatings, entry.getValue());
                userSimilarities.put(userId, similarity);
            }
        }

        Map<Long, Double> recipeScores = new HashMap<Long, Double>();
        for (Long recipeId : allRecipeIds) {
            if (!targetUserRatings.containsKey(recipeId)) {
                double score = 0.0;
                double totalSimilarity = 0.0;
                for (Map.Entry<Long, Double> entry : userSimilarities.entrySet()) {
                    Long userId = entry.getKey();
                    double similarity = entry.getValue();
                    Map<Long, Double> userRatings = userRecipeRatings.get(userId);
                    if (userRatings != null && userRatings.containsKey(recipeId)) {
                        score += similarity * userRatings.get(recipeId);
                        totalSimilarity += Math.abs(similarity);
                    }
                }
                if (totalSimilarity > 0) {
                    recipeScores.put(recipeId, score / totalSimilarity);
                }
            }
        }

        List<Map.Entry<Long, Double>> sortedRecipes = new ArrayList<Map.Entry<Long, Double>>(recipeScores.entrySet());
        Collections.sort(sortedRecipes, new Comparator<Map.Entry<Long, Double>>() {
            @Override
            public int compare(Map.Entry<Long, Double> o1, Map.Entry<Long, Double> o2) {
                return o2.getValue().compareTo(o1.getValue());
            }
        });

        List<Long> topRecipes = new ArrayList<Long>();
        for (int i = 0; i < Math.min(topN, sortedRecipes.size()); i++) {
            topRecipes.add(sortedRecipes.get(i).getKey());
        }

        return new RecommendResult(topRecipes);
    }

    private static double calculateCosineSimilarity(Map<Long, Double> ratings1, Map<Long, Double> ratings2) {
        double dotProduct = 0.0;
        double norm1 = 0.0;
        double norm2 = 0.0;

        Set<Long> commonItems = new HashSet<Long>(ratings1.keySet());
        commonItems.retainAll(ratings2.keySet());

        for (Long itemId : commonItems) {
            double r1 = ratings1.get(itemId);
            double r2 = ratings2.get(itemId);
            dotProduct += r1 * r2;
        }

        for (Double rating : ratings1.values()) {
            norm1 += rating * rating;
        }

        for (Double rating : ratings2.values()) {
            norm2 += rating * rating;
        }

        if (norm1 == 0 || norm2 == 0) {
            return 0.0;
        }

        return dotProduct / (Math.sqrt(norm1) * Math.sqrt(norm2));
    }
}
