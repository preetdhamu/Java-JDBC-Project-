<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex justify-content-center align-items-center vh-100 bg-light">

    <div class="card shadow-lg p-4 text-center" style="max-width: 500px; width: 100%;">
        <div class="card-body">
            <h1 class="text-danger mb-3">
                <i class="bi bi-exclamation-triangle-fill"></i> Oops!
            </h1>
            <h4 class="mb-3">Something went wrong</h4>
            <p class="text-muted mb-4">${errorMessage}</p>
            <a href="${pageContext.request.contextPath}/employee/new" class="btn btn-outline-dark">
                <i class="bi bi-arrow-left-circle"></i> Back
            </a>
        </div>
    </div>

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</body>
</html>
