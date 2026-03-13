package com.example.service;

import com.example.entity.Member;
import com.example.repository.MemberRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class MemberService {
    
    @Autowired
    private MemberRepository memberRepository;
    
    public List<Member> getAllMembers() {
        return memberRepository.findAll();
    }
    
    public Optional<Member> getMemberById(Integer id) {
        return memberRepository.findById(id);
    }
    
    public Member getMemberByUsername(String username) {
        return memberRepository.findByUsername(username);
    }
    
    public Member saveMember(Member member) {
        return memberRepository.save(member);
    }
    
    public Member updateMember(Integer id, Member memberDetails) {
        Optional<Member> optional = memberRepository.findById(id);
        if (optional.isPresent()) {
            Member member = optional.get();
            if (memberDetails.getEmail() != null) {
                member.setEmail(memberDetails.getEmail());
            }
            if (memberDetails.getPassword() != null) {
                member.setPassword(memberDetails.getPassword());
            }
            if (memberDetails.getFirstname() != null) {
                member.setFirstname(memberDetails.getFirstname());
            }
            if (memberDetails.getLastname() != null) {
                member.setLastname(memberDetails.getLastname());
            }
            if (memberDetails.getPhone() != null) {
                member.setPhone(memberDetails.getPhone());
            }
            if (memberDetails.getDescription() != null) {
                member.setDescription(memberDetails.getDescription());
            }
            return memberRepository.save(member);
        }
        return null;
    }
    
    public void deleteMember(Integer id) {
        memberRepository.deleteById(id);
    }
}
