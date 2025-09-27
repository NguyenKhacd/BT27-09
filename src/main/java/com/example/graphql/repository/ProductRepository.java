package com.example.graphql.repository;

import com.example.graphql.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    
    List<Product> findAllByOrderByPriceAsc();
    
    List<Product> findByUserId(Long userId);
    
    @Query("SELECT p FROM Product p JOIN p.user u JOIN u.categories c WHERE c.id = :categoryId")
    List<Product> findByCategoryId(@Param("categoryId") Long categoryId);
    
    @Query("SELECT p FROM Product p WHERE p.price BETWEEN :minPrice AND :maxPrice ORDER BY p.price ASC")
    List<Product> findByPriceRangeOrderByPriceAsc(@Param("minPrice") BigDecimal minPrice, 
                                                  @Param("maxPrice") BigDecimal maxPrice);
    
    List<Product> findByTitleContainingIgnoreCase(String title);
    
    @Query("SELECT p FROM Product p JOIN FETCH p.user WHERE p.id = :id")
    Optional<Product> findByIdWithUser(@Param("id") Long id);
    
    @Query("SELECT p FROM Product p WHERE p.quantity > 0 ORDER BY p.price ASC")
    List<Product> findAvailableProductsOrderByPriceAsc();
    
    List<Product> findByPriceLessThanEqualOrderByPriceAsc(BigDecimal maxPrice);
    
    List<Product> findByPriceGreaterThanEqualOrderByPriceAsc(BigDecimal minPrice);
}
