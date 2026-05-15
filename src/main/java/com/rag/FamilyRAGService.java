package com.rag;

import com.domain.FamilyMembers;
import com.domain.Users;
import com.mapper.FamilyMembersMapper;
import com.mapper.UsersMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Slf4j
@Service
public class FamilyRAGService {

    @Autowired
    private VectorSearchService vectorSearchService;

    @Autowired
    private RAGService ragService;

    @Autowired
    private FamilyMembersMapper familyMembersMapper;

    @Autowired
    private UsersMapper usersMapper;

    private static final String SYSTEM_PROMPT_FAMILY = """
            你是一位专业的家庭营养师。基于家庭成员的不同需求（老人、孩子、成人），生成兼顾全家的膳食方案。
            方案应：
            1. 满足每个成员的营养需求
            2. 考虑食材的共用性（一道菜满足多人）
            3. 照顾不同口味偏好
            4. 考虑烹饪效率
            5. 提供替代方案（如有成员不能吃某道菜）
            
            回答要温馨、实用、考虑家庭实际情况。
            """;

    /**
     * 生成家庭膳食方案
     * @param familyId 家庭组ID
     * @return 家庭版膳食方案
     */
    public FamilyDietPlan generateFamilyDietPlan(Long familyId) {
        // 获取家庭成员
        List<FamilyMembers> members = familyMembersMapper.selectByFamilyId(familyId);
        if (members == null || members.isEmpty()) {
            throw new RuntimeException("家庭组没有成员");
        }

        // 构建家庭成员信息
        List<MemberInfo> memberInfos = new ArrayList<>();
        for (FamilyMembers member : members) {
            Users user = usersMapper.selectByPrimaryKey(member.getUserId());
            if (user != null) {
                MemberInfo info = new MemberInfo();
                info.setUserId(user.getId());
                info.setName(user.getNickname() != null ? user.getNickname() : user.getUsername());
                info.setAge(user.getAge());
                info.setGender(user.getGender());
                info.setHealthGoal(user.getHealthGoal());
                info.setRole(member.getRole());
                memberInfos.add(info);
            }
        }

        // 构建查询文本
        StringBuilder queryBuilder = new StringBuilder();
        queryBuilder.append("家庭膳食方案，共").append(memberInfos.size()).append("人：");
        for (MemberInfo info : memberInfos) {
            queryBuilder.append(info.getName())
                    .append("(")
                    .append(info.getAge() != null ? info.getAge() + "岁" : "")
                    .append(",")
                    .append(getRoleText(info.getRole()))
                    .append(",")
                    .append(getHealthGoalText(info.getHealthGoal()))
                    .append(") ");
        }

        String queryText = queryBuilder.toString();
        log.info("家庭膳食方案查询: {}", queryText);

        // 检索相关方案
        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_FAMILY_PREFERENCE,
                queryText,
                5
        );

        List<String> contexts = new ArrayList<>();
        for (VectorSearchService.SearchResult result : searchResults) {
            contexts.add(result.getContent());
        }

        // 使用RAG生成家庭膳食方案
        String ragResponse = ragService.generateRAGResponse(
                SYSTEM_PROMPT_FAMILY,
                queryText,
                contexts
        );

        FamilyDietPlan plan = new FamilyDietPlan();
        plan.setFamilyId(familyId);
        plan.setMembers(memberInfos);
        plan.setGeneratedPlan(ragResponse);

