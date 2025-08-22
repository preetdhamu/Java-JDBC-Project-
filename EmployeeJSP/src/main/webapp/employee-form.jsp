<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Employee Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .top-header {
            text-align: center;
            padding: 30px 0 10px;
            font-size: 2rem;
            font-weight: bold;
            color: #343a40;
        }

        .form-wrapper {
            flex-grow: 1;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .form-container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 500px;
        }

        .form-title {
            text-align: center;
            margin-bottom: 20px;
        }

        .btn-group-custom {
            display: flex;
            justify-content: space-between;
            gap: 15px; /* This adds space between buttons */
        }
    </style>
</head>
<body>

    <!-- Dynamic Header -->
    <div class="top-header">
        <c:choose>
            <c:when test="${employee != null}">
                Update Employee Information
            </c:when>
            <c:otherwise>
                Welcome to Employee Management System
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Form Section -->
    <div class="form-wrapper">
        <div class="form-container">
            <h2 class="form-title">
                <c:choose>
                    <c:when test="${employee != null}">Edit Employee</c:when>
                    <c:otherwise>Add New Employee</c:otherwise>
                </c:choose>
            </h2>

            <form action="${pageContext.request.contextPath}/employee/${employee != null ? 'update' : 'insert'}" method="post">

                <!-- Show ID input for Add, hidden input for Edit -->
                <c:choose>
                    <c:when test="${employee == null}">
                        <div class="mb-3">
                            <label for="empId" class="form-label">Employee ID</label>
                            <input 
                                type="text" id="empId" name="empId" 
                                class="form-control" 
                                pattern="\d*" 
                                title="Only numbers are allowed" 
                                required 
                                oninput="this.value = this.value.replace(/[^0-9]/g, '')">
                        </div>
                    </c:when>
                    <c:otherwise>
                        <input type="hidden" name="empId" value="${employee.empNo}">
                    </c:otherwise>
                </c:choose>

                <div class="mb-3">
                    <label for="empName" class="form-label">Name</label>
                    <input type="text" id="empName" name="empName" class="form-control"
                           value="${employee != null ? employee.empName : ''}" required>
                </div>

                <div class="mb-3">
                    <label for="empSal" class="form-label">Salary</label>
                    <input type="number" step="0.01" id="empSal" name="empSal" class="form-control"
                           value="${employee != null ? employee.empSal : ''}" required>
                </div>

                <!-- Buttons with space between -->
                <div class="btn-group-custom mt-4">
                    <button type="submit" class="btn btn-dark w-50">
                        <c:choose>
                            <c:when test="${employee != null}">Update Record</c:when>
                            <c:otherwise>Add New Record</c:otherwise>
                        </c:choose>
                    </button>
                    <a href="${pageContext.request.contextPath}/employee/list" class="btn btn-dark w-50">
                        View All Records
                    </a>
                </div>

            </form>
        </div>
    </div>

</body>
</html>
