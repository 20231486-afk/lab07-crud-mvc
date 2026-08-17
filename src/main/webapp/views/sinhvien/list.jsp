<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách Sinh viên</title>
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
                        <a class="nav-link active" href="${pageContext.request.contextPath}/sinhvien?action=list">👨‍🎓 Sinh viên</a>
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
            <h1>👨‍🎓 Danh sách Sinh viên</h1>
            <a href="${pageContext.request.contextPath}/sinhvien?action=new" class="btn btn-primary">
                ➕ Thêm sinh viên
            </a>
        </div>

        <!-- Search Form -->
        <form action="${pageContext.request.contextPath}/sinhvien" method="get" class="mb-4">
            <input type="hidden" name="action" value="list">
            <div class="input-group">
                <input type="text" name="keyword" class="form-control" placeholder="Tìm kiếm theo tên hoặc mã SV..."
                       value="${param.keyword}">
                <button type="submit" class="btn btn-outline-secondary">🔍 Tìm kiếm</button>
                <a href="${pageContext.request.contextPath}/sinhvien?action=list" class="btn btn-outline-secondary">Xóa tìm kiếm</a>
            </div>
        </form>

        <!-- Results -->
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Mã SV</th>
                        <th>Họ và tên</th>
                        <th>Email</th>
                        <th>Số điện thoại</th>
                        <th>Địa chỉ</th>
                        <th>Mã lớp</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="sv" items="${sinhViens}">
                        <tr>
                            <td>${sv.maSV}</td>
                            <td>${sv.hoTen}</td>
                            <td>${sv.email}</td>
                            <td>${sv.soDienThoai}</td>
                            <td>${sv.diaChi}</td>
                            <td>${sv.maLop}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/sinhvien?action=detail&maSV=${sv.maSV}"
                                   class="btn btn-sm btn-info">📋 Chi tiết</a>
                                <a href="${pageContext.request.contextPath}/sinhvien?action=edit&maSV=${sv.maSV}"
                                   class="btn btn-sm btn-warning">✏️ Sửa</a>
                                <a href="${pageContext.request.contextPath}/sinhvien?action=delete&maSV=${sv.maSV}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('Bạn có chắc muốn xóa sinh viên này?')">🗑️ Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <c:if test="${empty sinhViens}">
            <div class="alert alert-info">Không có sinh viên nào.</div>
        </c:if>

        <!-- Pagination -->
        <nav aria-label="Page navigation">
            <ul class="pagination justify-content-center">
                <c:if test="${currentPage > 1}">
                    <li class="page-item">
                        <a class="page-link" href="${pageContext.request.contextPath}/sinhvien?action=list&page=${currentPage - 1}">Trang trước</a>
                    </li>
                </c:if>

                <c:forEach begin="1" end="${totalPages}" var="i">
                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/sinhvien?action=list&page=${i}">${i}</a>
                    </li>
                </c:forEach>

                <c:if test="${currentPage < totalPages}">
                    <li class="page-item">
                        <a class="page-link" href="${pageContext.request.contextPath}/sinhvien?action=list&page=${currentPage + 1}">Trang sau</a>
                    </li>
                </c:if>
            </ul>
        </nav>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>