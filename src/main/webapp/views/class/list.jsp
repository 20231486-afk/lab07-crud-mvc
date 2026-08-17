<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách Lớp học</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">🏫 Hệ thống Quản lý</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/">🏠 Trang chủ</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/class?action=list">🏫 Lớp học</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <span class="nav-link text-success">👤 ${sessionScope.username}</span>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link btn btn-danger text-white" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h1>🏫 Danh sách Lớp học</h1>
            <a href="${pageContext.request.contextPath}/admin/class?action=new" class="btn btn-primary">
                ➕ Thêm lớp học
            </a>
        </div>

        <!-- Search Form -->
        <form action="${pageContext.request.contextPath}/admin/class" method="get" class="mb-4">
            <input type="hidden" name="action" value="search">
            <div class="input-group">
                <input type="text" name="keyword" class="form-control" placeholder="Tìm kiếm theo mã hoặc tên lớp..."
                       value="${param.keyword}">
                <button type="submit" class="btn btn-outline-secondary">🔍 Tìm kiếm</button>
                <a href="${pageContext.request.contextPath}/admin/class?action=list" class="btn btn-outline-secondary">Xóa tìm kiếm</a>
            </div>
        </form>

        <!-- Results -->
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Mã lớp</th>
                        <th>Tên lớp</th>
                        <th>Cố vấn học tập</th>
                        <th>Số lượng SV</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="lop" items="${lopHocs}">
                        <tr>
                            <td>${lop.maLop}</td>
                            <td>${lop.tenLop}</td>
                            <td>${lop.coVanHocTap}</td>
                            <td>${lop.soLuongSinhVien}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/class?action=edit&maLop=${lop.maLop}"
                                   class="btn btn-sm btn-warning">✏️ Sửa</a>
                                <a href="${pageContext.request.contextPath}/admin/class?action=delete&maLop=${lop.maLop}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('Bạn có chắc muốn xóa lớp học này?')">🗑️ Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <c:if test="${empty lopHocs}">
            <div class="alert alert-info">Không có lớp học nào.</div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>