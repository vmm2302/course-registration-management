<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý đăng ký môn học</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="page-container">
    <div class="page-header">
        <div>
            <h1>Quản lý đăng ký môn học</h1>
            <p>Xin chào, <c:out value="${sessionScope.loggedInUser.fullName}" /></p>
        </div>
        <div class="header-actions">
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/registration/create">Thêm đăng ký</a>
            <a class="btn btn-secondary" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
        </div>
    </div>

    <c:if test="${not empty successMessage}">
        <div class="alert alert-success"><c:out value="${successMessage}" /></div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error"><c:out value="${errorMessage}" /></div>
    </c:if>

    <c:choose>
        <c:when test="${empty registrations}">
            <div class="empty-message">Chưa có đăng ký môn học nào.</div>
        </c:when>
        <c:otherwise>
            <div class="table-wrapper">
                <table>
                    <thead>
                    <tr>
                        <th>STT</th>
                        <th>Mã sinh viên</th>
                        <th>Họ tên sinh viên</th>
                        <th>Mã môn học</th>
                        <th>Tên môn học</th>
                        <th>Số tín chỉ</th>
                        <th>Học kỳ</th>
                        <th>Ngày đăng ký</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="registration" items="${registrations}" varStatus="status">
                        <tr>
                            <td><c:out value="${status.count}" /></td>
                            <td><c:out value="${registration.studentCode}" /></td>
                            <td><c:out value="${registration.studentName}" /></td>
                            <td><c:out value="${registration.courseCode}" /></td>
                            <td><c:out value="${registration.courseName}" /></td>
                            <td><c:out value="${registration.credits}" /></td>
                            <td><c:out value="${registration.semester}" /></td>
                            <td><c:out value="${registration.registrationDate}" /></td>
                            <td><span class="status-label"><c:out value="${registration.status}" /></span></td>
                            <td class="actions">
                                <a class="btn btn-edit" href="${pageContext.request.contextPath}/registration/edit?id=${registration.id}">Sửa</a>
                                <form action="${pageContext.request.contextPath}/registration/delete" method="post"
                                      onsubmit="return confirm('Bạn có chắc chắn muốn xóa đăng ký môn học này không?');">
                                    <input type="hidden" name="id" value="${registration.id}">
                                    <input type="hidden" name="confirmed" value="true">
                                    <button type="submit" class="btn btn-delete">Xóa</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>
