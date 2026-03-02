<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loan Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/icons/font/bootstrap-icons.css">
    <style>
        :root {
            --sidebar-width: 250px;
            --primary-color: #2c3e50;
        }
        body { background-color: #f8f9fa; }
        
        /* Sidebar Styling */
        .sidebar {
            width: var(--sidebar-width);
            height: 100vh;
            position: fixed;
            background: var(--primary-color);
            color: white;
            transition: all 0.3s;
        }
        .sidebar .nav-link {
            color: rgba(255,255,255,0.7);
            padding: 15px 25px;
        }
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            color: white;
            background: rgba(255,255,255,0.1);
        }

        /* Main Content Styling */
        .main-content {
            margin-left: var(--sidebar-width);
            padding: 20px;
        }

        .card-stats {
            border: none;
            border-left: 5px solid #0d6efd;
            border-radius: 8px;
        }

        @media (max-width: 768px) {
            .sidebar { margin-left: calc(-1 * var(--sidebar-width)); }
            .main-content { margin-left: 0; }
        }
    </style>
</head>
<body>

<div class="sidebar d-flex flex-column">
    <div class="p-4">
        <h4>LoanAdmin</h4>
    </div>
    <ul class="nav flex-column mb-auto">
        <li class="nav-item">
            <a href="#" class="nav-link active">Dashboard</a>
        </li>
        <li class="nav-item">
            <a href="customers" class="nav-link">Customers</a>
        </li>
        <li class="nav-item">
            <a href="adminloanaprovel" class="nav-link">Pending Reviews</a>
        </li>
        <li class="nav-item">
            <a href="#" class="nav-link">Repayments</a>
        </li>
        <li class="nav-item">
            <a href="#" class="nav-link">Settings</a>
        </li>
    </ul>
    <div class="p-3 border-top border-secondary">
        <small>Logged in as: <strong>Admin</strong></small>
    </div>
</div>

<div class="main-content">
    
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm mb-4 rounded">
        <div class="container-fluid">
            <span class="navbar-brand mb-0 h1">Loan Management System</span>
            <div class="ms-auto d-flex align-items-center">
                <input type="search" class="form-control form-control-sm me-3" placeholder="Search applications...">
                <button class="btn btn-outline-danger btn-sm">Logout</button>
            </div>
        </div>
    </nav>

    <div class="row g-3 mb-4">
        <div class="col-md-3">
            <div class="card card-stats shadow-sm p-3">
                <small class="text-muted text-uppercase fw-bold">Pending Approval</small>
                <h2 class="mb-0">24</h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card card-stats shadow-sm p-3 border-success">
                <small class="text-muted text-uppercase fw-bold">Disbursed Today</small>
                <h2 class="mb-0">$12,450</h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card card-stats shadow-sm p-3 border-warning">
                <small class="text-muted text-uppercase fw-bold">Overdue Notices</small>
                <h2 class="mb-0">8</h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card card-stats shadow-sm p-3 border-info">
                <small class="text-muted text-uppercase fw-bold">Total Customers</small>
                <h2 class="mb-0">1,240</h2>
            </div>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-white py-3">
            <h5 class="mb-0">Recent Loan Applications</h5>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Applicant</th>
                            <th>Loan Amount</th>
                            <th>Term</th>
                            <th>Submission Date</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>John Doe</strong><br><small class="text-muted">ID: #8821</small></td>
                            <td>$5,000</td>
                            <td>12 Months</td>
                            <td>Feb 24, 2026</td>
                            <td><span class="badge bg-warning">In Review</span></td>
                            <td>
                                <button class="btn btn-sm btn-primary">View</button>
                                <button class="btn btn-sm btn-outline-success">Approve</button>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Sarah Miller</strong><br><small class="text-muted">ID: #8819</small></td>
                            <td>$15,000</td>
                            <td>36 Months</td>
                            <td>Feb 23, 2026</td>
                            <td><span class="badge bg-success">Approved</span></td>
                            <td>
                                <button class="btn btn-sm btn-primary">View</button>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>