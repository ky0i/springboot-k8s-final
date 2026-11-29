package com.example.demo;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@RestController
public class HelloController {

    @Autowired(required = false)
    private JdbcTemplate jdbcTemplate;

    @GetMapping("/")
    public String hello() {
        return "Hello World from Spring Boot & Kubernetes!";
    }

    @GetMapping("/db-check")
    public Map<String, Object> dbCheck() {
        Map<String, Object> response = new HashMap<>();
        try {
            if (jdbcTemplate != null) {
                Integer result = jdbcTemplate.queryForObject("SELECT 1", Integer.class);
                response.put("status", "SUCCESS");
                response.put("message", "Connected to MySQL successfully!");
                response.put("queryResult", result);
            } else {
                response.put("status", "WARNING");
                response.put("message", "JdbcTemplate not initialized.");
            }
        } catch (Exception e) {
            response.put("status", "FAILED");
            response.put("error", e.getMessage());
        }
        return response;
    }
}