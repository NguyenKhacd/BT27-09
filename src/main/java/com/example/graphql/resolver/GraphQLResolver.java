package com.example.graphql.resolver;

import com.example.graphql.entity.Category;
import com.example.graphql.entity.Product;
import com.example.graphql.entity.User;
import com.example.graphql.service.CategoryService;
import com.example.graphql.service.ProductService;
import com.example.graphql.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.graphql.data.method.annotation.Argument;
import org.springframework.graphql.data.method.annotation.MutationMapping;
import org.springframework.graphql.data.method.annotation.QueryMapping;
import org.springframework.graphql.data.method.annotation.SchemaMapping;
import org.springframework.stereotype.Controller;

import java.util.List;
import java.util.Optional;

@Controller
public class GraphQLResolver {
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private CategoryService categoryService;
    
    @Autowired
    private ProductService productService;
    
    // User Queries
    @QueryMapping
    public List<User> getAllUsers() {
        return userService.getAllUsers();
    }
    
    @QueryMapping
    public Optional<User> getUserById(@Argument Long id) {
        return userService.getUserById(id);
    }
    
    @QueryMapping
    public Optional<User> getUserByEmail(@Argument String email) {
        return userService.getUserByEmail(email);
    }
    
    // Category Queries
    @QueryMapping
    public List<Category> getAllCategories() {
        return categoryService.getAllCategories();
    }
    
    @QueryMapping
    public Optional<Category> getCategoryById(@Argument Long id) {
        return categoryService.getCategoryById(id);
    }
    
    @QueryMapping
    public Optional<Category> getCategoryByName(@Argument String name) {
        return categoryService.getCategoryByName(name);
    }
    
    // Product Queries
    @QueryMapping
    public List<Product> getAllProducts() {
        return productService.getAllProducts();
    }
    
    @QueryMapping
    public Optional<Product> getProductById(@Argument Long id) {
        return productService.getProductById(id);
    }
    
    @QueryMapping
    public List<Product> getAllProductsOrderByPriceAsc() {
        return productService.getAllProductsOrderByPriceAsc();
    }
    
    @QueryMapping
    public List<Product> getProductsByCategoryId(@Argument Long categoryId) {
        return productService.getProductsByCategoryId(categoryId);
    }
    
    @QueryMapping
    public List<Product> getProductsByUserId(@Argument Long userId) {
        return productService.getProductsByUserId(userId);
    }
    
    @QueryMapping
    public List<Product> getAvailableProductsOrderByPriceAsc() {
        return productService.getAvailableProductsOrderByPriceAsc();
    }
    
    @QueryMapping
    public List<Product> searchProductsByTitle(@Argument String title) {
        return productService.searchProductsByTitle(title);
    }
    
    // User Mutations
    @MutationMapping
    public User createUser(@Argument UserInput input) {
        User user = new User();
        user.setFullname(input.getFullname());
        user.setEmail(input.getEmail());
        user.setPassword(input.getPassword());
        user.setPhone(input.getPhone());
        return userService.createUser(user);
    }
    
    @MutationMapping
    public User updateUser(@Argument UserUpdateInput input) {
        User user = new User();
        user.setId(input.getId());
        user.setFullname(input.getFullname());
        user.setEmail(input.getEmail());
        user.setPassword(input.getPassword());
        user.setPhone(input.getPhone());
        return userService.updateUser(user);
    }
    
    @MutationMapping
    public Boolean deleteUser(@Argument Long id) {
        return userService.deleteUser(id);
    }
    
    @MutationMapping
    public User addUserToCategory(@Argument Long userId, @Argument Long categoryId) {
        Optional<User> userOpt = userService.getUserById(userId);
        Optional<Category> categoryOpt = categoryService.getCategoryById(categoryId);
        
        if (userOpt.isPresent() && categoryOpt.isPresent()) {
            User user = userOpt.get();
            Category category = categoryOpt.get();
            user.addCategory(category);
            return userService.updateUser(user);
        }
        throw new RuntimeException("User or Category not found");
    }
    
    @MutationMapping
    public User removeUserFromCategory(@Argument Long userId, @Argument Long categoryId) {
        Optional<User> userOpt = userService.getUserById(userId);
        Optional<Category> categoryOpt = categoryService.getCategoryById(categoryId);
        
        if (userOpt.isPresent() && categoryOpt.isPresent()) {
            User user = userOpt.get();
            Category category = categoryOpt.get();
            user.removeCategory(category);
            return userService.updateUser(user);
        }
        throw new RuntimeException("User or Category not found");
    }
    
    // Category Mutations
    @MutationMapping
    public Category createCategory(@Argument CategoryInput input) {
        Category category = new Category();
        category.setName(input.getName());
        category.setImages(input.getImages());
        return categoryService.createCategory(category);
    }
    
    @MutationMapping
    public Category updateCategory(@Argument CategoryUpdateInput input) {
        Category category = new Category();
        category.setId(input.getId());
        category.setName(input.getName());
        category.setImages(input.getImages());
        return categoryService.updateCategory(category);
    }
    
    @MutationMapping
    public Boolean deleteCategory(@Argument Long id) {
        return categoryService.deleteCategory(id);
    }
    
    // Product Mutations
    @MutationMapping
    public Product createProduct(@Argument ProductInput input) {
        Product product = new Product();
        product.setTitle(input.getTitle());
        product.setQuantity(input.getQuantity());
        product.setDescription(input.getDescription());
        product.setPrice(input.getPrice());
        product.setUserId(input.getUserId());
        return productService.createProduct(product);
    }
    
    @MutationMapping
    public Product updateProduct(@Argument ProductUpdateInput input) {
        Product product = new Product();
        product.setId(input.getId());
        product.setTitle(input.getTitle());
        product.setQuantity(input.getQuantity());
        product.setDescription(input.getDescription());
        product.setPrice(input.getPrice());
        product.setUserId(input.getUserId());
        return productService.updateProduct(product);
    }
    
    @MutationMapping
    public Boolean deleteProduct(@Argument Long id) {
        return productService.deleteProduct(id);
    }
    
    // Schema Mappings for nested fields
    @SchemaMapping(typeName = "User", field = "products")
    public List<Product> getUserProducts(User user) {
        return productService.getProductsByUserId(user.getId());
    }
    
    @SchemaMapping(typeName = "User", field = "categories")
    public List<Category> getUserCategories(User user) {
        Optional<User> userWithCategories = userService.getUserWithCategories(user.getId());
        return userWithCategories.map(u -> List.copyOf(u.getCategories())).orElse(List.of());
    }
    
    @SchemaMapping(typeName = "Category", field = "users")
    public List<User> getCategoryUsers(Category category) {
        Optional<Category> categoryWithUsers = categoryService.getCategoryWithUsers(category.getId());
        return categoryWithUsers.map(c -> List.copyOf(c.getUsers())).orElse(List.of());
    }
    
    @SchemaMapping(typeName = "Product", field = "user")
    public User getProductUser(Product product) {
        Optional<Product> productWithUser = productService.getProductWithUser(product.getId());
        return productWithUser.map(Product::getUser).orElse(null);
    }
}
