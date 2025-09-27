package com.example.graphql.service;

import com.example.graphql.entity.Product;
import com.example.graphql.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class ProductService {
    
    @Autowired
    private ProductRepository productRepository;
    
    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }
    
    public List<Product> getAllProductsOrderByPriceAsc() {
        return productRepository.findAllByOrderByPriceAsc();
    }
    
    public Optional<Product> getProductById(Long id) {
        return productRepository.findById(id);
    }
    
    public List<Product> getProductsByCategoryId(Long categoryId) {
        return productRepository.findByCategoryId(categoryId);
    }
    
    public List<Product> getProductsByUserId(Long userId) {
        return productRepository.findByUserId(userId);
    }
    
    public List<Product> getAvailableProductsOrderByPriceAsc() {
        return productRepository.findAvailableProductsOrderByPriceAsc();
    }
    
    public List<Product> searchProductsByTitle(String title) {
        return productRepository.findByTitleContainingIgnoreCase(title);
    }
    
    public Product createProduct(Product product) {
        return productRepository.save(product);
    }
    
    public Product updateProduct(Product product) {
        if (!productRepository.existsById(product.getId())) {
            throw new RuntimeException("Product with id " + product.getId() + " not found");
        }
        return productRepository.save(product);
    }
    
    public boolean deleteProduct(Long id) {
        if (!productRepository.existsById(id)) {
            return false;
        }
        productRepository.deleteById(id);
        return true;
    }
    
    public List<Product> getProductsByPriceRange(BigDecimal minPrice, BigDecimal maxPrice) {
        return productRepository.findByPriceRangeOrderByPriceAsc(minPrice, maxPrice);
    }
    
    public List<Product> getProductsByMaxPrice(BigDecimal maxPrice) {
        return productRepository.findByPriceLessThanEqualOrderByPriceAsc(maxPrice);
    }
    
    public List<Product> getProductsByMinPrice(BigDecimal minPrice) {
        return productRepository.findByPriceGreaterThanEqualOrderByPriceAsc(minPrice);
    }
    
    public Optional<Product> getProductWithUser(Long id) {
        return productRepository.findByIdWithUser(id);
    }
}
