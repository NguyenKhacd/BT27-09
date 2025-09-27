package com.example.graphql.resolver;

import java.math.BigDecimal;

public class ProductUpdateInput {
    private Long id;
    private String title;
    private Integer quantity;
    private String description;
    private BigDecimal price;
    private Long userId;
    
    // Constructors
    public ProductUpdateInput() {}
    
    public ProductUpdateInput(Long id, String title, Integer quantity, String description, BigDecimal price, Long userId) {
        this.id = id;
        this.title = title;
        this.quantity = quantity;
        this.description = description;
        this.price = price;
        this.userId = userId;
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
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
