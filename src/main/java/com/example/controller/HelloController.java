package com.example.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpServletResponse;
import java.util.HashMap;
import java.util.Map;
import java.util.ArrayList;
import java.util.List;

@Controller
public class HelloController {

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @GetMapping("/login")
    public String login(HttpSession session, HttpServletResponse response) {
        // Disable cache for login page
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");
        
        // If already logged in, redirect to dashboard
        if (session.getAttribute("userId") != null) {
            return "redirect:/dashboard";
        }
        return "loginlogout";
    }

    @PostMapping("/login-form")
    public String loginForm(@RequestParam String username, @RequestParam String password, 
                            HttpSession session, HttpServletResponse response) {
        // Disable cache
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");
        
        // Check if already logged in
        if (session.getAttribute("userId") != null) {
            return "redirect:/dashboard";
        }
        
        // This will be handled via fetch in JavaScript, but keeping for backup
        return "redirect:/login";
    }
}

@RestController
@RequestMapping("/api")
class ApiController {

    @GetMapping("/hello")
    public String hello() {
        return "Xin chào Spring Boot!";
    }

    @GetMapping("/info")
    public String info() {
        return "Đây là một ứng dụng Spring Boot cơ bản";
    }

    @GetMapping("/demo")
    public Map<String, Object> apiDemo() {
        Map<String, Object> response = new HashMap<>();
        response.put("title", "CMS Demo API Endpoints");
        response.put("description", "Danh sách các API endpoints để thao tác với XAMPP Database");
        
        List<Map<String, String>> endpoints = new ArrayList<>();
        
        // Member endpoints
        Map<String, String> endpoint1 = new HashMap<>();
        endpoint1.put("method", "GET");
        endpoint1.put("url", "/api/members");
        endpoint1.put("description", "Lấy danh sách tất cả thành viên");
        endpoints.add(endpoint1);
        
        Map<String, String> endpoint2 = new HashMap<>();
        endpoint2.put("method", "GET");
        endpoint2.put("url", "/api/members/{id}");
        endpoint2.put("description", "Lấy thông tin thành viên theo ID");
        endpoints.add(endpoint2);
        
        Map<String, String> endpoint3 = new HashMap<>();
        endpoint3.put("method", "GET");
        endpoint3.put("url", "/api/members/username/{username}");
        endpoint3.put("description", "Lấy thành viên theo username");
        endpoints.add(endpoint3);
        
        Map<String, String> endpoint4 = new HashMap<>();
        endpoint4.put("method", "POST");
        endpoint4.put("url", "/api/members");
        endpoint4.put("description", "Tạo thành viên mới");
        endpoints.add(endpoint4);
        
        Map<String, String> endpoint5 = new HashMap<>();
        endpoint5.put("method", "PUT");
        endpoint5.put("url", "/api/members/{id}");
        endpoint5.put("description", "Cập nhật thông tin thành viên");
        endpoints.add(endpoint5);
        
        Map<String, String> endpoint6 = new HashMap<>();
        endpoint6.put("method", "DELETE");
        endpoint6.put("url", "/api/members/{id}");
        endpoint6.put("description", "Xóa thành viên");
        endpoints.add(endpoint6);
        
        // Content endpoints
        Map<String, String> endpoint7 = new HashMap<>();
        endpoint7.put("method", "GET");
        endpoint7.put("url", "/api/contents");
        endpoint7.put("description", "Lấy danh sách tất cả nội dung");
        endpoints.add(endpoint7);
        
        Map<String, String> endpoint8 = new HashMap<>();
        endpoint8.put("method", "GET");
        endpoint8.put("url", "/api/contents/{id}");
        endpoint8.put("description", "Lấy nội dung theo ID");
        endpoints.add(endpoint8);
        
        Map<String, String> endpoint9 = new HashMap<>();
        endpoint9.put("method", "GET");
        endpoint9.put("url", "/api/contents/author/{authorId}");
        endpoint9.put("description", "Lấy nội dung theo tác giả");
        endpoints.add(endpoint9);
        
        Map<String, String> endpoint10 = new HashMap<>();
        endpoint10.put("method", "GET");
        endpoint10.put("url", "/api/contents/search?title=keyword");
        endpoint10.put("description", "Tìm kiếm nội dung theo tiêu đề");
        endpoints.add(endpoint10);
        
        Map<String, String> endpoint11 = new HashMap<>();
        endpoint11.put("method", "POST");
        endpoint11.put("url", "/api/contents");
        endpoint11.put("description", "Tạo nội dung mới");
        endpoints.add(endpoint11);
        
        Map<String, String> endpoint12 = new HashMap<>();
        endpoint12.put("method", "PUT");
        endpoint12.put("url", "/api/contents/{id}");
        endpoint12.put("description", "Cập nhật nội dung");
        endpoints.add(endpoint12);
        
        Map<String, String> endpoint13 = new HashMap<>();
        endpoint13.put("method", "DELETE");
        endpoint13.put("url", "/api/contents/{id}");
        endpoint13.put("description", "Xóa nội dung");
        endpoints.add(endpoint13);
        
        response.put("endpoints", endpoints);
        return response;
    }

}
