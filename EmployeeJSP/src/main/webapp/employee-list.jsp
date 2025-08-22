<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
    <title>Employee List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-4">

    <h2 class="mb-4">Employee List</h2>

    <!-- 🔍 Search with Reset -->
    <form action="${pageContext.request.contextPath}/employee/search" method="post" class="row g-2 mb-3">
        <div class="col-md-6">
            <input type="text" id="keyword" name="keyword" class="form-control" placeholder="Search employees..."/>
        </div>
        <div class="col-md-auto">
            <button type="submit" class="btn btn-dark">Search</button>
        </div>
        <div class="col-md-auto">
            <a href="${pageContext.request.contextPath}/employee/list" class="btn btn-outline-secondary">Reset</a>
        </div>
    </form>

    <a href="${pageContext.request.contextPath}/employee/new" class="btn btn-dark mb-3">Add New Employee</a>

    <!-- 📋 Employee Table -->
    <c:choose>
        <c:when test="${empty listEmployee}">
            <div class="alert alert-warning text-center" role="alert">
               No employees found!
            </div>
        </c:when>
        <c:otherwise>
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-dark text-center">
                    <tr>
                        <th style="width: 10%;">ID</th>
                        <th style="width: 35%;">Name</th>
                        <th style="width: 35%;">Salary</th>
                        <th style="width: 20%;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="emp" items="${listEmployee}">
                        <tr>
                            <td class="text-center">${emp.empNo}</td>
                            <td>${emp.empName}</td>
                            <td>${emp.empSal}</td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/employee/edit?empId=${emp.empNo}" 
                                   class="btn btn-sm btn-dark me-1">Update</a>
                                <a href="${pageContext.request.contextPath}/employee/delete?empId=${emp.empNo}" 
                                   class="btn btn-sm btn-outline-dark"
                                   onclick="return confirm('Are you sure to delete this record?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

</body>
</html>
