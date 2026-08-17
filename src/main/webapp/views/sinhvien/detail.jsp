<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết Sinh viên</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">🏫 Hệ thống Quản lý</a>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        <h3>📋 Chi tiết Sinh viên</h3>
                    </div>
                    <div class="card-body">
                        <table class="table table-bordered">
                            <tr>
                                <th style="width: 30%">Mã sinh viên</th>
                                <td>${sinhVien.maSV}</td>
                            </tr>
                            <tr>
                                <th>Họ và tên</th>
                                <td>${sinhVien.hoTen}</td>
                            </tr>
                            <tr>
                                <th>Email</th>
                                <td>${sinhVien.email}</td>
                            </tr>
                            <tr>
                                <th>Số điện thoại</th>
                                <td>${sinhVien.soDienThoai}</td>
                            </tr>
                            <tr>
                                <th>Địa chỉ</th>
                                <td>${sinhVien.diaChi}</td>
                            </tr>
                            <tr>
                                <th>Mã lớp</th>
                                <td>${sinhVien.maLop}</td>
                            </tr>
                        </table>

                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="${pageContext.request.contextPath}/sinhvien?action=list"
                               class="btn btn-secondary me-md-2">Quay lại</a>
                            <a href="${pageContext.request.contextPath}/sinhvien?action=edit&maSV=${sinhVien.maSV}"
                               class="btn btn-warning">✏️ Sửa</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>