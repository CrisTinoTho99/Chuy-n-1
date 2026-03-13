package com.example.service;

import com.example.entity.Member;
import com.example.repository.MemberRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import jakarta.servlet.http.HttpSession;

@Service
public class AuthService {
    
    @Autowired
    private MemberRepository memberRepository;
    
    public Member login(String username, String password) {
        Member member = memberRepository.findByUsername(username);
        if (member != null && member.getPassword().equals(password)) {
            return member;
        }
        return null;
    }
    
    public Member register(String username, String email, String password) {
        // Check if username already exists
        Member existingMember = memberRepository.findByUsername(username);
        if (existingMember != null) {
            return null; // Username already exists
        }
        
        // Check if email already exists
        Member existingEmail = memberRepository.findByEmail(email);
        if (existingEmail != null) {
            return null; // Email already exists
        }
        
        // Create new member
        Member newMember = new Member();
        newMember.setUsername(username);
        newMember.setEmail(email);
        newMember.setPassword(password);
        newMember.setFirstname("New");
        newMember.setLastname("User");
        
        return memberRepository.save(newMember);
    }
    
    public void saveSession(HttpSession session, Member member) {
        session.setAttribute("userId", member.getId());
        session.setAttribute("username", member.getUsername());
        session.setAttribute("email", member.getEmail());
        session.setAttribute("firstname", member.getFirstname());
        session.setAttribute("lastname", member.getLastname());
    }
    
    public Member getCurrentMember(HttpSession session) {
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId != null) {
            return memberRepository.findById(userId).orElse(null);
        }
        return null;
    }
    
    public void logout(HttpSession session) {
        session.invalidate();
    }
}
