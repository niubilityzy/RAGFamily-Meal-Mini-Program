package com.rag;

import io.milvus.client.MilvusServiceClient;
import io.milvus.grpc.DataType;
import io.milvus.param.IndexType;
import io.milvus.param.MetricType;
import io.milvus.param.collection.*;
import io.milvus.param.index.CreateIndexParam;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

@Slf4j
@Component
public class MilvusCollectionManager {

    @Autowired
    private MilvusServiceClient milvusClient;

    // 向量维度 (智谱AI embedding-2 是 1024 维)
    public static final int VECTOR_DIM = 1024;

    // 集合名称
    public static final String COLLECTION_RECIPE = "recipe_vectors";
    public static final String COLLECTION_FOOD = "food_vectors";
    public static final String COLLECTION_DIET_GUIDE = "diet_guide_vectors";
    public static final String COLLECTION_REMINDER = "reminder_vectors";
    public static final String COLLECTION_HEALTH_REPORT = "health_report_vectors";
    public static final String COLLECTION_FAMILY_PREFERENCE = "family_preference_vectors";

    @PostConstruct
    public void init() {
        log.info("初始化 Milvus 集合...");
        createRecipeCollection();
        createFoodCollection();
        createDietGuideCollection();
        createReminderCollection();
        createHealthReportCollection();
        createFamilyPreferenceCollection();
        log.info("Milvus 集合初始化完成");
    }

    /**
     * 创建菜谱向量集合
     */
    public void createRecipeCollection() {
        if (hasCollection(COLLECTION_RECIPE)) {
            log.info("集合 {} 已存在", COLLECTION_RECIPE);
            return;
        }

        List<FieldType> fields = Arrays.asList(
                FieldType.newBuilder()
                        .withName("id")
                        .withDataType(DataType.Int64)
                        .withPrimaryKey(true)
                        .withAutoID(false)
                        .build(),
                FieldType.newBuilder()
                        .withName("recipe_id")
                        .withDataType(DataType.Int64)
                        .build(),
                FieldType.newBuilder()
                        .withName("content_type")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(50)
                        .build(),
                FieldType.newBuilder()
                        .withName("content_text")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(4000)
                        .build(),
                FieldType.newBuilder()
                        .withName("embedding")
                        .withDataType(DataType.FloatVector)
                        .withDimension(VECTOR_DIM)
                        .build()
        );

        CreateCollectionParam createParam = CreateCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_RECIPE)
                .withFieldTypes(fields)
                .build();

