package com.service;

import cn.hutool.crypto.digest.BCrypt;
import com.algorithm.NutritionCalculator;
import com.common.BusinessException;
import com.domain.Users;
import com.dto.LoginRequest;
import com.dto.LoginResponse;
import com.dto.RegisterRequest;
import com.mapper.UsersMapper;
import com.util.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;

@Service
public class UserService {

    @Autowired
    private UsersMapper usersMapper;

    @Autowired
    private JwtUtil jwtUtil;

    @Transactional
    public LoginResponse login(LoginRequest request) {
        Users user = usersMapper.selectByUsername(request.getUsername());
        if (user == null) {
            throw new BusinessException("用户不存在");
        }
        if (user.getStatus() == 0) {
            throw new BusinessException("账户已被禁用");
        }
        if (!BCrypt.checkpw(request.getPassword(), user.getPassword())) {
            throw new BusinessException("密码错误");
        }
        String token = jwtUtil.generateToken(user.getId(), user.getUsername());
        LoginResponse.UserInfo userInfo = new LoginResponse.UserInfo(
                user.getId(),
                user.getUsername(),
                user.getNickname(),
                user.getAvatarUrl()
        );
        return new LoginResponse(token, userInfo);
    }

    @Transactional
    public void register(RegisterRequest request) {
        Users existUser = usersMapper.selectByUsername(request.getUsername());
        if (existUser != null) {
            throw new BusinessException("用户名已存在");
        }
        Users user = new Users();
        user.setUsername(request.getUsername());
        user.setPassword(BCrypt.hashpw(request.getPassword()));
        user.setNickname(request.getNickname() != null ? request.getNickname() : request.getUsername());
        user.setGender((byte) 0);
        user.setActivityLevel((byte) 1);
        user.setHealthGoal((byte) 3);
        user.setStatus((byte) 1);
        user.setCreatedTime(new Date());
        user.setUpdatedTime(new Date());
        usersMapper.insertSelective(user);
    }

    public Users getUserInfo(Long userId) {
        Users user = usersMapper.selectByPrimaryKey(userId);
        if (user == null) {
            throw new BusinessException("用户不存在");
        }
        user.setPassword(null);
        return user;
    }

    @Transactional
    public void updateUserInfo(Long userId, Users user) {
        user.setId(userId);
        user.setUpdatedTime(new Date());
        if (user.getHeight() != null && user.getWeight() != null && user.getAge() != null && user.getGender() != null && user.getActivityLevel() != null) {
            String genderStr = user.getGender() == 1 ? "male" : "female";
            NutritionCalculator.NutrientNeeds needs = NutritionCalculator.calculateNutrientNeeds(
                    genderStr,
                    user.getAge(),
                    user.getHeight(),
                    user.getWeight(),
                    user.getActivityLevel().intValue()
            );
            user.setBasalMetabolicRate(needs.getBmr());
            user.setTotalEnergyExpenditure(needs.getTdee());
        }
        usersMapper.updateByPrimaryKeySelective(user);
    }
}
