<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${action == 'new' ? 'Thêm mới' : 'Chỉnh sửa'} Sinh viên</title>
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
                        <h3>${action == 'new' ? '➕ Thêm mới Sinh viên' : '✏️ Chỉnh sửa Sinh viên'}</h3>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/sinhvien" method="post">
                            <input type="hidden" name="action" value="save">

                            <div class="mb-3">
                                <label for="maSV" class="form-label">Mã sinh viên</label>
                                <input type="text" class="form-control" id="maSV" name="maSV"
                                       value="${sinhVien.maSV}" ${action == 'edit' ? 'readonly' : 'required'}>
                                <c:if test="${action == 'edit'}">
                                    <small class="text-muted">Mã sinh viên không thể thay đổi</small>
                                </c:if>
                            </div>

                            <div class="mb-3">
                                <label for="hoTen" class="form-label">Họ và tên</label>
                                <input type="text" class="form-control" id="hoTen" name="hoTen"
                                       value="${sinhVien.hoTen}" required>
                            </div>

                            <div class="mb-3">
                                <label for="email" class="form-label">Email</label>
                                <input type="email" class="form-control" id="email" name="email"
                                       value="${sinhVien.email}" required>
                            </div>

                            <div class="mb-3">
                                <label for="soDienThoai" class="form-label">Số điện thoại</label>
                                <input type="text" class="form-control" id="soDienThoai" name="soDienThoai"
                                       value="${sinhVien.soDienThoai}">
                            </div>

                            <div class="mb-3">
                                <label for="diaChi" class="form-label">Địa chỉ</label>
                                <input type="text" class="form-control" id="diaChi" name="diaChi"
                                       value="${sinhVien.diaChi}">
                            </div>

                            <div class="mb-3">
                                <label for="maLop" class="form-label">Mã lớp</label>
                                <input type="text" class="form-control" id="maLop" name="maLop"
                                       value="${sinhVien.maLop}" required>
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/sinhvien?action=list"
                                   class="btn btn-secondary me-md-2">Hủy</a>
                                <button type="submit" class="btn btn-primary">Lưu</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>