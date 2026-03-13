package com.example.controller;

import com.example.entity.Member;
import com.example.entity.Content;
import com.example.service.MemberService;
import com.example.service.ContentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Optional;
import java.util.Map;
import java.util.HashMap;

@RestController
@RequestMapping("/api/members")
public class MemberController {
    
    @Autowired
    private MemberService memberService;
    
    @GetMapping
    public Map<String, Object> getAllMembers() {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Member> members = memberService.getAllMembers();
            response.put("success", true);
            response.put("message", "Lấy danh sách thành viên thành công");
            response.put("data", members);
            response.put("count", members.size());
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @GetMapping("/{id}")
    public Map<String, Object> getMemberById(@PathVariable Integer id) {
        Map<String, Object> response = new HashMap<>();
        try {
            Optional<Member> member = memberService.getMemberById(id);
            if (member.isPresent()) {
                response.put("success", true);
                response.put("message", "Lấy thông tin thành viên thành công");
                response.put("data", member.get());
            } else {
                response.put("success", false);
                response.put("message", "Không tìm thấy thành viên");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @GetMapping("/username/{username}")
    public Map<String, Object> getMemberByUsername(@PathVariable String username) {
        Map<String, Object> response = new HashMap<>();
        try {
            Member member = memberService.getMemberByUsername(username);
            if (member != null) {
                response.put("success", true);
                response.put("message", "Lấy thông tin thành viên thành công");
                response.put("data", member);
            } else {
                response.put("success", false);
                response.put("message", "Không tìm thấy thành viên");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @PostMapping
    public Map<String, Object> createMember(@RequestBody Member member) {
        Map<String, Object> response = new HashMap<>();
        try {
            Member savedMember = memberService.saveMember(member);
            response.put("success", true);
            response.put("message", "Tạo thành viên thành công");
            response.put("data", savedMember);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @PutMapping("/{id}")
    public Map<String, Object> updateMember(@PathVariable Integer id, @RequestBody Member memberDetails) {
        Map<String, Object> response = new HashMap<>();
        try {
            Member updatedMember = memberService.updateMember(id, memberDetails);
            if (updatedMember != null) {
                response.put("success", true);
                response.put("message", "Cập nhật thành viên thành công");
                response.put("data", updatedMember);
            } else {
                response.put("success", false);
                response.put("message", "Không tìm thấy thành viên");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @DeleteMapping("/{id}")
    public Map<String, Object> deleteMember(@PathVariable Integer id) {
        Map<String, Object> response = new HashMap<>();
        try {
            memberService.deleteMember(id);
            response.put("success", true);
            response.put("message", "Xóa thành viên thành công");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
}
