package com.example.graphql.service;

import com.example.graphql.entity.User;
import com.example.graphql.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class UserService {
    
    @Autowired
    private UserRepository userRepository;
    
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
    
    public Optional<User> getUserById(Long id) {
        return userRepository.findById(id);
    }
    
    public Optional<User> getUserByEmail(String email) {
        return userRepository.findByEmail(email);
    }
    
    public User createUser(User user) {
        if (userRepository.existsByEmail(user.getEmail())) {
            throw new RuntimeException("User with email " + user.getEmail() + " already exists");
        }
        return userRepository.save(user);
    }
    
    public User updateUser(User user) {
        if (!userRepository.existsById(user.getId())) {
            throw new RuntimeException("User with id " + user.getId() + " not found");
        }
        return userRepository.save(user);
    }
    
    public boolean deleteUser(Long id) {
        if (!userRepository.existsById(id)) {
            return false;
        }
        userRepository.deleteById(id);
        return true;
    }
    
    public List<User> searchUsersByFullname(String fullname) {
        return userRepository.findByFullnameContainingIgnoreCase(fullname);
    }
    
    public Optional<User> getUserWithCategories(Long id) {
        return userRepository.findByIdWithCategories(id);
    }
    
    public Optional<User> getUserWithProducts(Long id) {
        return userRepository.findByIdWithProducts(id);
    }
}
