<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>GraphQL Spring Boot API</title>
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />
    <link
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css"
      rel="stylesheet"
    />
    <style>
      .hero-section {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 100px 0;
      }
      .feature-card {
        transition: transform 0.3s ease;
        border: none;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      }
      .feature-card:hover {
        transform: translateY(-5px);
      }
      .api-endpoint {
        background-color: #f8f9fa;
        border-left: 4px solid #007bff;
        padding: 15px;
        margin: 10px 0;
      }
    </style>
  </head>
  <body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
      <div class="container">
        <a class="navbar-brand" href="/">
          <i class="fas fa-project-diagram me-2"></i>GraphQL API
        </a>
        <button
          class="navbar-toggler"
          type="button"
          data-bs-toggle="collapse"
          data-bs-target="#navbarNav"
        >
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
          <ul class="navbar-nav ms-auto">
            <li class="nav-item">
              <a class="nav-link" href="/products">
                <i class="fas fa-box me-1"></i>Products
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="/users">
                <i class="fas fa-users me-1"></i>Users
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="/categories">
                <i class="fas fa-tags me-1"></i>Categories
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="/graphql-api/graphiql" target="_blank">
                <i class="fas fa-play me-1"></i>GraphiQL
              </a>
            </li>
          </ul>
        </div>
      </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
      <div class="container text-center">
        <h1 class="display-4 mb-4">
          <i class="fas fa-project-diagram me-3"></i>
          GraphQL Spring Boot API
        </h1>
        <p class="lead mb-4">
          A modern GraphQL API built with Spring Boot 3, featuring product
          management with user and category relationships.
        </p>
        <div class="row justify-content-center">
          <div class="col-md-8">
            <div class="api-endpoint">
              <strong>GraphQL Endpoint:</strong>
              <code>http://localhost:8080/graphql-api/graphql</code>
            </div>
            <div class="api-endpoint">
              <strong>GraphiQL Interface:</strong>
              <code>http://localhost:8080/graphql-api/graphiql</code>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Features Section -->
    <section class="py-5">
      <div class="container">
        <div class="row text-center mb-5">
          <div class="col-12">
            <h2 class="display-5 mb-3">Key Features</h2>
            <p class="lead">
              Explore the powerful capabilities of our GraphQL API
            </p>
          </div>
        </div>
        <div class="row">
          <div class="col-md-4 mb-4">
            <div class="card feature-card h-100">
              <div class="card-body text-center">
                <i class="fas fa-box fa-3x text-primary mb-3"></i>
                <h5 class="card-title">Product Management</h5>
                <p class="card-text">
                  Complete CRUD operations for products with price sorting,
                  category filtering, and user associations.
                </p>
                <a href="/products" class="btn btn-primary">
                  <i class="fas fa-arrow-right me-1"></i>View Products
                </a>
              </div>
            </div>
          </div>
          <div class="col-md-4 mb-4">
            <div class="card feature-card h-100">
              <div class="card-body text-center">
                <i class="fas fa-users fa-3x text-success mb-3"></i>
                <h5 class="card-title">User Management</h5>
                <p class="card-text">
                  Manage users with email validation, password security, and
                  many-to-many category relationships.
                </p>
                <a href="/users" class="btn btn-success">
                  <i class="fas fa-arrow-right me-1"></i>View Users
                </a>
              </div>
            </div>
          </div>
          <div class="col-md-4 mb-4">
            <div class="card feature-card h-100">
              <div class="card-body text-center">
                <i class="fas fa-tags fa-3x text-warning mb-3"></i>
                <h5 class="card-title">Category Management</h5>
                <p class="card-text">
                  Organize products with categories, including image support and
                  user associations.
                </p>
                <a href="/categories" class="btn btn-warning">
                  <i class="fas fa-arrow-right me-1"></i>View Categories
                </a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- API Examples Section -->
    <section class="py-5 bg-light">
      <div class="container">
        <div class="row">
          <div class="col-12 text-center mb-5">
            <h2 class="display-5 mb-3">GraphQL Query Examples</h2>
            <p class="lead">Try these queries in the GraphiQL interface</p>
          </div>
        </div>
        <div class="row">
          <div class="col-md-6 mb-4">
            <div class="card">
              <div class="card-header bg-primary text-white">
                <h5 class="mb-0">
                  <i class="fas fa-search me-2"></i>Get Products by Price
                </h5>
              </div>
              <div class="card-body">
                <pre><code>query {
  getAllProductsOrderByPriceAsc {
    id
    title
    price
    quantity
    user {
      fullname
      email
    }
  }
}</code></pre>
              </div>
            </div>
          </div>
          <div class="col-md-6 mb-4">
            <div class="card">
              <div class="card-header bg-success text-white">
                <h5 class="mb-0">
                  <i class="fas fa-filter me-2"></i>Get Products by Category
                </h5>
              </div>
              <div class="card-body">
                <pre><code>query {
  getProductsByCategoryId(categoryId: "1") {
    id
    title
    price
    description
  }
}</code></pre>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-white py-4">
      <div class="container text-center">
        <p class="mb-0">
          <i class="fas fa-code me-2"></i>
          Built with Spring Boot 3, GraphQL, and Bootstrap
        </p>
      </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
