package com.example.graphql.resolver;

import java.math.BigDecimal;

public class ProductInput {
    private String title;
    private Integer quantity;
    private String description;
    private BigDecimal price;
    private Long userId;
    
    // Constructors
    public ProductInput() {}
    
    public ProductInput(String title, Integer quantity, String description, BigDecimal price, Long userId) {
        this.title = title;
        this.quantity = quantity;
        this.description = description;
        this.price = price;
        this.userId = userId;
    }
    
    // Getters and Setters
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public Integer getQuantity() {
        return quantity;
    }
    
    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public BigDecimal getPrice() {
        return price;
    }
    
    public void setPrice(BigDecimal price) {
        this.price = price;
    }
    
    public Long getUserId() {
        return userId;
    }
    
    public void setUserId(Long userId) {
        this.userId = userId;
    }
}
