package com.example.controller;

import com.example.entity.Member;
import com.example.service.AuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
    
    @Autowired
    private AuthService authService;
    
    @PostMapping("/login")
    public Map<String, Object> login(@RequestBody Map<String, String> request, HttpSession session) {
        Map<String, Object> response = new HashMap<>();
        try {
            String username = request.get("username");
            String password = request.get("password");
            
            if (username == null || password == null || username.isEmpty() || password.isEmpty()) {
                response.put("success", false);
                response.put("message", "Username và password không được để trống");
                return response;
            }
            
            Member member = authService.login(username, password);
            if (member != null) {
                authService.saveSession(session, member);
                response.put("success", true);
                response.put("message", "Đăng nhập thành công");
                response.put("data", member);
            } else {
                response.put("success", false);
                response.put("message", "Username hoặc password không chính xác");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @PostMapping("/register")
    public Map<String, Object> register(@RequestBody Map<String, String> request, HttpSession session) {
        Map<String, Object> response = new HashMap<>();
        try {
            String username = request.get("username");
            String email = request.get("email");
            String password = request.get("password");
            String confirmPassword = request.get("confirmPassword");
            
            // Validation
            if (username == null || username.isEmpty()) {
                response.put("success", false);
                response.put("message", "Username không được để trống");
                return response;
            }
            
            if (email == null || email.isEmpty()) {
                response.put("success", false);
                response.put("message", "Email không được để trống");
                return response;
            }
            
            if (password == null || password.isEmpty()) {
                response.put("success", false);
                response.put("message", "Password không được để trống");
                return response;
            }
            
            if (!password.equals(confirmPassword)) {
                response.put("success", false);
                response.put("message", "Password không khớp");
                return response;
            }
            
            if (password.length() < 6) {
                response.put("success", false);
                response.put("message", "Password phải ít nhất 6 ký tự");
                return response;
            }
            
            Member newMember = authService.register(username, email, password);
            if (newMember != null) {
                authService.saveSession(session, newMember);
                response.put("success", true);
                response.put("message", "Đăng ký thành công");
                response.put("data", newMember);
            } else {
                response.put("success", false);
                response.put("message", "Username hoặc email đã tồn tại");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @GetMapping("/logout")
    public Map<String, Object> logout(HttpSession session) {
        Map<String, Object> response = new HashMap<>();
        try {
            authService.logout(session);
            response.put("success", true);
            response.put("message", "Đăng xuất thành công");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @GetMapping("/current")
    public Map<String, Object> getCurrentUser(HttpSession session) {
        Map<String, Object> response = new HashMap<>();
        try {
            Integer userId = (Integer) session.getAttribute("userId");
            if (userId != null) {
                response.put("success", true);
                response.put("data", new HashMap<String, Object>() {{
                    put("userId", userId);
                    put("username", session.getAttribute("username"));
                    put("email", session.getAttribute("email"));
                    put("firstname", session.getAttribute("firstname"));
                    put("lastname", session.getAttribute("lastname"));
                }});
            } else {
                response.put("success", false);
                response.put("message", "Chưa đăng nhập");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
}
