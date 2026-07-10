<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-page">
<div class="login-container">
    <form class="login-form" action="${pageContext.request.contextPath}/login" method="post">
        <h1>Đăng nhập</h1>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error"><c:out value="${errorMessage}" /></div>
        </c:if>

        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" value="<c:out value='${username}' />" required>
        </div>

        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>
        </div>

        <button type="submit" class="btn btn-primary btn-full">Đăng nhập</button>
    </form>
</div>
</body>
</html>