        return plan;
    }

    /**
     * 推荐全家适配的菜谱
     */
    public List<FamilyRecipeRecommendation> recommendFamilyRecipes(Long familyId, int topK) {
        FamilyDietPlan plan = generateFamilyDietPlan(familyId);

        // 构建查询
        StringBuilder queryBuilder = new StringBuilder();
        queryBuilder.append("适合全家").append(plan.getMembers().size()).append("人的菜谱：");
        for (MemberInfo member : plan.getMembers()) {
            queryBuilder.append(getHealthGoalText(member.getHealthGoal())).append(" ");
        }

        // 检索菜谱
        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_RECIPE,
                queryBuilder.toString(),
                topK * 2
        );

        // 过滤和排序
        List<FamilyRecipeRecommendation> recommendations = new ArrayList<>();
        for (VectorSearchService.SearchResult result : searchResults) {
            FamilyRecipeRecommendation rec = new FamilyRecipeRecommendation();
            rec.setRecipeId(Long.parseLong(result.getContent().split("\\|")[0].trim()));
            rec.setMatchScore(result.getScore());
            rec.setSuitableFor(plan.getMembers().stream()
                    .map(MemberInfo::getName)
                    .collect(Collectors.toList()));
            recommendations.add(rec);

            if (recommendations.size() >= topK) {
                break;
            }
        }

        return recommendations;
    }

    /**
     * 分析家庭食材共用性
     */
    public FamilyFoodAnalysis analyzeFamilyFoodSharing(Long familyId) {
        FamilyDietPlan plan = generateFamilyDietPlan(familyId);

        String query = String.format("家庭%s人食材共用方案", plan.getMembers().size());

        List<VectorSearchService.SearchResult> searchResults = vectorSearchService.search(
                MilvusCollectionManager.COLLECTION_FOOD,
                query,
                10
        );

        List<String> sharedFoods = searchResults.stream()
                .map(r -> r.getContent().split("\\|")[0].trim())
                .limit(10)
                .collect(Collectors.toList());

        FamilyFoodAnalysis analysis = new FamilyFoodAnalysis();
        analysis.setFamilyId(familyId);
        analysis.setRecommendedSharedFoods(sharedFoods);
        analysis.setMemberCount(plan.getMembers().size());

        return analysis;
    }

    private String getRoleText(Byte role) {
        if (role == null) return "成员";
        switch (role) {
            case 1: return "家长";
            case 2: return "老人";
            case 3: return "孩子";
            default: return "成员";
        }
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
     * 家庭膳食方案
     */
    public static class FamilyDietPlan {
        private Long familyId;
        private List<MemberInfo> members;
        private String generatedPlan;

        public Long getFamilyId() { return familyId; }
        public void setFamilyId(Long familyId) { this.familyId = familyId; }
        public List<MemberInfo> getMembers() { return members; }
        public void setMembers(List<MemberInfo> members) { this.members = members; }
        public String getGeneratedPlan() { return generatedPlan; }
        public void setGeneratedPlan(String generatedPlan) { this.generatedPlan = generatedPlan; }
    }

    /**
     * 成员信息
     */
    public static class MemberInfo {
        private Long userId;
        private String name;
        private Integer age;
        private Byte gender;
        private Byte healthGoal;
        private Byte role;

        public Long getUserId() { return userId; }
        public void setUserId(Long userId) { this.userId = userId; }
        public String getName() { return name; }
        public void setName(String name) { this.name = name; }
        public Integer getAge() { return age; }
        public void setAge(Integer age) { this.age = age; }
        public Byte getGender() { return gender; }
        public void setGender(Byte gender) { this.gender = gender; }
        public Byte getHealthGoal() { return healthGoal; }
        public void setHealthGoal(Byte healthGoal) { this.healthGoal = healthGoal; }
        public Byte getRole() { return role; }
        public void setRole(Byte role) { this.role = role; }
    }

    /**
     * 家庭菜谱推荐
     */
    public static class FamilyRecipeRecommendation {
        private Long recipeId;
        private double matchScore;
        private List<String> suitableFor;

        public Long getRecipeId() { return recipeId; }
        public void setRecipeId(Long recipeId) { this.recipeId = recipeId; }
        public double getMatchScore() { return matchScore; }
        public void setMatchScore(double matchScore) { this.matchScore = matchScore; }
        public List<String> getSuitableFor() { return suitableFor; }
        public void setSuitableFor(List<String> suitableFor) { this.suitableFor = suitableFor; }
    }

    /**
     * 家庭食材分析
     */
    public static class FamilyFoodAnalysis {
        private Long familyId;
        private int memberCount;
        private List<String> recommendedSharedFoods;

        public Long getFamilyId() { return familyId; }
        public void setFamilyId(Long familyId) { this.familyId = familyId; }
        public int getMemberCount() { return memberCount; }
        public void setMemberCount(int memberCount) { this.memberCount = memberCount; }
        public List<String> getRecommendedSharedFoods() { return recommendedSharedFoods; }
        public void setRecommendedSharedFoods(List<String> recommendedSharedFoods) { this.recommendedSharedFoods = recommendedSharedFoods; }
    }
}
