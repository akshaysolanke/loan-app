<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f7f9;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .register-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            max-width: 450px;
            width: 100%;
        }
        .btn-register {
            background-color: #003566;
            color: white;
            padding: 12px;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-register:hover {
            background-color: #001d3d;
            color: #ffc300;
        }
        .form-control:focus {
            border-color: #003566;
            box-shadow: 0 0 0 0.25rem rgba(0, 53, 102, 0.1);
        }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="card register-card p-4">
            <div class="card-body">
                <div class="text-center mb-4">
                    <h3 class="fw-bold text-dark">Update Account</h3>
                </div>
               
                <form action="/updatecutomer" method="POST">
                 	<div class="mb-3">
                        <input type="hidden" value="${kk.cid}" class="form-control" name="cid" placeholder="e.g. jdoe88" required>
                    </div>
                    <div class="mb-3">
                        <label for="username" class="form-label fw-semibold">Username</label>
                        <input type="text" value="${kk.cname}" class="form-control" name="cname" placeholder="e.g. jdoe88" required>
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label fw-semibold">Email Address</label>
                        <input type="email" value="${kk.cemail}"  class="form-control" name="cemail" placeholder="name@example.com" required>
                    </div>

                    <div class="mb-3">
                        <label for="contact" class="form-label fw-semibold">Contact Number</label>
                        <div class="input-group">
                            <span class="input-group-text">+91</span>
                            <input type="tel" value="${kk.cphone}"  class="form-control" name="cphone" placeholder="555-0123" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">Password</label>
                        <input type="text" value="${kk.cpass}"  class="form-control" name="cpass" placeholder="••••••••" required>
                        <div class="form-text">Must be at least 8 characters.</div>
                    </div>

                    <button type="submit" class="btn btn-register w-100 mb-3">Update</button>
                </form>
            
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>