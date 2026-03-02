<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
</head>
<body>
<h1 class="p-2 text-center">Loan Info</h1>
<table class="table table-striped table-bordered table-hover w-75 m-auto" >
<tr>
<th>Id</th>
<th>Amt</th>
<th>Purpose</th>
<th>Email</th>
<th>Status</th>
</tr>

<tr>
<td>${ld.lid}</td>
<td>${ld.lamt}</td>
<td>${ld.lpur}</td>
<td>${ld.cemail}</td>
<td>${ld.status}</td>
</tr>

</table>

</body>
</html>