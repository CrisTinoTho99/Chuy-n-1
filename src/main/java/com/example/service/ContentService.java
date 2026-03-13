package com.example.service;

import com.example.entity.Content;
import com.example.repository.ContentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class ContentService {
    
    @Autowired
    private ContentRepository contentRepository;
    
    public List<Content> getAllContents() {
        return contentRepository.findAll();
    }
    
    public Optional<Content> getContentById(Integer id) {
        return contentRepository.findById(id);
    }
    
    public List<Content> getContentByAuthorId(Integer authorId) {
        return contentRepository.findByAuthorId(authorId);
    }
    
    public List<Content> searchContentByTitle(String title) {
        return contentRepository.findByTitleContaining(title);
    }
    
    public Content saveContent(Content content) {
        return contentRepository.save(content);
    }
    
    public Content updateContent(Integer id, Content contentDetails) {
        Optional<Content> optional = contentRepository.findById(id);
        if (optional.isPresent()) {
            Content content = optional.get();
            if (contentDetails.getTitle() != null) {
                content.setTitle(contentDetails.getTitle());
            }
            if (contentDetails.getBrief() != null) {
                content.setBrief(contentDetails.getBrief());
            }
            if (contentDetails.getContent() != null) {
                content.setContent(contentDetails.getContent());
            }
            if (contentDetails.getAuthorId() != null) {
                content.setAuthorId(contentDetails.getAuthorId());
            }
            if (contentDetails.getSort() != null) {
                content.setSort(contentDetails.getSort());
            }
            return contentRepository.save(content);
        }
        return null;
    }
    
    public void deleteContent(Integer id) {
        contentRepository.deleteById(id);
    }
}
