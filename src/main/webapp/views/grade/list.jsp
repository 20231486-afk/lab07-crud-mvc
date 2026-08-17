<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý Điểm Sinh viên</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .grade-A { background-color: #d4edda; }
        .grade-B { background-color: #d1ecf1; }
        .grade-C { background-color: #fff3cd; }
        .grade-D { background-color: #f8d7da; }
        .grade-F { background-color: #f5c6cb; }
    </style>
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
                        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/grade?action=list">📊 Điểm</a>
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
            <h1>📊 Quản lý Điểm Sinh viên</h1>
            <a href="${pageContext.request.contextPath}/admin/grade?action=new" class="btn btn-primary">
                ➕ Nhập điểm
            </a>
        </div>

        <!-- Results -->
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Mã SV</th>
                        <th>Họ và tên</th>
                        <th>Chuyên cần</th>
                        <th>Giữa kỳ</th>
                        <th>Cuối kỳ</th>
                        <th>Tổng kết</th>
                        <th>Xếp loại</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="diem" items="${diems}">
                        <tr class="grade-${diem.xepLoai}">
                            <td>${diem.maSV}</td>
                            <td>${diem.hoTen}</td>
                            <td>${diem.diemChuyenCan}</td>
                            <td>${diem.diemGiuaKy}</td>
                            <td>${diem.diemCuoiKy}</td>
                            <td><strong>${String.format("%.2f", diem.diemTongKet)}</strong></td>
                            <td>
                                <span class="badge bg-${diem.xepLoai == 'A' ? 'success' :
                                                      diem.xepLoai == 'B' ? 'info' :
                                                      diem.xepLoai == 'C' ? 'warning' :
                                                      diem.xepLoai == 'D' ? 'danger' : 'dark'}">
                                    ${diem.xepLoai}
                                </span>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/grade?action=edit&maSV=${diem.maSV}"
                                   class="btn btn-sm btn-warning">✏️ Sửa</a>
                                <a href="${pageContext.request.contextPath}/admin/grade?action=delete&maSV=${diem.maSV}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('Bạn có chắc muốn xóa điểm này?')">🗑️ Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <c:if test="${empty diems}">
            <div class="alert alert-info">Không có dữ liệu điểm nào.</div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>