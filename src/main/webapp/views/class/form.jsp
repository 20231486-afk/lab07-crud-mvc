<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${action == 'new' ? 'Thêm mới' : 'Chỉnh sửa'} Lớp học</title>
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
                        <h3>${action == 'new' ? '➕ Thêm mới Lớp học' : '✏️ Chỉnh sửa Lớp học'}</h3>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/admin/class" method="post">
                            <input type="hidden" name="action" value="save">

                            <div class="mb-3">
                                <label for="maLop" class="form-label">Mã lớp</label>
                                <input type="text" class="form-control" id="maLop" name="maLop"
                                       value="${lopHoc.maLop}" ${action == 'edit' ? 'readonly' : 'required'}>
                                <c:if test="${action == 'edit'}">
                                    <small class="text-muted">Mã lớp không thể thay đổi</small>
                                </c:if>
                            </div>

                            <div class="mb-3">
                                <label for="tenLop" class="form-label">Tên lớp</label>
                                <input type="text" class="form-control" id="tenLop" name="tenLop"
                                       value="${lopHoc.tenLop}" required>
                            </div>

                            <div class="mb-3">
                                <label for="coVanHocTap" class="form-label">Cố vấn học tập</label>
                                <input type="text" class="form-control" id="coVanHocTap" name="coVanHocTap"
                                       value="${lopHoc.coVanHocTap}" required>
                            </div>

                            <div class="mb-3">
                                <label for="soLuongSinhVien" class="form-label">Số lượng sinh viên</label>
                                <input type="number" class="form-control" id="soLuongSinhVien" name="soLuongSinhVien"
                                       value="${lopHoc.soLuongSinhVien}" required min="0">
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/admin/class?action=list"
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