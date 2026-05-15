package com.rag;

import io.milvus.client.MilvusServiceClient;
import io.milvus.grpc.SearchResults;
import io.milvus.param.MetricType;
import io.milvus.param.dml.SearchParam;
import io.milvus.response.FieldDataWrapper;
import io.milvus.response.SearchResultsWrapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

@Slf4j
@Service
public class VectorSearchService {

    @Autowired
    private MilvusServiceClient milvusClient;

    @Autowired
    private EmbeddingService embeddingService;

    /**
     * 向量搜索
     * @param collectionName 集合名称
     * @param queryText 查询文本
     * @param topK 返回结果数量
     * @return 搜索结果列表
     */
    public List<SearchResult> search(String collectionName, String queryText, int topK) {
        List<Float> queryVector = embeddingService.generateEmbedding(queryText);
        return searchByVector(collectionName, queryVector, topK, null);
    }

    /**
     * 带过滤条件的向量搜索
     * @param collectionName 集合名称
     * @param queryText 查询文本
     * @param topK 返回结果数量
     * @param filterExpr 过滤表达式
     * @return 搜索结果列表
     */
    public List<SearchResult> searchWithFilter(String collectionName, String queryText, int topK, String filterExpr) {
        List<Float> queryVector = embeddingService.generateEmbedding(queryText);
        return searchByVector(collectionName, queryVector, topK, filterExpr);
    }

    /**
     * 使用向量进行搜索
     */
    public List<SearchResult> searchByVector(String collectionName, List<Float> queryVector, int topK, String filterExpr) {
        try {
            // 根据集合名称获取对应的字段列表
            List<String> outputFields = getOutputFieldsForCollection(collectionName);

            SearchParam.Builder searchParamBuilder = SearchParam.newBuilder()
                    .withCollectionName(collectionName)
                    .withMetricType(MetricType.COSINE)
                    .withTopK(topK)
                    .withVectors(Collections.singletonList(queryVector))
                    .withVectorFieldName("embedding")
                    .withOutFields(outputFields);

            if (filterExpr != null && !filterExpr.isEmpty()) {
                searchParamBuilder.withExpr(filterExpr);
            }

            SearchResults results = milvusClient.search(searchParamBuilder.build()).getData();
            SearchResultsWrapper wrapper = new SearchResultsWrapper(results.getResults());

            List<SearchResult> searchResults = new ArrayList<>();

            // 获取分数列表
            List<SearchResultsWrapper.IDScore> idScores = wrapper.getIDScore(0);
            if (idScores == null || idScores.isEmpty()) {
                return searchResults;
            }

            // 使用 FieldDataWrapper 获取字段数据
            io.milvus.response.FieldDataWrapper idField = wrapper.getFieldWrapper("id");
            io.milvus.response.FieldDataWrapper contentField = wrapper.getFieldWrapper("content_text");

            int rowCount = idScores.size();
            for (int i = 0; i < rowCount; i++) {
                SearchResult result = new SearchResult();

                // 从 FieldDataWrapper 获取字段值 - 使用 getFieldData() 获取原始数据列表
                List<?> idData = idField.getFieldData();
                List<?> contentData = contentField.getFieldData();

                if (i < idData.size()) {
                    result.setId(String.valueOf(idData.get(i)));
                }
                if (i < contentData.size()) {
                    result.setContent(String.valueOf(contentData.get(i)));
                }

                // 尝试获取 content_type 字段（某些集合可能没有）
                try {
                    io.milvus.response.FieldDataWrapper contentTypeField = wrapper.getFieldWrapper("content_type");
                    List<?> contentTypeData = contentTypeField.getFieldData();
                    if (i < contentTypeData.size()) {
                        result.setContentType(String.valueOf(contentTypeData.get(i)));
                    }
                } catch (Exception e) {
                    // 如果字段不存在，设置为空字符串
                    result.setContentType("");
                }

                // 获取分数
                result.setScore(idScores.get(i).getScore());
                searchResults.add(result);
            }

            return searchResults;
        } catch (Exception e) {
            log.error("向量搜索失败: {}", e.getMessage(), e);
            throw new RuntimeException("向量搜索失败", e);
        }
    }

