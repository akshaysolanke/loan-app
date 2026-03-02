<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ApexBank | Secure Digital Banking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; }
        .hero-section {
            background: linear-gradient(135deg, #003566 0%, #001d3d 100%);
            color: white;
            padding: 100px 0;
        }
        .navbar-brand { font-weight: bold; color: #ffc300 !important; }
        .btn-primary { background-color: #003566; border: none; }
        .btn-primary:hover { background-color: #001d3d; }
        .feature-icon { font-size: 2rem; color: #003566; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
        <div class="container">
            <a class="navbar-brand" href="#">APEXBANK</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                		
                    <li class="nav-item"><a class="nav-link active" href="#home">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="#about">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="registration">Register</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <header id="home" class="hero-section text-center">
        <div class="container">
            <h1 class="display-3 fw-bold">Banking for the Modern Era</h1>
            <p class="lead mb-4">Secure, fast, and transparent financial services at your fingertips.</p>
            <a href="registration" class="btn btn-warning btn-lg px-5">Open Account</a>
        </div>
    </header>

    <section id="about" class="py-5">
        <div class="container text-center">
            <h2 class="mb-5">Why Choose Us?</h2>
            <div class="row">
                <div class="col-md-4">
                    <div class="feature-icon mb-3">🛡️</div>
                    <h4>Bank-Grade Security</h4>
                    <p class="text-muted">Your data is encrypted with the highest industry standards.</p>
                </div>
                <div class="col-md-4">
                    <div class="feature-icon mb-3">📱</div>
                    <h4>Mobile First</h4>
                    <p class="text-muted">Manage your finances on the go with our award-winning app.</p>
                </div>
                <div class="col-md-4">
                    <div class="feature-icon mb-3">💸</div>
                    <h4>Zero Hidden Fees</h4>
                    <p class="text-muted">What you see is what you get. No surprise charges, ever.</p>
                </div>
            </div>
        </div>
    </section>
    <footer class="bg-dark text-white py-4 mt-5">
        <div class="container text-center">
            <p>&copy; 2026 ApexBank. All Rights Reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>