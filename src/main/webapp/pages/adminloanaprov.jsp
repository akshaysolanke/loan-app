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
<h1 class="p-5 text-center">Loan Information</h1>
<table class="table table-striped table-bordered table-hover w-75 m-auto" >
<tr>
<th>ID</th>
<th>Email</th>
<th>Amount</th>
<th>Purpose</th>
<th>Status</th>
<th>Action</th>
</tr>
<c:forEach items="${kk}" var="e">
<tr>
<td>${e.lid}</td>
<td>${e.cemail}</td>
<td>${e.lamt}</td>
<td>${e.lpur}</td>
<td>${e.status}</td>
<td>
<a href="confirmloan/${e.lid}" class="btn btn-outline-primary">Aprove</a>
<a href="rejectloan/${e.lid}" class="btn btn-outline-danger">Reject</a>
</td>
</tr>
</c:forEach>
</table>
</body>
</html>