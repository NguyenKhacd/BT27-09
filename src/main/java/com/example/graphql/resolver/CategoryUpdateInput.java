package com.example.graphql.resolver;

public class CategoryUpdateInput {
    private Long id;
    private String name;
    private String images;
    
    // Constructors
    public CategoryUpdateInput() {}
    
    public CategoryUpdateInput(Long id, String name, String images) {
        this.id = id;
        this.name = name;
        this.images = images;
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getImages() {
        return images;
    }
    
    public void setImages(String images) {
        this.images = images;
    }
}