        milvusClient.createCollection(createParam);
        createIndex(COLLECTION_RECIPE, "embedding");
        milvusClient.loadCollection(LoadCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_RECIPE)
                .build());

        log.info("创建集合 {} 成功", COLLECTION_RECIPE);
    }

    /**
     * 创建食材向量集合
     */
    public void createFoodCollection() {
        if (hasCollection(COLLECTION_FOOD)) {
            log.info("集合 {} 已存在", COLLECTION_FOOD);
            return;
        }

        List<FieldType> fields = Arrays.asList(
                FieldType.newBuilder()
                        .withName("id")
                        .withDataType(DataType.Int64)
                        .withPrimaryKey(true)
                        .withAutoID(false)
                        .build(),
                FieldType.newBuilder()
                        .withName("food_id")
                        .withDataType(DataType.Int64)
                        .build(),
                FieldType.newBuilder()
                        .withName("content_type")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(50)
                        .build(),
                FieldType.newBuilder()
                        .withName("content_text")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(4000)
                        .build(),
                FieldType.newBuilder()
                        .withName("embedding")
                        .withDataType(DataType.FloatVector)
                        .withDimension(VECTOR_DIM)
                        .build()
        );

        CreateCollectionParam createParam = CreateCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_FOOD)
                .withFieldTypes(fields)
                .build();

        milvusClient.createCollection(createParam);
        createIndex(COLLECTION_FOOD, "embedding");
        milvusClient.loadCollection(LoadCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_FOOD)
                .build());

        log.info("创建集合 {} 成功", COLLECTION_FOOD);
    }

    /**
     * 创建膳食指南向量集合
     */
    public void createDietGuideCollection() {
        if (hasCollection(COLLECTION_DIET_GUIDE)) {
            log.info("集合 {} 已存在", COLLECTION_DIET_GUIDE);
            return;
        }

        List<FieldType> fields = Arrays.asList(
                FieldType.newBuilder()
                        .withName("id")
                        .withDataType(DataType.Int64)
                        .withPrimaryKey(true)
                        .withAutoID(false)
                        .build(),
                FieldType.newBuilder()
                        .withName("guide_type")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(100)
                        .build(),
                FieldType.newBuilder()
                        .withName("target_goal")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(50)
                        .build(),
                FieldType.newBuilder()
                        .withName("content_text")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(8000)
                        .build(),
                FieldType.newBuilder()
                        .withName("embedding")
                        .withDataType(DataType.FloatVector)
                        .withDimension(VECTOR_DIM)
                        .build()
        );

        CreateCollectionParam createParam = CreateCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_DIET_GUIDE)
                .withFieldTypes(fields)
                .build();

        milvusClient.createCollection(createParam);
        createIndex(COLLECTION_DIET_GUIDE, "embedding");
        milvusClient.loadCollection(LoadCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_DIET_GUIDE)
                .build());

        log.info("创建集合 {} 成功", COLLECTION_DIET_GUIDE);
    }

    /**
     * 创建提醒模板向量集合
     */
    public void createReminderCollection() {
        if (hasCollection(COLLECTION_REMINDER)) {
            log.info("集合 {} 已存在", COLLECTION_REMINDER);
            return;
        }

        List<FieldType> fields = Arrays.asList(
                FieldType.newBuilder()
                        .withName("id")
                        .withDataType(DataType.Int64)
                        .withPrimaryKey(true)
                        .withAutoID(false)
                        .build(),
                FieldType.newBuilder()
                        .withName("reminder_type")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(100)
                        .build(),
                FieldType.newBuilder()
                        .withName("risk_level")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(20)
                        .build(),
                FieldType.newBuilder()
                        .withName("template_text")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(4000)
                        .build(),
                FieldType.newBuilder()
                        .withName("embedding")
                        .withDataType(DataType.FloatVector)
                        .withDimension(VECTOR_DIM)
                        .build()
        );

        CreateCollectionParam createParam = CreateCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_REMINDER)
                .withFieldTypes(fields)
                .build();

        milvusClient.createCollection(createParam);
        createIndex(COLLECTION_REMINDER, "embedding");
        milvusClient.loadCollection(LoadCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_REMINDER)
                .build());

        log.info("创建集合 {} 成功", COLLECTION_REMINDER);
    }

    /**
     * 创建健康报告向量集合
     */
    public void createHealthReportCollection() {
        if (hasCollection(COLLECTION_HEALTH_REPORT)) {
            log.info("集合 {} 已存在", COLLECTION_HEALTH_REPORT);
            return;
        }

        List<FieldType> fields = Arrays.asList(
                FieldType.newBuilder()
                        .withName("id")
                        .withDataType(DataType.Int64)
                        .withPrimaryKey(true)
                        .withAutoID(false)
                        .build(),
                FieldType.newBuilder()
                        .withName("report_type")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(50)
                        .build(),
                FieldType.newBuilder()
                        .withName("score_range")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(20)
                        .build(),
                FieldType.newBuilder()
                        .withName("template_text")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(8000)
                        .build(),
                FieldType.newBuilder()
                        .withName("embedding")
                        .withDataType(DataType.FloatVector)
                        .withDimension(VECTOR_DIM)
                        .build()
        );

        CreateCollectionParam createParam = CreateCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_HEALTH_REPORT)
                .withFieldTypes(fields)
                .build();

        milvusClient.createCollection(createParam);
        createIndex(COLLECTION_HEALTH_REPORT, "embedding");
        milvusClient.loadCollection(LoadCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_HEALTH_REPORT)
                .build());

        log.info("创建集合 {} 成功", COLLECTION_HEALTH_REPORT);
    }

    /**
     * 创建家庭偏好向量集合
     */
    public void createFamilyPreferenceCollection() {
        if (hasCollection(COLLECTION_FAMILY_PREFERENCE)) {
            log.info("集合 {} 已存在", COLLECTION_FAMILY_PREFERENCE);
            return;
        }

        List<FieldType> fields = Arrays.asList(
                FieldType.newBuilder()
                        .withName("id")
                        .withDataType(DataType.Int64)
                        .withPrimaryKey(true)
                        .withAutoID(false)
                        .build(),
                FieldType.newBuilder()
                        .withName("family_id")
                        .withDataType(DataType.Int64)
                        .build(),
                FieldType.newBuilder()
                        .withName("member_type")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(50)
                        .build(),
                FieldType.newBuilder()
                        .withName("preference_text")
                        .withDataType(DataType.VarChar)
                        .withMaxLength(4000)
                        .build(),
                FieldType.newBuilder()
                        .withName("embedding")
                        .withDataType(DataType.FloatVector)
                        .withDimension(VECTOR_DIM)
                        .build()
        );

        CreateCollectionParam createParam = CreateCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_FAMILY_PREFERENCE)

                .build();

        milvusClient.createCollection(createParam);
        createIndex(COLLECTION_FAMILY_PREFERENCE, "embedding");
        milvusClient.loadCollection(LoadCollectionParam.newBuilder()
                .withCollectionName(COLLECTION_FAMILY_PREFERENCE)
                .build());

        log.info("创建集合 {} 成功", COLLECTION_FAMILY_PREFERENCE);
    }

    private boolean hasCollection(String collectionName) {
        var response = milvusClient.hasCollection(HasCollectionParam.newBuilder()
                .withCollectionName(collectionName)
                .build());
        return response.getData() != null && response.getData();
    }

    private void createIndex(String collectionName, String fieldName) {
        CreateIndexParam indexParam = CreateIndexParam.newBuilder()
                .withCollectionName(collectionName)
                .withFieldName(fieldName)
                .withIndexType(IndexType.IVF_FLAT)
                .withMetricType(MetricType.COSINE)
                .withExtraParam("{\"nlist\":128}")
                .build();

        milvusClient.createIndex(indexParam);
        log.info("为集合 {} 创建索引成功", collectionName);
    }
}
