<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Loan Customer Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f8f9fa;
        }
        .sidebar {
            min-height: 100vh;
            background: #0d3b66;
            color: white;
        }
        .sidebar .nav-link {
            color: rgba(255,255,255,0.7);
            transition: 0.3s;
        }
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            color: white;
            background: rgba(255,255,255,0.1);
            border-radius: 8px;
        }
        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }
        .stat-icon {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 10px;
        }
        .progress { height: 8px; }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        <nav class="col-md-2 d-none d-md-block sidebar p-4">
            <h4 class="mb-5 text-center">🏦 SecureBank</h4>
            <ul class="nav flex-column">
                <li class="nav-item mb-2"><a class="nav-link active" href="#"><i class="bi bi-house-door me-2"></i> Overview</a></li>
                <li class="nav-item mb-2"><a class="nav-link" href="myloans"><i class="bi bi-cash-stack me-2"></i> My Loans</a></li>
                <li class="nav-item mb-2"><a class="nav-link" href="appyloan"><i class="bi bi-credit-card me-2"></i> Apply Loan</a></li>
                <li class="nav-item mb-2"><a class="nav-link" href="#"><i class="bi bi-file-earmark-text me-2"></i> Documents</a></li>
                <li class="nav-item mt-4"><a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-left me-2"></i>Logout</a></li>
            </ul>
        </nav>

        <main class="col-md-10 ms-sm-auto px-md-4 py-4">
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">Customer Dashboard</h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <button type="button" class="btn btn-primary">Pay Installment</button>
                </div>
            </div>

            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="card p-3">
                        <div class="d-flex align-items-center">
                            <div class="stat-icon bg-primary text-white me-3"><i class="bi bi-wallet2"></i></div>
                            <div>
                                <small class="text-muted">Total Loan Amount</small>
                                <h4 class="mb-0">$45,000.00</h4>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card p-3">
                        <div class="d-flex align-items-center">
                            <div class="stat-icon bg-success text-white me-3"><i class="bi bi-check-circle"></i></div>
                            <div>
                                <small class="text-muted">Total Paid</small>
                                <h4 class="mb-0">$12,450.00</h4>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card p-3">
                        <div class="d-flex align-items-center">
                            <div class="stat-icon bg-warning text-white me-3"><i class="bi bi-clock-history"></i></div>
                            <div>
                                <small class="text-muted">Remaining Balance</small>
                                <h4 class="mb-0">$32,550.00</h4>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-lg-7 mb-4">
                    <div class="card h-100 p-4">
                        <h5>Active Loan Details</h5>
                        <hr>
                        <p class="mb-1">Home Loan (HL-9982)</p>
                        <div class="progress mb-3">
                            <div class="progress-bar bg-success" role="progressbar" style="width: 28%"></div>
                        </div>
                        <div class="row text-center mt-3">
                            <div class="col-4 border-end">
                                <h6>Interest Rate</h6>
                                <p class="text-primary fw-bold">4.5%</p>
                            </div>
                            <div class="col-4 border-end">
                                <h6>Tenure</h6>
                                <p class="text-primary fw-bold">15 Years</p>
                            </div>
                            <div class="col-4">
                                <h6>Next EMI Date</h6>
                                <p class="text-danger fw-bold">Oct 15, 2023</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-5 mb-4">
                    <div class="card h-100 p-4">
                        <h5>Recent Payments</h5>
                        <div class="table-responsive">
                            <table class="table table-hover mt-2">
                                <thead>
                                    <tr>
                                        <th>Date</th>
                                        <th>Amount</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Sep 15, 2023</td>
                                        <td>$450.00</td>
                                        <td><span class="badge bg-success">Paid</span></td>
                                    </tr>
                                    <tr>
                                        <td>Aug 15, 2023</td>
                                        <td>$450.00</td>
                                        <td><span class="badge bg-success">Paid</span></td>
                                    </tr>
                                    <tr>
                                        <td>Jul 15, 2023</td>
                                        <td>$450.00</td>
                                        <td><span class="badge bg-danger">Failed</span></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>