    /**
     * 根据集合名称获取输出字段列表
     */
    private List<String> getOutputFieldsForCollection(String collectionName) {
        switch (collectionName) {
            case MilvusCollectionManager.COLLECTION_DIET_GUIDE:
                // 膳食指南集合：id, guide_type, target_goal, content_text
                return Arrays.asList("id", "guide_type", "target_goal", "content_text");
            case MilvusCollectionManager.COLLECTION_REMINDER:
                // 提醒模板集合：id, reminder_type, risk_level, template_text
                return Arrays.asList("id", "reminder_type", "risk_level", "template_text");
            case MilvusCollectionManager.COLLECTION_HEALTH_REPORT:
                // 健康报告集合：id, report_type, score_range, template_text
                return Arrays.asList("id", "report_type", "score_range", "template_text");
            case MilvusCollectionManager.COLLECTION_FAMILY_PREFERENCE:
                // 家庭偏好集合：id, family_id, member_type, preference_text
                return Arrays.asList("id", "family_id", "member_type", "preference_text");
            case MilvusCollectionManager.COLLECTION_FOOD:
            case MilvusCollectionManager.COLLECTION_RECIPE:
            default:
                // 食材和菜谱集合：id, content_text, content_type
                return Arrays.asList("id", "content_text", "content_type");
        }
    }

    /**
     * 批量插入向量数据
     */
    public void insertVectors(String collectionName, List<VectorData> vectorDataList) {
        try {
            List<Long> ids = new ArrayList<>();
            List<Long> entityIds = new ArrayList<>();
            List<String> contentTypes = new ArrayList<>();
            List<String> contentTexts = new ArrayList<>();
            List<List<Float>> embeddings = new ArrayList<>();

            for (VectorData data : vectorDataList) {
                ids.add(data.getId());
                entityIds.add(data.getEntityId());
                contentTypes.add(data.getContentType());
                contentTexts.add(data.getContentText());
                embeddings.add(data.getEmbedding());
            }

            // 根据集合名称构建字段列表
            List<io.milvus.param.dml.InsertParam.Field> fields = new ArrayList<>();
            fields.add(new io.milvus.param.dml.InsertParam.Field("id", ids));
            fields.add(new io.milvus.param.dml.InsertParam.Field("content_type", contentTypes));
            fields.add(new io.milvus.param.dml.InsertParam.Field("content_text", contentTexts));
            fields.add(new io.milvus.param.dml.InsertParam.Field("embedding", embeddings));

            // 根据集合名称添加特定字段
            if (MilvusCollectionManager.COLLECTION_FOOD.equals(collectionName)) {
                fields.add(new io.milvus.param.dml.InsertParam.Field("food_id", entityIds));
            } else if (MilvusCollectionManager.COLLECTION_RECIPE.equals(collectionName)) {
                fields.add(new io.milvus.param.dml.InsertParam.Field("recipe_id", entityIds));
            } else {
                fields.add(new io.milvus.param.dml.InsertParam.Field("entity_id", entityIds));
            }

            io.milvus.param.dml.InsertParam insertParam = io.milvus.param.dml.InsertParam.newBuilder()
                    .withCollectionName(collectionName)
                    .withFields(fields)
                    .build();

            milvusClient.insert(insertParam);
            log.info("成功插入 {} 条向量数据到 {}", vectorDataList.size(), collectionName);
        } catch (Exception e) {
            log.error("插入向量数据失败: {}", e.getMessage(), e);
            throw new RuntimeException("插入向量数据失败", e);
        }
    }

    /**
     * 搜索结果类
     */
    public static class SearchResult {
        private String id;
        private String content;
        private String contentType;
        private double score;

        public String getId() { return id; }
        public void setId(String id) { this.id = id; }
        public String getContent() { return content; }
        public void setContent(String content) { this.content = content; }
        public String getContentType() { return contentType; }
        public void setContentType(String contentType) { this.contentType = contentType; }
        public double getScore() { return score; }
        public void setScore(double score) { this.score = score; }
    }

    /**
     * 向量数据类
     */
    public static class VectorData {
        private Long id;
        private Long entityId;
        private String contentType;
        private String contentText;
        private List<Float> embedding;

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }
        public Long getEntityId() { return entityId; }
        public void setEntityId(Long entityId) { this.entityId = entityId; }
        public String getContentType() { return contentType; }
        public void setContentType(String contentType) { this.contentType = contentType; }
        public String getContentText() { return contentText; }
        public void setContentText(String contentText) { this.contentText = contentText; }
        public List<Float> getEmbedding() { return embedding; }
        public void setEmbedding(List<Float> embedding) { this.embedding = embedding; }
    }
}
