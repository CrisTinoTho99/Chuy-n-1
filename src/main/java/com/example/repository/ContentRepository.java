package com.example.repository;

import com.example.entity.Content;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface ContentRepository extends JpaRepository<Content, Integer> {
    List<Content> findByAuthorId(Integer authorId);
    List<Content> findByTitleContaining(String title);
}
