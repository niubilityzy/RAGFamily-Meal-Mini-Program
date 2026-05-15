package com.config;

import com.algorithm.NutritionCalculator;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class AlgorithmConfig {

    @Bean
    public NutritionCalculator nutritionCalculator() {
        return new NutritionCalculator();
    }
}
