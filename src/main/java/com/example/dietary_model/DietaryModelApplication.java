package com.example.dietary_model;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan(basePackages = "com")
@MapperScan(basePackages = "com.mapper")
public class DietaryModelApplication {

    public static void main(String[] args) {
        SpringApplication.run(DietaryModelApplication.class, args);
    }

}
