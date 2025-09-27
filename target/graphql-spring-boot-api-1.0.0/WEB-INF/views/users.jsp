<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Users - GraphQL API</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .loading {
            display: none;
        }
        .user-card {
            transition: transform 0.3s ease;
            border: none;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .user-card:hover {
            transform: translateY(-2px);
        }
        .category-badge {
            margin: 2px;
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
                        <a class="nav-link active" href="/users">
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
                    <i class="fas fa-users me-2"></i>Users Management
                </h1>
                <p class="lead">Manage users with GraphQL API integration</p>
            </div>
        </div>

        <!-- Controls -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" id="searchInput" placeholder="Search users by name...">
                    <button class="btn btn-outline-secondary" type="button" onclick="searchUsers()">
                        <i class="fas fa-search"></i>
                    </button>
                </div>
            </div>
            <div class="col-md-6">
                <div class="btn-group" role="group">
                    <button type="button" class="btn btn-primary" onclick="loadAllUsers()">
                        <i class="fas fa-list me-1"></i>All Users
                    </button>
                    <button type="button" class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#addUserModal">
                        <i class="fas fa-plus me-1"></i>Add New User
                    </button>
                </div>
            </div>
        </div>

        <!-- Loading Indicator -->
        <div class="text-center loading" id="loadingIndicator">
            <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
            </div>
            <p class="mt-2">Loading users...</p>
        </div>

        <!-- Users Grid -->
        <div class="row" id="usersContainer">
            <!-- Users will be loaded here via AJAX -->
        </div>

        <!-- Error Alert -->
        <div class="alert alert-danger d-none" id="errorAlert" role="alert">
            <i class="fas fa-exclamation-triangle me-2"></i>
            <span id="errorMessage"></span>
        </div>
    </div>

    <!-- Add User Modal -->
    <div class="modal fade" id="addUserModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Add New User</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form id="addUserForm">
                        <div class="mb-3">
                            <label for="userFullname" class="form-label">Full Name</label>
                            <input type="text" class="form-control" id="userFullname" required>
                        </div>
                        <div class="mb-3">
                            <label for="userEmail" class="form-label">Email</label>
                            <input type="email" class="form-control" id="userEmail" required>
                        </div>
                        <div class="mb-3">
                            <label for="userPassword" class="form-label">Password</label>
                            <input type="password" class="form-control" id="userPassword" minlength="6" required>
                        </div>
                        <div class="mb-3">
                            <label for="userPhone" class="form-label">Phone</label>
                            <input type="tel" class="form-control" id="userPhone">
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="addUser()">Add User</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const GRAPHQL_ENDPOINT = '/graphql-api/graphql';
        
        // Load initial data
        document.addEventListener('DOMContentLoaded', function() {
            loadAllUsers();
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

        // Load all users
        async function loadAllUsers() {
            showLoading(true);
            try {
                const query = `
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
                `;
                
                const data = await graphqlQuery(query);
                displayUsers(data.getAllUsers);
            } catch (error) {
                console.error('Error loading users:', error);
            } finally {
                showLoading(false);
            }
        }

        // Search users
        async function searchUsers() {
            const searchTerm = document.getElementById('searchInput').value.trim();
            if (!searchTerm) {
                loadAllUsers();
                return;
            }
            
            showLoading(true);
            try {
                // Note: This would require a searchUsersByFullname query in the schema
                // For now, we'll filter client-side
                const query = `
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
                `;
                
                const data = await graphqlQuery(query);
                const filteredUsers = data.getAllUsers.filter(user => 
                    user.fullname.toLowerCase().includes(searchTerm.toLowerCase())
                );
                displayUsers(filteredUsers);
            } catch (error) {
                console.error('Error searching users:', error);
            } finally {
                showLoading(false);
            }
        }

        // Add new user
        async function addUser() {
            const fullname = document.getElementById('userFullname').value;
            const email = document.getElementById('userEmail').value;
            const password = document.getElementById('userPassword').value;
            const phone = document.getElementById('userPhone').value;

            if (!fullname || !email || !password) {
                showError('Please fill in all required fields');
                return;
            }

            try {
                const mutation = `
                    mutation CreateUser($input: UserInput!) {
                        createUser(input: $input) {
                            id
                            fullname
                            email
                            phone
                        }
                    }
                `;

                const variables = {
                    input: {
                        fullname: fullname,
                        email: email,
                        password: password,
                        phone: phone
                    }
                };

                await graphqlQuery(mutation, variables);
                
                // Close modal and refresh users
                const modal = bootstrap.Modal.getInstance(document.getElementById('addUserModal'));
                modal.hide();
                document.getElementById('addUserForm').reset();
                loadAllUsers();
                
                showSuccess('User added successfully!');
            } catch (error) {
                console.error('Error adding user:', error);
            }
        }

        // Display users
        function displayUsers(users) {
            const container = document.getElementById('usersContainer');
            
            if (!users || users.length === 0) {
                container.innerHTML = `
                    <div class="col-12">
                        <div class="alert alert-info text-center">
                            <i class="fas fa-info-circle me-2"></i>
                            No users found.
                        </div>
                    </div>
                `;
                return;
            }

            container.innerHTML = users.map(user => `
                <div class="col-md-6 mb-4">
                    <div class="card user-card h-100">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start mb-3">
                                <h5 class="card-title mb-0">${user.fullname}</h5>
                                <span class="badge bg-primary">ID: ${user.id}</span>
                            </div>
                            
                            <div class="mb-3">
                                <p class="mb-1">
                                    <i class="fas fa-envelope me-2 text-muted"></i>
                                    <strong>Email:</strong> ${user.email}
                                </p>
                                ${user.phone ? `
                                    <p class="mb-0">
                                        <i class="fas fa-phone me-2 text-muted"></i>
                                        <strong>Phone:</strong> ${user.phone}
                                    </p>
                                ` : ''}
                            </div>

                            <div class="mb-3">
                                <h6 class="text-muted mb-2">
                                    <i class="fas fa-tags me-1"></i>Categories (${user.categories.length})
                                </h6>
                                <div>
                                    ${user.categories.length > 0 ? 
                                        user.categories.map(cat => `
                                            <span class="badge bg-secondary category-badge">${cat.name}</span>
                                        `).join('') : 
                                        '<span class="text-muted">No categories assigned</span>'
                                    }
                                </div>
                            </div>

                            <div class="mb-3">
                                <h6 class="text-muted mb-2">
                                    <i class="fas fa-box me-1"></i>Products (${user.products.length})
                                </h6>
                                <div>
                                    ${user.products.length > 0 ? 
                                        user.products.slice(0, 3).map(product => `
                                            <div class="small text-muted">
                                                <i class="fas fa-circle me-1" style="font-size: 0.5em;"></i>
                                                ${product.title} - $${product.price}
                                            </div>
                                        `).join('') + 
                                        (user.products.length > 3 ? `<div class="small text-muted">... and ${user.products.length - 3} more</div>` : '') :
                                        '<span class="text-muted">No products</span>'
                                    }
                                </div>
                            </div>
                        </div>
                        <div class="card-footer bg-transparent">
                            <div class="d-flex justify-content-between">
                                <button class="btn btn-sm btn-outline-primary" onclick="editUser(${user.id})">
                                    <i class="fas fa-edit me-1"></i>Edit
                                </button>
                                <button class="btn btn-sm btn-outline-danger" onclick="deleteUser(${user.id})">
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
        function editUser(id) {
            showError('Edit functionality not implemented in this demo');
        }

        function deleteUser(id) {
            if (confirm('Are you sure you want to delete this user?')) {
                showError('Delete functionality not implemented in this demo');
            }
        }
    </script>
</body>
</html>
