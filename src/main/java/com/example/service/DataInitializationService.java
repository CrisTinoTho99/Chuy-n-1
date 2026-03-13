package com.example.service;

import com.example.entity.Member;
import com.example.entity.Content;
import com.example.repository.MemberRepository;
import com.example.repository.ContentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Service;

@Service
public class DataInitializationService implements CommandLineRunner {
    
    @Autowired
    private MemberRepository memberRepository;
    
    @Autowired
    private ContentRepository contentRepository;
    
    @Override
    public void run(String... args) throws Exception {
        // Check if data already exists
        if (memberRepository.count() == 0) {
            // Create default members
            Member admin = new Member("admin", "admin@gmail.com", "123456", "Admin", "System", "0123456789");
            Member user1 = new Member("user1", "user1@gmail.com", "123456", "Nguyen", "An", "0988888888");
            
            memberRepository.save(admin);
            memberRepository.save(user1);
            
            // Create default content
            Content content1 = new Content(
                "Java Servlet Tutorial",
                "Learn servlet basics",
                "Servlet is a Java programming language class used to extend the capabilities of servers.",
                1
            );
            
            Content content2 = new Content(
                "JSP Tutorial",
                "Introduction to JSP",
                "JavaServer Pages allows dynamic web pages.",
                1
            );
            
            contentRepository.save(content1);
            contentRepository.save(content2);
            
            System.out.println("✓ Sample data initialized successfully!");
        } else {
            System.out.println("✓ Database already contains data, skipping initialization");
        }
    }
}
