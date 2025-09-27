<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Categories - GraphQL API</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .loading {
            display: none;
        }
        .category-card {
            transition: transform 0.3s ease;
            border: none;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .category-card:hover {
            transform: translateY(-2px);
        }
        .user-badge {
            margin: 2px;
        }
        .category-image {
            height: 200px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 3em;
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
                        <a class="nav-link active" href="/categories">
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
                    <i class="fas fa-tags me-2"></i>Categories Management
                </h1>
                <p class="lead">Manage categories with GraphQL API integration</p>
            </div>
        </div>

        <!-- Controls -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" id="searchInput" placeholder="Search categories by name...">
                    <button class="btn btn-outline-secondary" type="button" onclick="searchCategories()">
                        <i class="fas fa-search"></i>
                    </button>
                </div>
            </div>
            <div class="col-md-6">
                <div class="btn-group" role="group">
                    <button type="button" class="btn btn-primary" onclick="loadAllCategories()">
                        <i class="fas fa-list me-1"></i>All Categories
                    </button>
                    <button type="button" class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#addCategoryModal">
                        <i class="fas fa-plus me-1"></i>Add New Category
                    </button>
                </div>
            </div>
        </div>

        <!-- Loading Indicator -->
        <div class="text-center loading" id="loadingIndicator">
            <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
            </div>
            <p class="mt-2">Loading categories...</p>
        </div>

        <!-- Categories Grid -->
        <div class="row" id="categoriesContainer">
            <!-- Categories will be loaded here via AJAX -->
        </div>

        <!-- Error Alert -->
        <div class="alert alert-danger d-none" id="errorAlert" role="alert">
            <i class="fas fa-exclamation-triangle me-2"></i>
            <span id="errorMessage"></span>
        </div>
    </div>

    <!-- Add Category Modal -->
    <div class="modal fade" id="addCategoryModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Add New Category</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form id="addCategoryForm">
                        <div class="mb-3">
                            <label for="categoryName" class="form-label">Category Name</label>
                            <input type="text" class="form-control" id="categoryName" required>
                        </div>
                        <div class="mb-3">
                            <label for="categoryImages" class="form-label">Image URL</label>
                            <input type="url" class="form-control" id="categoryImages" placeholder="https://example.com/image.jpg">
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="addCategory()">Add Category</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const GRAPHQL_ENDPOINT = '/graphql-api/graphql';
        
        // Load initial data
        document.addEventListener('DOMContentLoaded', function() {
            loadAllCategories();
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

        // Load all categories
        async function loadAllCategories() {
            showLoading(true);
            try {
                const query = `
                    query {
                        getAllCategories {
                            id
                            name
                            images
                            users {
                                id
                                fullname
                                email
                            }
                        }
                    }
                `;
                
                const data = await graphqlQuery(query);
                displayCategories(data.getAllCategories);
            } catch (error) {
                console.error('Error loading categories:', error);
            } finally {
                showLoading(false);
            }
        }

        // Search categories
        async function searchCategories() {
            const searchTerm = document.getElementById('searchInput').value.trim();
            if (!searchTerm) {
                loadAllCategories();
                return;
            }
            
            showLoading(true);
            try {
                // Note: This would require a searchCategoriesByName query in the schema
                // For now, we'll filter client-side
                const query = `
                    query {
                        getAllCategories {
                            id
                            name
                            images
                            users {
                                id
                                fullname
                                email
                            }
                        }
                    }
                `;
                
                const data = await graphqlQuery(query);
                const filteredCategories = data.getAllCategories.filter(category => 
                    category.name.toLowerCase().includes(searchTerm.toLowerCase())
                );
                displayCategories(filteredCategories);
            } catch (error) {
                console.error('Error searching categories:', error);
            } finally {
                showLoading(false);
            }
        }

        // Add new category
        async function addCategory() {
            const name = document.getElementById('categoryName').value;
            const images = document.getElementById('categoryImages').value;

            if (!name) {
                showError('Please fill in the category name');
                return;
            }

            try {
                const mutation = `
                    mutation CreateCategory($input: CategoryInput!) {
                        createCategory(input: $input) {
                            id
                            name
                            images
                        }
                    }
                `;

                const variables = {
                    input: {
                        name: name,
                        images: images
                    }
                };

                await graphqlQuery(mutation, variables);
                
                // Close modal and refresh categories
                const modal = bootstrap.Modal.getInstance(document.getElementById('addCategoryModal'));
                modal.hide();
                document.getElementById('addCategoryForm').reset();
                loadAllCategories();
                
                showSuccess('Category added successfully!');
            } catch (error) {
                console.error('Error adding category:', error);
            }
        }

        // Display categories
        function displayCategories(categories) {
            const container = document.getElementById('categoriesContainer');
            
            if (!categories || categories.length === 0) {
                container.innerHTML = `
                    <div class="col-12">
                        <div class="alert alert-info text-center">
                            <i class="fas fa-info-circle me-2"></i>
                            No categories found.
                        </div>
                    </div>
                `;
                return;
            }

            container.innerHTML = categories.map(category => `
                <div class="col-md-4 mb-4">
                    <div class="card category-card h-100">
                        <div class="category-image">
                            ${category.images ? 
                                `<img src="${category.images}" alt="${category.name}" class="img-fluid" style="max-height: 100%; object-fit: cover;">` :
                                `<i class="fas fa-tag"></i>`
                            }
                        </div>
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start mb-3">
                                <h5 class="card-title mb-0">${category.name}</h5>
                                <span class="badge bg-primary">ID: ${category.id}</span>
                            </div>
                            
                            <div class="mb-3">
                                <h6 class="text-muted mb-2">
                                    <i class="fas fa-users me-1"></i>Associated Users (${category.users.length})
                                </h6>
                                <div>
                                    ${category.users.length > 0 ? 
                                        category.users.slice(0, 3).map(user => `
                                            <span class="badge bg-secondary user-badge">${user.fullname}</span>
                                        `).join('') + 
                                        (category.users.length > 3 ? `<span class="badge bg-light text-dark user-badge">+${category.users.length - 3} more</span>` : '') :
                                        '<span class="text-muted">No users assigned</span>'
                                    }
                                </div>
                            </div>

                            ${category.images ? `
                                <div class="mb-3">
                                    <h6 class="text-muted mb-2">
                                        <i class="fas fa-image me-1"></i>Image
                                    </h6>
                                    <small class="text-muted">${category.images}</small>
                                </div>
                            ` : ''}
                        </div>
                        <div class="card-footer bg-transparent">
                            <div class="d-flex justify-content-between">
                                <button class="btn btn-sm btn-outline-primary" onclick="editCategory(${category.id})">
                                    <i class="fas fa-edit me-1"></i>Edit
                                </button>
                                <button class="btn btn-sm btn-outline-danger" onclick="deleteCategory(${category.id})">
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
        function editCategory(id) {
            showError('Edit functionality not implemented in this demo');
        }

        function deleteCategory(id) {
            if (confirm('Are you sure you want to delete this category?')) {
                showError('Delete functionality not implemented in this demo');
            }
        }
    </script>
</body>
</html>
