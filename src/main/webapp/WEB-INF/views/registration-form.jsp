<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title><c:out value="${mode == 'edit' ? 'Sửa đăng ký' : 'Thêm đăng ký'}" /></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="page-container narrow">
    <div class="page-header">
        <h1><c:out value="${mode == 'edit' ? 'Sửa đăng ký môn học' : 'Thêm đăng ký môn học'}" /></h1>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/registrations">Quay lại</a>
    </div>

    <c:if test="${not empty errors.general}">
        <div class="alert alert-error"><c:out value="${errors.general}" /></div>
    </c:if>
    <c:if test="${not empty errors.duplicate}">
        <div class="alert alert-error"><c:out value="${errors.duplicate}" /></div>
    </c:if>

    <c:choose>
        <c:when test="${mode == 'edit'}">
            <c:set var="formAction" value="${pageContext.request.contextPath}/registration/edit" />
        </c:when>
        <c:otherwise>
            <c:set var="formAction" value="${pageContext.request.contextPath}/registration/create" />
        </c:otherwise>
    </c:choose>

    <form class="registration-form" action="${formAction}" method="post">
        <c:if test="${mode == 'edit'}">
            <input type="hidden" name="id" value="${registration.id}">
        </c:if>

        <div class="form-grid">
            <div class="form-group">
                <label for="studentCode">Mã sinh viên</label>
                <input type="text" id="studentCode" name="studentCode" value="<c:out value='${registration.studentCode}' />" required>
                <c:if test="${not empty errors.studentCode}">
                    <span class="field-error"><c:out value="${errors.studentCode}" /></span>
                </c:if>
            </div>

            <div class="form-group">
                <label for="studentName">Họ tên sinh viên</label>
                <input type="text" id="studentName" name="studentName" value="<c:out value='${registration.studentName}' />" required>
                <c:if test="${not empty errors.studentName}">
                    <span class="field-error"><c:out value="${errors.studentName}" /></span>
                </c:if>
            </div>

            <div class="form-group">
                <label for="courseCode">Mã môn học</label>
                <input type="text" id="courseCode" name="courseCode" value="<c:out value='${registration.courseCode}' />" required>
                <c:if test="${not empty errors.courseCode}">
                    <span class="field-error"><c:out value="${errors.courseCode}" /></span>
                </c:if>
            </div>

            <div class="form-group">
                <label for="courseName">Tên môn học</label>
                <input type="text" id="courseName" name="courseName" value="<c:out value='${registration.courseName}' />" required>
                <c:if test="${not empty errors.courseName}">
                    <span class="field-error"><c:out value="${errors.courseName}" /></span>
                </c:if>
            </div>

            <div class="form-group">
                <label for="credits">Số tín chỉ</label>
                <c:choose>
                    <c:when test="${registration.credits > 0}">
                        <input type="number" id="credits" name="credits" min="1" value="<c:out value='${registration.credits}' />" required>
                    </c:when>
                    <c:otherwise>
                        <input type="number" id="credits" name="credits" min="1" value="" required>
                    </c:otherwise>
                </c:choose>
                <c:if test="${not empty errors.credits}">
                    <span class="field-error"><c:out value="${errors.credits}" /></span>
                </c:if>
            </div>

            <div class="form-group">
                <label for="semester">Học kỳ</label>
                <input type="text" id="semester" name="semester" value="<c:out value='${registration.semester}' />" placeholder="Ví dụ: HK1-2026" required>
                <c:if test="${not empty errors.semester}">
                    <span class="field-error"><c:out value="${errors.semester}" /></span>
                </c:if>
            </div>

            <div class="form-group">
                <label for="registrationDate">Ngày đăng ký</label>
                <input type="date" id="registrationDate" name="registrationDate"
                       value="<c:out value='${not empty registrationDateValue ? registrationDateValue : registration.registrationDate}' />" required>
                <c:if test="${not empty errors.registrationDate}">
                    <span class="field-error"><c:out value="${errors.registrationDate}" /></span>
                </c:if>
            </div>

            <div class="form-group">
                <label for="status">Trạng thái</label>
                <select id="status" name="status" required>
                    <option value="">-- Chọn trạng thái --</option>
                    <c:forEach var="item" items="${statuses}">
                        <c:choose>
                            <c:when test="${registration.status == item}">
                                <option value="<c:out value='${item}' />" selected><c:out value="${item}" /></option>
                            </c:when>
                            <c:otherwise>
                                <option value="<c:out value='${item}' />"><c:out value="${item}" /></option>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>
                </select>
                <c:if test="${not empty errors.status}">
                    <span class="field-error"><c:out value="${errors.status}" /></span>
                </c:if>
            </div>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">
                <c:out value="${mode == 'edit' ? 'Cập nhật' : 'Thêm đăng ký'}" />
            </button>
            <a class="btn btn-secondary" href="${pageContext.request.contextPath}/registrations">Hủy</a>
        </div>
    </form>
</div>
</body>
</html>
