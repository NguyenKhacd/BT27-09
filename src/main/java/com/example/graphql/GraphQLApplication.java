package com.example.graphql;

import com.example.graphql.entity.Category;
import com.example.graphql.entity.Product;
import com.example.graphql.entity.User;
import com.example.graphql.service.CategoryService;
import com.example.graphql.service.ProductService;
import com.example.graphql.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

import java.math.BigDecimal;

@SpringBootApplication
public class GraphQLApplication extends SpringBootServletInitializer implements CommandLineRunner {

    @Autowired
    private UserService userService;

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private ProductService productService;

    public static void main(String[] args) {
        SpringApplication.run(GraphQLApplication.class, args);
    }

    /**
     * Required for WAR deployment to external Tomcat
     */
    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(GraphQLApplication.class);
    }

    @Override
    public void run(String... args) {
        initializeSampleData();
    }

    private void initializeSampleData() {
        try {
            // Create sample users
            User user1 = new User("John Doe", "john.doe@example.com", "password123", "+1234567890");
            User user2 = new User("Jane Smith", "jane.smith@example.com", "password456", "+0987654321");
            User user3 = new User("Bob Johnson", "bob.johnson@example.com", "password789", "+1122334455");

            user1 = userService.createUser(user1);
            user2 = userService.createUser(user2);
            user3 = userService.createUser(user3);

            // Create sample categories
            Category electronics = new Category("Electronics", "https://example.com/electronics.jpg");
            Category clothing = new Category("Clothing", "https://example.com/clothing.jpg");
            Category books = new Category("Books", "https://example.com/books.jpg");
            Category home = new Category("Home & Garden", "https://example.com/home.jpg");

            electronics = categoryService.createCategory(electronics);
            clothing = categoryService.createCategory(clothing);
            books = categoryService.createCategory(books);
            home = categoryService.createCategory(home);

            // Add users to categories (many-to-many relationship)
            user1.addCategory(electronics);
            user1.addCategory(books);
            user2.addCategory(clothing);
            user2.addCategory(home);
            user3.addCategory(electronics);
            user3.addCategory(home);

            userService.updateUser(user1);
            userService.updateUser(user2);
            userService.updateUser(user3);

            // Create sample products
            productService.createProduct(new Product("iPhone 15", 10, "Latest Apple smartphone", new BigDecimal("999.99"), user1.getId()));
            productService.createProduct(new Product("MacBook Pro", 5, "Professional laptop", new BigDecimal("1999.99"), user1.getId()));
            productService.createProduct(new Product("Nike Air Max", 20, "Comfortable running shoes", new BigDecimal("129.99"), user2.getId()));
            productService.createProduct(new Product("Cotton T-Shirt", 50, "Comfortable cotton t-shirt", new BigDecimal("19.99"), user2.getId()));
            productService.createProduct(new Product("Java Programming Book", 15, "Learn Java programming", new BigDecimal("49.99"), user3.getId()));
            productService.createProduct(new Product("Garden Hose", 8, "50ft garden hose", new BigDecimal("39.99"), user3.getId()));
            productService.createProduct(new Product("Wireless Headphones", 12, "Noise-cancelling headphones", new BigDecimal("199.99"), user1.getId()));
            productService.createProduct(new Product("Coffee Maker", 6, "Automatic coffee maker", new BigDecimal("89.99"), user2.getId()));

            System.out.println("✅ Sample data initialized successfully!");
            System.out.println("➡ GraphQL endpoint: http://localhost:8080/graphql-spring-boot-api/graphql");
            System.out.println("➡ GraphiQL UI:      http://localhost:8080/graphql-spring-boot-api/graphiql");
            System.out.println("➡ H2 Console:       http://localhost:8080/graphql-spring-boot-api/h2-console");

        } catch (Exception e) {
            System.err.println("❌ Error initializing sample data: " + e.getMessage());
        }
    }
}
