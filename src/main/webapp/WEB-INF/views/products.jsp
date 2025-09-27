<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - GraphQL API</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .loading {
            display: none;
        }
        .product-card {
            transition: transform 0.3s ease;
            border: none;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .product-card:hover {
            transform: translateY(-2px);
        }
        .price-tag {
            font-size: 1.2em;
            font-weight: bold;
            color: #28a745;
        }
        .quantity-badge {
            position: absolute;
            top: 10px;
            right: 10px;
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
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="/products">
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

    <div class="container mt-4">
        <!-- Header -->
        <div class="row mb-4">
            <div class="col-12">
                <h1 class="display-5">
                    <i class="fas fa-box me-2"></i>Products Management
                </h1>
                <p class="lead">Manage products with GraphQL API integration</p>
            </div>
        </div>

        <!-- Controls -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" id="searchInput" placeholder="Search products by title...">
                    <button class="btn btn-outline-secondary" type="button" onclick="searchProducts()">
                        <i class="fas fa-search"></i>
                    </button>
                </div>
            </div>
            <div class="col-md-6">
                <div class="btn-group" role="group">
                    <button type="button" class="btn btn-primary" onclick="loadAllProducts()">
                        <i class="fas fa-list me-1"></i>All Products
                    </button>
                    <button type="button" class="btn btn-success" onclick="loadProductsByPrice()">
                        <i class="fas fa-sort-amount-up me-1"></i>Sort by Price
                    </button>
                    <button type="button" class="btn btn-info" onclick="loadAvailableProducts()">
                        <i class="fas fa-check-circle me-1"></i>Available Only
                    </button>
                </div>
            </div>
        </div>

        <!-- Category Filter -->
        <div class="row mb-4">
            <div class="col-md-6">
                <select class="form-select" id="categoryFilter" onchange="loadProductsByCategory()">
                    <option value="">Select Category to Filter</option>
                </select>
            </div>
            <div class="col-md-6">
                <button type="button" class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#addProductModal">
                    <i class="fas fa-plus me-1"></i>Add New Product
                </button>
            </div>
        </div>

        <!-- Loading Indicator -->
        <div class="text-center loading" id="loadingIndicator">
            <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
            </div>
            <p class="mt-2">Loading products...</p>
        </div>

        <!-- Products Grid -->
        <div class="row" id="productsContainer">
            <!-- Products will be loaded here via AJAX -->
        </div>

        <!-- Error Alert -->
        <div class="alert alert-danger d-none" id="errorAlert" role="alert">
            <i class="fas fa-exclamation-triangle me-2"></i>
            <span id="errorMessage"></span>
        </div>
    </div>

    <!-- Add Product Modal -->
    <div class="modal fade" id="addProductModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Add New Product</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form id="addProductForm">
                        <div class="mb-3">
                            <label for="productTitle" class="form-label">Title</label>
                            <input type="text" class="form-control" id="productTitle" required>
                        </div>
                        <div class="mb-3">
                            <label for="productQuantity" class="form-label">Quantity</label>
                            <input type="number" class="form-control" id="productQuantity" min="0" required>
                        </div>
                        <div class="mb-3">
                            <label for="productDescription" class="form-label">Description</label>
                            <textarea class="form-control" id="productDescription" rows="3"></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="productPrice" class="form-label">Price</label>
                            <input type="number" class="form-control" id="productPrice" step="0.01" min="0" required>
                        </div>
                        <div class="mb-3">
                            <label for="productUserId" class="form-label">User</label>
                            <select class="form-select" id="productUserId" required>
                                <option value="">Select User</option>
                            </select>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="addProduct()">Add Product</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const GRAPHQL_ENDPOINT = '/graphql-api/graphql';
        
        // Load initial data
        document.addEventListener('DOMContentLoaded', function() {
            loadAllProducts();
            loadCategories();
            loadUsers();
        });

        // GraphQL query function
        async function graphqlQuery(query, variables = {}) {
            try {
                const response = await fetch(GRAPHQL_ENDPOINT, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({
                        query: query,
                        variables: variables
                    })
                });

                const data = await response.json();
                
                if (data.errors) {
                    throw new Error(data.errors[0].message);
                }
                
                return data.data;
            } catch (error) {
                console.error('GraphQL Error:', error);
                showError('Error: ' + error.message);
                throw error;
            }
        }

        // Load all products
        async function loadAllProducts() {
            showLoading(true);
            try {
                const query = `
                    query {
                        getAllProducts {
                            id
                            title
                            quantity
                            description
                            price
                            userId
                            user {
                                fullname
                                email
                            }
                        }
                    }
                `;
                
                const data = await graphqlQuery(query);
                displayProducts(data.getAllProducts);
            } catch (error) {
                console.error('Error loading products:', error);
            } finally {
                showLoading(false);
            }
        }

        // Load products sorted by price
        async function loadProductsByPrice() {
            showLoading(true);
            try {
                const query = `
                    query {
                        getAllProductsOrderByPriceAsc {
                            id
                            title
                            quantity
                            description
                            price
                            userId
                            user {
                                fullname
                                email
                            }
                        }
                    }
                `;
                
                const data = await graphqlQuery(query);
                displayProducts(data.getAllProductsOrderByPriceAsc);
            } catch (error) {
                console.error('Error loading products by price:', error);
            } finally {
                showLoading(false);
            }
        }

        // Load available products
        async function loadAvailableProducts() {
            showLoading(true);
            try {
                const query = `
                    query {
                        getAvailableProductsOrderByPriceAsc {
                            id
                            title
                            quantity
                            description
                            price
                            userId
                            user {
                                fullname
                                email
                            }
                        }
                    }
                `;
                
                const data = await graphqlQuery(query);
                displayProducts(data.getAvailableProductsOrderByPriceAsc);
            } catch (error) {
                console.error('Error loading available products:', error);
            } finally {
                showLoading(false);
            }
        }

        // Load products by category
        async function loadProductsByCategory() {
            const categoryId = document.getElementById('categoryFilter').value;
            if (!categoryId) return;
            
            showLoading(true);
            try {
                const query = `
                    query GetProductsByCategory($categoryId: ID!) {
                        getProductsByCategoryId(categoryId: $categoryId) {
                            id
                            title
                            quantity
                            description
                            price
                            userId
                            user {
                                fullname
                                email
                            }
                        }
                    }
                `;
                
                const data = await graphqlQuery(query, { categoryId: parseInt(categoryId) });
                displayProducts(data.getProductsByCategoryId);
            } catch (error) {
                console.error('Error loading products by category:', error);
            } finally {
                showLoading(false);
            }
        }

        // Search products
        async function searchProducts() {
            const searchTerm = document.getElementById('searchInput').value.trim();
            if (!searchTerm) {
                loadAllProducts();
                return;
            }
            
            showLoading(true);
            try {
                const query = `
                    query SearchProducts($title: String!) {
                        searchProductsByTitle(title: $title) {
                            id
                            title
                            quantity
                            description
                            price
                            userId
                            user {
                                fullname
                                email
                            }
                        }
                    }
                `;
                
                const data = await graphqlQuery(query, { title: searchTerm });
                displayProducts(data.searchProductsByTitle);
            } catch (error) {
                console.error('Error searching products:', error);
            } finally {
                showLoading(false);
            }
        }

        // Load categories for filter
        async function loadCategories() {
            try {
                const query = `
                    query {
                        getAllCategories {
                            id
                            name
                        }
                    }
                `;
                
                const data = await graphqlQuery(query);
                const select = document.getElementById('categoryFilter');
                
                data.getAllCategories.forEach(category => {
                    const option = document.createElement('option');
                    option.value = category.id;
                    option.textContent = category.name;
                    select.appendChild(option);
                });
            } catch (error) {
                console.error('Error loading categories:', error);
            }
        }

        // Load users for add product form
        async function loadUsers() {
            try {
                const query = `
                    query {
                        getAllUsers {
                            id
                            fullname
                            email
                        }
                    }
                `;
                
                const data = await graphqlQuery(query);
                const select = document.getElementById('productUserId');
                
                data.getAllUsers.forEach(user => {
                    const option = document.createElement('option');
                    option.value = user.id;
                    option.textContent = `${user.fullname} (${user.email})`;
                    select.appendChild(option);
                });
            } catch (error) {
                console.error('Error loading users:', error);
            }
        }

        // Add new product
        async function addProduct() {
            const title = document.getElementById('productTitle').value;
            const quantity = parseInt(document.getElementById('productQuantity').value);
            const description = document.getElementById('productDescription').value;
            const price = parseFloat(document.getElementById('productPrice').value);
            const userId = parseInt(document.getElementById('productUserId').value);

            if (!title || !quantity || !price || !userId) {
                showError('Please fill in all required fields');
                return;
            }

            try {
                const mutation = `
                    mutation CreateProduct($input: ProductInput!) {
                        createProduct(input: $input) {
                            id
                            title
                            quantity
                            description
                            price
                            userId
                        }
                    }
                `;

                const variables = {
                    input: {
                        title: title,
                        quantity: quantity,
                        description: description,
                        price: price,
                        userId: userId
                    }
                };

                await graphqlQuery(mutation, variables);
                
                // Close modal and refresh products
                const modal = bootstrap.Modal.getInstance(document.getElementById('addProductModal'));
                modal.hide();
                document.getElementById('addProductForm').reset();
                loadAllProducts();
                
                showSuccess('Product added successfully!');
            } catch (error) {
                console.error('Error adding product:', error);
            }
        }

        // Display products
        function displayProducts(products) {
            const container = document.getElementById('productsContainer');
            
            if (!products || products.length === 0) {
                container.innerHTML = `
                    <div class="col-12">
                        <div class="alert alert-info text-center">
                            <i class="fas fa-info-circle me-2"></i>
                            No products found.
                        </div>
                    </div>
                `;
                return;
            }

            container.innerHTML = products.map(product => `
                <div class="col-md-4 mb-4">
                    <div class="card product-card h-100 position-relative">
                        <div class="quantity-badge">
                            <span class="badge bg-${product.quantity > 0 ? 'success' : 'danger'}">
                                ${product.quantity} in stock
                            </span>
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">${product.title}</h5>
                            <p class="card-text">${product.description || 'No description available'}</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price-tag">$${product.price}</span>
                                <small class="text-muted">
                                    <i class="fas fa-user me-1"></i>
                                    ${product.user.fullname}
                                </small>
                            </div>
                        </div>
                        <div class="card-footer bg-transparent">
                            <div class="d-flex justify-content-between">
                                <button class="btn btn-sm btn-outline-primary" onclick="editProduct(${product.id})">
                                    <i class="fas fa-edit me-1"></i>Edit
                                </button>
                                <button class="btn btn-sm btn-outline-danger" onclick="deleteProduct(${product.id})">
                                    <i class="fas fa-trash me-1"></i>Delete
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            `).join('');
        }

        // Utility functions
        function showLoading(show) {
            document.getElementById('loadingIndicator').style.display = show ? 'block' : 'none';
        }

        function showError(message) {
            const alert = document.getElementById('errorAlert');
            const messageSpan = document.getElementById('errorMessage');
            messageSpan.textContent = message;
            alert.classList.remove('d-none');
            
            setTimeout(() => {
                alert.classList.add('d-none');
            }, 5000);
        }

        function showSuccess(message) {
            // Create a temporary success alert
            const alertDiv = document.createElement('div');
            alertDiv.className = 'alert alert-success alert-dismissible fade show position-fixed';
            alertDiv.style.top = '20px';
            alertDiv.style.right = '20px';
            alertDiv.style.zIndex = '9999';
            alertDiv.innerHTML = `
                <i class="fas fa-check-circle me-2"></i>${message}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            `;
            
            document.body.appendChild(alertDiv);
            
            setTimeout(() => {
                alertDiv.remove();
            }, 3000);
        }

        // Placeholder functions for edit and delete
        function editProduct(id) {
            showError('Edit functionality not implemented in this demo');
        }

        function deleteProduct(id) {
            if (confirm('Are you sure you want to delete this product?')) {
                showError('Delete functionality not implemented in this demo');
            }
        }
    </script>
</body>
</html>
