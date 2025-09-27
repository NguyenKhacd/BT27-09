package com.example.graphql.repository;

import com.example.graphql.entity.Category;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CategoryRepository extends JpaRepository<Category, Long> {
    
    Optional<Category> findByName(String name);
    
    boolean existsByName(String name);
    
    @Query("SELECT c FROM Category c JOIN FETCH c.users WHERE c.id = :id")
    Optional<Category> findByIdWithUsers(@Param("id") Long id);
    
    List<Category> findByNameContainingIgnoreCase(String name);
    
    @Query("SELECT c FROM Category c WHERE c.id = :categoryId")
    Optional<Category> findCategoryById(@Param("categoryId") Long categoryId);
}
