package com.controller;

import com.common.Result;
import com.domain.Feedbacks;
import com.domain.Users;
import com.dto.LoginRequest;
import com.dto.LoginResponse;
import com.dto.RegisterRequest;
import com.mapper.FeedbacksMapper;
import com.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.util.Date;

@RestController
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    @Autowired
    private FeedbacksMapper feedbacksMapper;

    @PostMapping("/login")
    public Result<LoginResponse> login(@Validated @RequestBody LoginRequest request) {
        LoginResponse response = userService.login(request);
        return Result.success(response);
    }

    @PostMapping("/register")
    public Result<Void> register(@Validated @RequestBody RegisterRequest request) {
        userService.register(request);
        return Result.success();
    }

    @GetMapping("/info")
    public Result<Users> getUserInfo(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        Users user = userService.getUserInfo(userId);
        return Result.success(user);
    }

    @PutMapping("/info")
    public Result<Void> updateUserInfo(HttpServletRequest request, @RequestBody Users user) {
        Long userId = (Long) request.getAttribute("userId");
        userService.updateUserInfo(userId, user);
        return Result.success();
    }

    @PostMapping("/feedback")
    public Result<Void> submitFeedback(HttpServletRequest request, @RequestBody FeedbackRequest feedbackRequest) {
        Long userId = (Long) request.getAttribute("userId");
        
        Feedbacks feedback = new Feedbacks();
        feedback.setUserId(userId);
        feedback.setContent(feedbackRequest.getContent());
        feedback.setFeedbackType(feedbackRequest.getFeedbackType());
        feedback.setContactInfo(feedbackRequest.getContactInfo());
        feedback.setStatus((byte) 0);
        feedback.setCreatedTime(new Date());
        feedback.setUpdatedTime(new Date());
        
        feedbacksMapper.insertSelective(feedback);
        return Result.success();
    }

    public static class FeedbackRequest {
        private Byte feedbackType;
        private String content;
        private String contactInfo;

        public Byte getFeedbackType() {
            return feedbackType;
        }

        public void setFeedbackType(Byte feedbackType) {
            this.feedbackType = feedbackType;
        }

        public String getContent() {
            return content;
        }

        public void setContent(String content) {
            this.content = content;
        }

        public String getContactInfo() {
            return contactInfo;
        }

        public void setContactInfo(String contactInfo) {
            this.contactInfo = contactInfo;
        }
    }
}
