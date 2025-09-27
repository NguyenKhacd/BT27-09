# GraphQL Spring Boot API

A modern GraphQL API built with Spring Boot 3 for product management with user and category relationships.

## Features

- **GraphQL API** with Spring Boot 3
- **Product Management** with CRUD operations
- **User Management** with email validation and password security
- **Category Management** with many-to-many user relationships
- **Price Sorting** - Display products from low to high price
- **Category Filtering** - Get products by specific category
- **Modern Web Interface** with Bootstrap 5 and AJAX
- **H2 Database** for development (easily configurable for MySQL)

## Database Schema

### Tables

- **Users** (id, fullname, email, password, phone)
- **Categories** (id, name, images)
- **Products** (id, title, quantity, description, price, userId)
- **User-Category Relationship** (many-to-many)

## Requirements

- **JDK 22**
- **Maven 3.9.9**
- **Tomcat Server 3.10.36**
- **Spring Tool Suite 4**

## Quick Start

### 1. Clone and Setup

```bash
# Navigate to project directory
cd BT27_09

# Clean and compile
mvn clean compile
```

### 2. Run the Application

```bash
# Run with Maven
mvn spring-boot:run

# Or build WAR and deploy to Tomcat
mvn clean package
# Deploy target/graphql-spring-boot-api-1.0.0.war to Tomcat
```

### 3. Access the Application

- **Main Application**: http://localhost:8080/graphql-api/
- **GraphQL Endpoint**: http://localhost:8080/graphql-api/graphql
- **GraphiQL Interface**: http://localhost:8080/graphql-api/graphiql
- **H2 Database Console**: http://localhost:8080/graphql-api/h2-console

## GraphQL Queries

### Get All Products Sorted by Price (Low to High)

```graphql
query {
  getAllProductsOrderByPriceAsc {
    id
    title
    price
    quantity
    description
    user {
      fullname
      email
    }
  }
}
```

### Get Products by Category ID

```graphql
query {
  getProductsByCategoryId(categoryId: "1") {
    id
    title
    price
    description
  }
}
```

### Get All Users with Categories

```graphql
query {
  getAllUsers {
    id
    fullname
    email
    phone
    categories {
      id
      name
    }
    products {
      id
      title
      price
    }
  }
}
```

### Create New Product

```graphql
mutation {
  createProduct(
    input: {
      title: "New Product"
      quantity: 10
      description: "Product description"
      price: 99.99
      userId: 1
    }
  ) {
    id
    title
    price
  }
}
```

### Create New User

```graphql
mutation {
  createUser(
    input: {
      fullname: "John Doe"
      email: "john@example.com"
      password: "password123"
      phone: "+1234567890"
    }
  ) {
    id
    fullname
    email
  }
}
```

### Create New Category

```graphql
mutation {
  createCategory(
    input: { name: "Electronics", images: "https://example.com/image.jpg" }
  ) {
    id
    name
    images
  }
}
```

## Web Interface Features

### Products Page

- View all products with AJAX loading
- Sort products by price (low to high)
- Filter products by category
- Search products by title
- Add new products with form validation
- Responsive Bootstrap design

### Users Page

- View all users with their categories and products
- Search users by name
- Add new users with email validation
- Display user-product relationships

### Categories Page

- View all categories with associated users
- Search categories by name
- Add new categories with image support
- Display category-user relationships

## Database Configuration

### H2 (Default - Development)

```properties
spring.datasource.url=jdbc:h2:mem:testdb
spring.datasource.username=sa
spring.datasource.password=password
```

### MySQL (Production)

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/graphql_db
spring.datasource.username=your_username
spring.datasource.password=your_password
spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect
```

## Sample Data

The application automatically creates sample data on startup:

- 3 sample users
- 4 sample categories (Electronics, Clothing, Books, Home & Garden)
- 8 sample products with various prices
- User-category relationships

## API Endpoints

- **GraphQL**: `/graphql-api/graphql`
- **GraphiQL**: `/graphql-api/graphiql`
- **Web Pages**:
  - `/` - Home page
  - `/products` - Products management
  - `/users` - Users management
  - `/categories` - Categories management

## Project Structure

```
src/
├── main/
│   ├── java/com/example/graphql/
│   │   ├── entity/          # JPA Entities
│   │   ├── repository/      # Data Repositories
│   │   ├── service/         # Business Logic
│   │   ├── resolver/        # GraphQL Resolvers
│   │   ├── controller/      # Web Controllers
│   │   └── GraphQLApplication.java
│   ├── resources/
│   │   ├── schema.graphqls  # GraphQL Schema
│   │   └── application.properties
│   └── webapp/WEB-INF/views/ # JSP Views
└── test/java/               # Test Classes
```

## Troubleshooting

### Common Issues

1. **Port 8080 already in use**

   - Change `server.port` in `application.properties`
   - Or stop other services using port 8080

2. **Database connection issues**

   - Ensure H2 dependency is included
   - Check database URL and credentials

3. **GraphQL endpoint not found**
   - Verify GraphQL dependencies in `pom.xml`
   - Check GraphQL configuration in `application.properties`

### Logs

- Application logs: Check console output
- GraphQL queries: Enable debug logging in `application.properties`
- Database queries: Enable SQL logging in `application.properties`

## Development

### Adding New Features

1. Update GraphQL schema in `schema.graphqls`
2. Create/update entity classes
3. Add repository methods
4. Implement service layer
5. Create GraphQL resolvers
6. Update web interface if needed

### Testing

```bash
# Run tests
mvn test

# Run specific test
mvn test -Dtest=UserServiceTest
```

## License

This project is created for educational purposes as part of BT27_09 assignment.
