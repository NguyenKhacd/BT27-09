package com.example.graphql.repository;

import com.example.graphql.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    
    Optional<User> findByEmail(String email);
    
    boolean existsByEmail(String email);
    
    @Query("SELECT u FROM User u JOIN FETCH u.categories WHERE u.id = :id")
    Optional<User> findByIdWithCategories(@Param("id") Long id);
    
    @Query("SELECT u FROM User u JOIN FETCH u.products WHERE u.id = :id")
    Optional<User> findByIdWithProducts(@Param("id") Long id);
    
    List<User> findByFullnameContainingIgnoreCase(String fullname);
}
