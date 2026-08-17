<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${action == 'new' ? 'Nhập điểm' : 'Chỉnh sửa điểm'}</title>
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
                        <h3>${action == 'new' ? '➕ Nhập điểm mới' : '✏️ Chỉnh sửa điểm'}</h3>
                    </div>
                    <div class="card-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">${error}</div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/admin/grade" method="post">
                            <input type="hidden" name="action" value="save">

                            <div class="mb-3">
                                <label for="maSV" class="form-label">Mã sinh viên</label>
                                <input type="text" class="form-control" id="maSV" name="maSV"
                                       value="${diem.maSV}" ${action == 'edit' ? 'readonly' : 'required'}>
                                <c:if test="${action == 'edit'}">
                                    <small class="text-muted">Mã sinh viên không thể thay đổi</small>
                                </c:if>
                            </div>

                            <div class="mb-3">
                                <label for="hoTen" class="form-label">Họ và tên</label>
                                <input type="text" class="form-control" id="hoTen" name="hoTen"
                                       value="${diem.hoTen}" required>
                            </div>

                            <div class="mb-3">
                                <label for="diemChuyenCan" class="form-label">Điểm chuyên cần (0-10)</label>
                                <input type="number" step="0.1" class="form-control" id="diemChuyenCan" name="diemChuyenCan"
                                       value="${diem.diemChuyenCan}" required min="0" max="10">
                            </div>

                            <div class="mb-3">
                                <label for="diemGiuaKy" class="form-label">Điểm giữa kỳ (0-10)</label>
                                <input type="number" step="0.1" class="form-control" id="diemGiuaKy" name="diemGiuaKy"
                                       value="${diem.diemGiuaKy}" required min="0" max="10">
                            </div>

                            <div class="mb-3">
                                <label for="diemCuoiKy" class="form-label">Điểm cuối kỳ (0-10)</label>
                                <input type="number" step="0.1" class="form-control" id="diemCuoiKy" name="diemCuoiKy"
                                       value="${diem.diemCuoiKy}" required min="0" max="10">
                            </div>

                            <c:if test="${action == 'edit'}">
                                <div class="alert alert-info">
                                    <strong>Điểm tổng kết:</strong> ${String.format("%.2f", diem.diemTongKet)} -
                                    <strong>Xếp loại:</strong> ${diem.xepLoai}
                                </div>
                            </c:if>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/admin/grade?action=list"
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