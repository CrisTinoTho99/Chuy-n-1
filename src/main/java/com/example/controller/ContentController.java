package com.example.controller;

import com.example.entity.Content;
import com.example.service.ContentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Optional;
import java.util.Map;
import java.util.HashMap;

@RestController
@RequestMapping("/api/contents")
public class ContentController {
    
    @Autowired
    private ContentService contentService;
    
    @GetMapping
    public Map<String, Object> getAllContents() {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Content> contents = contentService.getAllContents();
            response.put("success", true);
            response.put("message", "Lấy danh sách nội dung thành công");
            response.put("data", contents);
            response.put("count", contents.size());
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @GetMapping("/{id}")
    public Map<String, Object> getContentById(@PathVariable Integer id) {
        Map<String, Object> response = new HashMap<>();
        try {
            Optional<Content> content = contentService.getContentById(id);
            if (content.isPresent()) {
                response.put("success", true);
                response.put("message", "Lấy nội dung thành công");
                response.put("data", content.get());
            } else {
                response.put("success", false);
                response.put("message", "Không tìm thấy nội dung");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @GetMapping("/author/{authorId}")
    public Map<String, Object> getContentByAuthorId(@PathVariable Integer authorId) {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Content> contents = contentService.getContentByAuthorId(authorId);
            response.put("success", true);
            response.put("message", "Lấy nội dung theo tác giả thành công");
            response.put("data", contents);
            response.put("count", contents.size());
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @GetMapping("/search")
    public Map<String, Object> searchContent(@RequestParam String title) {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Content> contents = contentService.searchContentByTitle(title);
            response.put("success", true);
            response.put("message", "Tìm kiếm nội dung thành công");
            response.put("data", contents);
            response.put("count", contents.size());
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @PostMapping
    public Map<String, Object> createContent(@RequestBody Content content) {
        Map<String, Object> response = new HashMap<>();
        try {
            Content savedContent = contentService.saveContent(content);
            response.put("success", true);
            response.put("message", "Tạo nội dung thành công");
            response.put("data", savedContent);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @PutMapping("/{id}")
    public Map<String, Object> updateContent(@PathVariable Integer id, @RequestBody Content contentDetails) {
        Map<String, Object> response = new HashMap<>();
        try {
            Content updatedContent = contentService.updateContent(id, contentDetails);
            if (updatedContent != null) {
                response.put("success", true);
                response.put("message", "Cập nhật nội dung thành công");
                response.put("data", updatedContent);
            } else {
                response.put("success", false);
                response.put("message", "Không tìm thấy nội dung");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
    
    @DeleteMapping("/{id}")
    public Map<String, Object> deleteContent(@PathVariable Integer id) {
        Map<String, Object> response = new HashMap<>();
        try {
            contentService.deleteContent(id);
            response.put("success", true);
            response.put("message", "Xóa nội dung thành công");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }
        return response;
    }
}
