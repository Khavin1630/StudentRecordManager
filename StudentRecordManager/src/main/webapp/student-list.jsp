<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Records</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
<div class="d-flex justify-content-between align-items-center mb-3">
<h1>Student Record Manager</h1>
<a href="student-form.jsp" class="btn btn-primary">Add New Student</a>
</div>

<table class="table tabled-striped table-bordered">
<thead class="table-dark">
<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Course</th>
<th>Actions</th>
</tr>
</thead>

<tbody>
<c:forEach var="student" items="${studentList}">
<tr>
<td><c:out value="${student.id}"></c:out></td>
<td><c:out value="${student.name}"></c:out></td>
<td><c:out value="${student.email}"></c:out></td>
<td><c:out value="${student.course}"></c:out></td>

<td>
<a href="edit?id=${student.id}" class="btn btn-warning btn-sm">Edit</a> &nbsp; &nbsp; &nbsp;
<a href="delete?id=${student.id}" onclick="return confirm('Are you sure want to delete this record?')" class="btn btn-danger btn-sm">Delete</a>
</td>
</tr>
</c:forEach>
</tbody>
</table>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.min.js"></script>
</body>
</html>