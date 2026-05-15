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

@Slf4j
@Service
public class RAGService {

    @Value("${zhipu.api-key:}")
    private String apiKey;

    @Value("${zhipu.model:glm-4}")
    private String model;

    private static final String ZHIPU_CHAT_URL = "https://open.bigmodel.cn/api/paas/v4/chat/completions";

    /**
     * 生成RAG回复
     * @param systemPrompt 系统提示词
     * @param userQuery 用户查询
     * @param retrievedContexts 检索到的上下文
     * @return 生成的回复
     */
    public String generateRAGResponse(String systemPrompt, String userQuery, List<String> retrievedContexts) {
        try {
            StringBuilder contextBuilder = new StringBuilder();
            contextBuilder.append("基于以下参考资料回答用户问题:\n\n");
            for (int i = 0; i < retrievedContexts.size(); i++) {
                contextBuilder.append("[").append(i + 1).append("] ")
                        .append(retrievedContexts.get(i))
                        .append("\n\n");
            }
            contextBuilder.append("用户问题: ").append(userQuery);

            JSONObject requestBody = new JSONObject();
            requestBody.set("model", model);
            requestBody.set("temperature", 0.7);
            requestBody.set("max_tokens", 2000);

            JSONArray messages = new JSONArray();
            JSONObject systemMessage = new JSONObject();
            systemMessage.set("role", "system");
            systemMessage.set("content", systemPrompt);
            messages.add(systemMessage);

            JSONObject userMessage = new JSONObject();
            userMessage.set("role", "user");
            userMessage.set("content", contextBuilder.toString());
            messages.add(userMessage);

            requestBody.set("messages", messages);

            HttpResponse response = HttpRequest.post(ZHIPU_CHAT_URL)
                    .header("Authorization", "Bearer " + apiKey)
                    .header("Content-Type", "application/json")
                    .body(requestBody.toString())
                    .execute();

            if (response.getStatus() == 200) {
                JSONObject jsonResponse = JSONUtil.parseObj(response.body());
                JSONArray choices = jsonResponse.getJSONArray("choices");
                if (choices != null && !choices.isEmpty()) {
                    return choices.getJSONObject(0).getJSONObject("message").getStr("content");
                }
            }
            throw new RuntimeException("GLM-4调用失败: " + response.body());
        } catch (Exception e) {
            log.error("生成RAG回复失败: {}", e.getMessage(), e);
            throw new RuntimeException("生成RAG回复失败", e);
        }
    }

    /**
     * 生成结构化回复（JSON格式）
     */
    public String generateStructuredResponse(String systemPrompt, String userQuery, List<String> retrievedContexts) {
        try {
            StringBuilder contextBuilder = new StringBuilder();
            contextBuilder.append("基于以下参考资料回答用户问题，请返回JSON格式:\n\n");
            for (int i = 0; i < retrievedContexts.size(); i++) {
                contextBuilder.append("[").append(i + 1).append("] ")
                        .append(retrievedContexts.get(i))
                        .append("\n\n");
            }
            contextBuilder.append("用户问题: ").append(userQuery);

            JSONObject requestBody = new JSONObject();
            requestBody.set("model", model);
            requestBody.set("temperature", 0.3);
            requestBody.set("max_tokens", 2000);

            JSONArray messages = new JSONArray();
            JSONObject systemMessage = new JSONObject();
            systemMessage.set("role", "system");
            systemMessage.set("content", systemPrompt);
            messages.add(systemMessage);

            JSONObject userMessage = new JSONObject();
            userMessage.set("role", "user");
            userMessage.set("content", contextBuilder.toString());
            messages.add(userMessage);

            requestBody.set("messages", messages);

            HttpResponse response = HttpRequest.post(ZHIPU_CHAT_URL)
                    .header("Authorization", "Bearer " + apiKey)
                    .header("Content-Type", "application/json")
                    .body(requestBody.toString())
                    .execute();

            if (response.getStatus() == 200) {
                JSONObject jsonResponse = JSONUtil.parseObj(response.body());
                JSONArray choices = jsonResponse.getJSONArray("choices");
                if (choices != null && !choices.isEmpty()) {
                    return choices.getJSONObject(0).getJSONObject("message").getStr("content");
                }
            }
            throw new RuntimeException("GLM-4调用失败: " + response.body());
        } catch (Exception e) {
            log.error("生成结构化回复失败: {}", e.getMessage(), e);
            throw new RuntimeException("生成结构化回复失败", e);
        }
    }

    /**
     * 生成自然语言回复（无上下文）
     */
    public String generateSimpleResponse(String systemPrompt, String userQuery) {
        try {
            JSONObject requestBody = new JSONObject();
            requestBody.set("model", model);
            requestBody.set("temperature", 0.7);
            requestBody.set("max_tokens", 1500);

            JSONArray messages = new JSONArray();
            JSONObject systemMessage = new JSONObject();
            systemMessage.set("role", "system");
            systemMessage.set("content", systemPrompt);
            messages.add(systemMessage);

            JSONObject userMessage = new JSONObject();
            userMessage.set("role", "user");
            userMessage.set("content", userQuery);
            messages.add(userMessage);

            requestBody.set("messages", messages);

            HttpResponse response = HttpRequest.post(ZHIPU_CHAT_URL)
                    .header("Authorization", "Bearer " + apiKey)
                    .header("Content-Type", "application/json")
                    .body(requestBody.toString())
                    .execute();

            if (response.getStatus() == 200) {
                JSONObject jsonResponse = JSONUtil.parseObj(response.body());
                JSONArray choices = jsonResponse.getJSONArray("choices");
                if (choices != null && !choices.isEmpty()) {
                    return choices.getJSONObject(0).getJSONObject("message").getStr("content");
                }
            }
            throw new RuntimeException("GLM-4调用失败: " + response.body());
        } catch (Exception e) {
            log.error("生成回复失败: {}", e.getMessage(), e);
            throw new RuntimeException("生成回复失败", e);
        }
    }
}
