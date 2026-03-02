<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>     
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<title>Insert title here</title>

</head>
<body>
<h1 class="p-5 text-center">Customer Information</h1>
<table class="table table-striped table-bordered table-hover w-75 m-auto" >
<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Contact</th>
<th>Password</th>
<th>Action</th>
</tr>
<c:forEach items="${ak}" var="e">
<tr>
<td>${e.cid}</td>
<td>${e.cname}</td>
<td>${e.cemail}</td>
<td>${e.cphone}</td>
<td>${e.cpass}</td>
<td>
<a href="editcustomer/${e.cid}" class="btn btn-outline-primary">Edit</a>
<a href="deletecustomer/${e.cid}" class="btn btn-outline-danger" onclick="return confirm('Are you want to delete this customer?');">Delete</a>
</td>
</tr>
</c:forEach>
</table>
</body>

</html>