package com.rag;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@Slf4j
@Service
public class ReminderRAGService {

    @Autowired
    private VectorSearchService vectorSearchService;

    @Autowired
    private RAGService ragService;

    private static final String SYSTEM_PROMPT_REMINDER = """
            你是一位贴心的营养健康助手。基于用户的健康数据和风险类型，生成自然、温暖的个性化提醒。
            提醒要：
            1. 语气友好、不指责
            2. 具体指出问题
            3. 给出可行的建议
            4. 鼓励用户改善
            5. 不要太长，适合手机推送
            
            避免使用固定模板，每次回复都要个性化。
            """;

    /**
     * 生成营养缺口提醒
     */
    public String generateNutritionGapReminder(String userName, BigDecimal proteinGap,
                                                BigDecimal carbsGap, BigDecimal fatGap,
                                                BigDecimal caloriesGap) {
        StringBuilder queryBuilder = new StringBuilder();
        queryBuilder.append("用户").append(userName).append("的营养缺口提醒");

        boolean hasGap = false;
        if (proteinGap.compareTo(BigDecimal.ZERO) > 0) {
            queryBuilder.append("，蛋白质缺口").append(proteinGap).append("克");
            hasGap = true;
        }
        if (carbsGap.compareTo(BigDecimal.ZERO) > 0) {
            queryBuilder.append("，碳水缺口").append(carbsGap).append("克");
            hasGap = true;
        }
        if (fatGap.compareTo(BigDecimal.ZERO) > 0) {
            queryBuilder.append("，脂肪缺口").append(fatGap).append("克");
            hasGap = true;
        }
        if (caloriesGap.compareTo(BigDecimal.ZERO) > 0) {
            queryBuilder.append("，热量缺口").append(caloriesGap).append("大卡");
            hasGap = true;
        }

        if (!hasGap) {
            return generatePositiveReminder(userName);
        }

        return generateReminder(queryBuilder.toString(), "nutrition_gap");
    }

    /**
     * 生成食材过期提醒
     */
    public String generateFoodExpiryReminder(String userName, List<String> expiringFoods) {
        if (expiringFoods == null || expiringFoods.isEmpty()) {
            return null;
        }

        String query = String.format("用户%s的食材即将过期：%s",
                userName, String.join("、", expiringFoods));

        return generateReminder(query, "food_expiry");
    }

    /**
     * 生成饮食风险提醒
     */
    public String generateDietRiskReminder(String userName, String riskType, String riskDetail) {
        String query = String.format("用户%s的饮食风险：%s，详情：%s",
                userName, riskType, riskDetail);

        return generateReminder(query, "diet_risk");
    }

    /**
     * 生成健康目标进度提醒
     */
    public String generateGoalProgressReminder(String userName, String goalType,
                                                double progressPercent, String suggestion) {
        String query = String.format("用户%s的健康目标进度：%s完成%.0f%%，建议：%s",
                userName, goalType, progressPercent * 100, suggestion);

        return generateReminder(query, "goal_progress");
    }

    /**
     * 生成正面鼓励提醒
     */
    public String generatePositiveReminder(String userName) {
        String query = String.format("为用户%s生成一条正面鼓励的健康饮食提醒", userName);
        return generateReminder(query, "positive");
    }

    /**
     * 通用提醒生成
     */
    private String generateReminder(String query, String reminderType) {
        try {
            // 检索相关提醒模板
            List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                    MilvusCollectionManager.COLLECTION_REMINDER,
                    query,
                    3
            );

            List<String> contexts = new ArrayList<>();
            for (VectorSearchService.SearchResult result : searchResults) {
                contexts.add(result.getContent());
            }

            // 使用RAG生成个性化提醒
            return ragService.generateRAGResponse(SYSTEM_PROMPT_REMINDER, query, contexts);
        } catch (Exception e) {
            log.error("生成提醒失败: {}", e.getMessage());
            return "记得保持健康饮食哦！"; // 降级回复
        }
    }

    /**
     * 批量生成每日提醒
     */
    public List<Reminder> generateDailyReminders(Long userId, String userName,
                                                  BigDecimal proteinGap, BigDecimal carbsGap,
                                                  BigDecimal fatGap, BigDecimal caloriesGap,
                                                  List<String> expiringFoods) {
        List<Reminder> reminders = new ArrayList<>();

        // 营养缺口提醒
        String nutritionReminder = generateNutritionGapReminder(userName, proteinGap, carbsGap,
                fatGap, caloriesGap);
        if (nutritionReminder != null) {
            reminders.add(new Reminder("nutrition_gap", "营养提醒", nutritionReminder));
        }

        // 食材过期提醒
        String expiryReminder = generateFoodExpiryReminder(userName, expiringFoods);
        if (expiryReminder != null) {
            reminders.add(new Reminder("food_expiry", "食材提醒", expiryReminder));
        }

        return reminders;
    }

    /**
     * 提醒对象
     */
    public static class Reminder {
        private String type;
        private String title;
        private String content;

        public Reminder(String type, String title, String content) {
            this.type = type;
            this.title = title;
            this.content = content;
        }

        public String getType() { return type; }
        public void setType(String type) { this.type = type; }
        public String getTitle() { return title; }
        public void setTitle(String title) { this.title = title; }
        public String getContent() { return content; }
        public void setContent(String content) { this.content = content; }
    }
}
