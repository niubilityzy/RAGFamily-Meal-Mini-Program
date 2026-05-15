package com.rag;

import com.domain.DietRecords;
import com.domain.Users;
import com.mapper.DietRecordsMapper;
import com.mapper.UsersMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Slf4j
@Service
public class HealthReportRAGService {

    @Autowired
    private VectorSearchService vectorSearchService;

    @Autowired
    private RAGService ragService;

    @Autowired
    private UsersMapper usersMapper;

    @Autowired
    private DietRecordsMapper dietRecordsMapper;

    private static final String SYSTEM_PROMPT_HEALTH_REPORT = """
            你是一位专业的营养师和健康顾问。基于用户的饮食历史数据，生成个性化的健康报告。
            报告应包含：
            1. 总体健康评分（0-100分）及评价
            2. 饮食结构分析（营养摄入均衡性）
            3. 发现的问题（如营养缺口、饮食风险等）
            4. 具体的改进建议
            5. 推荐的菜谱（基于用户喜好和健康目标）
            6. 下周目标设定
            
            报告要专业、客观、有建设性，用自然语言表达，避免纯数据堆砌。
            """;

    /**
     * 生成周期性健康报告
     * @param userId 用户ID
     * @param startDate 开始日期
     * @param endDate 结束日期
     * @param reportType 报告类型（周报/月报）
     * @return AI生成的健康报告
     */
    public HealthReport generateHealthReport(Long userId, Date startDate, Date endDate, String reportType) {
        Users user = usersMapper.selectByPrimaryKey(userId);
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }

        // 获取饮食记录
        List<DietRecords> dietRecords = dietRecordsMapper.selectByUserIdAndDateRange(userId, startDate, endDate);

        // 计算统计数据
        DietStatistics statistics = calculateDietStatistics(dietRecords);

        // 构建查询文本
        StringBuilder queryBuilder = new StringBuilder();
        queryBuilder.append("生成").append(reportType);
        queryBuilder.append("，用户目标：").append(getHealthGoalText(user.getHealthGoal()));
        queryBuilder.append("，平均每日热量：").append(statistics.getAvgCalories()).append("大卡");
        queryBuilder.append("，平均蛋白质：").append(statistics.getAvgProtein()).append("克");
        queryBuilder.append("，平均碳水：").append(statistics.getAvgCarbs()).append("克");
        queryBuilder.append("，平均脂肪：").append(statistics.getAvgFat()).append("克");
        queryBuilder.append("，记录天数：").append(statistics.getRecordDays());

        String queryText = queryBuilder.toString();
        log.info("健康报告查询: {}", queryText);

