package com.rag;

import cn.hutool.http.HttpRequest;
import cn.hutool.http.HttpResponse;
import cn.hutool.json.JSONArray;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Slf4j
@Service
public class EmbeddingService {

    @Value("${zhipu.api-key:}")
    private String apiKey;

    @Value("${zhipu.embedding-model:embedding-2}")
    private String embeddingModel;

    private static final String ZHIPU_EMBEDDING_URL = "https://open.bigmodel.cn/api/paas/v4/embeddings";

    /**
     * 生成文本的向量嵌入
     */
    public List<Float> generateEmbedding(String text) {
        try {
            JSONObject requestBody = new JSONObject();
            requestBody.set("model", embeddingModel);
            requestBody.set("input", text);

            HttpResponse response = HttpRequest.post(ZHIPU_EMBEDDING_URL)
                    .header("Authorization", "Bearer " + apiKey)
                    .header("Content-Type", "application/json")
                    .body(requestBody.toString())
                    .execute();

            if (response.getStatus() == 200) {
                JSONObject jsonResponse = JSONUtil.parseObj(response.body());
                JSONArray data = jsonResponse.getJSONArray("data");
                if (data != null && !data.isEmpty()) {
                    JSONArray embeddingArray = data.getJSONObject(0).getJSONArray("embedding");
                    List<Double> embedding = embeddingArray.toList(Double.class);
                    return embedding.stream()
                            .map(Double::floatValue)
                            .collect(Collectors.toList());
                }
            }
            throw new RuntimeException("嵌入API调用失败: " + response.body());
        } catch (Exception e) {
            log.error("生成向量嵌入失败: {}", e.getMessage(), e);
            throw new RuntimeException("生成向量嵌入失败", e);
        }
    }

    /**
     * 批量生成向量嵌入
     */
    public List<List<Float>> generateEmbeddings(List<String> texts) {
        List<List<Float>> embeddings = new ArrayList<>();
        for (String text : texts) {
            embeddings.add(generateEmbedding(text));
        }
        return embeddings;
    }
}