        // 检索相关报告模板
        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_HEALTH_REPORT,
                queryText,
                5
        );

        List<String> contexts = new ArrayList<>();
        for (VectorSearchService.SearchResult result : searchResults) {
            contexts.add(result.getContent());
        }

        // 使用RAG生成健康报告
        String ragResponse = ragService.generateRAGResponse(
                SYSTEM_PROMPT_HEALTH_REPORT,
                queryText,
                contexts
        );

        // 计算健康评分
        int healthScore = calculateHealthScore(statistics, user);

        HealthReport report = new HealthReport();
        report.setUserId(userId);
        report.setReportType(reportType);
        report.setStartDate(startDate);
        report.setEndDate(endDate);
        report.setHealthScore(healthScore);
        report.setGeneratedReport(ragResponse);
        report.setStatistics(statistics);

        return report;
    }

    /**
     * 生成周报
     */
    public HealthReport generateWeeklyReport(Long userId) {
        Date endDate = new Date();
        Date startDate = new Date(endDate.getTime() - 7 * 24 * 60 * 60 * 1000L);
        return generateHealthReport(userId, startDate, endDate, "周报");
    }

    /**
     * 生成月报
     */
    public HealthReport generateMonthlyReport(Long userId) {
        Date endDate = new Date();
        Date startDate = new Date(endDate.getTime() - 30L * 24 * 60 * 60 * 1000L);
        return generateHealthReport(userId, startDate, endDate, "月报");
    }

    /**
     * 计算饮食统计
     */
    private DietStatistics calculateDietStatistics(List<DietRecords> records) {
        DietStatistics stats = new DietStatistics();

        if (records == null || records.isEmpty()) {
            stats.setRecordDays(0);
            stats.setAvgCalories(BigDecimal.ZERO);
            stats.setAvgProtein(BigDecimal.ZERO);
            stats.setAvgCarbs(BigDecimal.ZERO);
            stats.setAvgFat(BigDecimal.ZERO);
            return stats;
        }

        BigDecimal totalCalories = BigDecimal.ZERO;
        BigDecimal totalProtein = BigDecimal.ZERO;
        BigDecimal totalCarbs = BigDecimal.ZERO;
        BigDecimal totalFat = BigDecimal.ZERO;

        for (DietRecords record : records) {
            if (record.getTotalCalories() != null) {
                totalCalories = totalCalories.add(record.getTotalCalories());
            }
            if (record.getTotalProtein() != null) {
                totalProtein = totalProtein.add(record.getTotalProtein());
            }
            if (record.getTotalCarbs() != null) {
                totalCarbs = totalCarbs.add(record.getTotalCarbs());
            }
            if (record.getTotalFat() != null) {
                totalFat = totalFat.add(record.getTotalFat());
            }
        }

        int days = records.size();
        stats.setRecordDays(days);
        stats.setAvgCalories(totalCalories.divide(new BigDecimal(days), 2, RoundingMode.HALF_UP));
        stats.setAvgProtein(totalProtein.divide(new BigDecimal(days), 2, RoundingMode.HALF_UP));
        stats.setAvgCarbs(totalCarbs.divide(new BigDecimal(days), 2, RoundingMode.HALF_UP));
        stats.setAvgFat(totalFat.divide(new BigDecimal(days), 2, RoundingMode.HALF_UP));

        return stats;
    }

    /**
     * 计算健康评分
     */
    private int calculateHealthScore(DietStatistics stats, Users user) {
        // 简化的评分逻辑
        int score = 70; // 基础分

        // 根据记录天数加分
        if (stats.getRecordDays() >= 7) {
            score += 10;
        } else if (stats.getRecordDays() >= 3) {
            score += 5;
        }

        // 根据营养摄入均衡性调整
        if (stats.getAvgProtein().compareTo(new BigDecimal(50)) > 0) {
            score += 5;
        }
        if (stats.getAvgCalories().compareTo(new BigDecimal(1200)) > 0 &&
                stats.getAvgCalories().compareTo(new BigDecimal(2500)) < 0) {
            score += 10;
        }

        return Math.min(100, Math.max(0, score));
    }

    private String getHealthGoalText(Byte goal) {
        if (goal == null) return "维持健康";
        switch (goal) {
            case 1: return "减脂";
            case 2: return "增重";
            case 3: return "维持健康";
            default: return "维持健康";
        }
    }

    /**
     * 健康报告
     */
    public static class HealthReport {
        private Long userId;
        private String reportType;
        private Date startDate;
        private Date endDate;
        private int healthScore;
        private String generatedReport;
        private DietStatistics statistics;

        public Long getUserId() { return userId; }
        public void setUserId(Long userId) { this.userId = userId; }
        public String getReportType() { return reportType; }
        public void setReportType(String reportType) { this.reportType = reportType; }
        public Date getStartDate() { return startDate; }
        public void setStartDate(Date startDate) { this.startDate = startDate; }
        public Date getEndDate() { return endDate; }
        public void setEndDate(Date endDate) { this.endDate = endDate; }
        public int getHealthScore() { return healthScore; }
        public void setHealthScore(int healthScore) { this.healthScore = healthScore; }
        public String getGeneratedReport() { return generatedReport; }
        public void setGeneratedReport(String generatedReport) { this.generatedReport = generatedReport; }
        public DietStatistics getStatistics() { return statistics; }
        public void setStatistics(DietStatistics statistics) { this.statistics = statistics; }
    }

    /**
     * 饮食统计
     */
    public static class DietStatistics {
        private int recordDays;
        private BigDecimal avgCalories;
        private BigDecimal avgProtein;
        private BigDecimal avgCarbs;
        private BigDecimal avgFat;

        public int getRecordDays() { return recordDays; }
        public void setRecordDays(int recordDays) { this.recordDays = recordDays; }
        public BigDecimal getAvgCalories() { return avgCalories; }
        public void setAvgCalories(BigDecimal avgCalories) { this.avgCalories = avgCalories; }
        public BigDecimal getAvgProtein() { return avgProtein; }
        public void setAvgProtein(BigDecimal avgProtein) { this.avgProtein = avgProtein; }
        public BigDecimal getAvgCarbs() { return avgCarbs; }
        public void setAvgCarbs(BigDecimal avgCarbs) { this.avgCarbs = avgCarbs; }
        public BigDecimal getAvgFat() { return avgFat; }
        public void setAvgFat(BigDecimal avgFat) { this.avgFat = avgFat; }
    }
}
