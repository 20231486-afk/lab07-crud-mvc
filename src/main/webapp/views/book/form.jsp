<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${action == 'new' ? 'Thêm mới' : 'Chỉnh sửa'} Sách</title>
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
                        <h3>${action == 'new' ? '➕ Thêm mới Sách' : '✏️ Chỉnh sửa Sách'}</h3>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/admin/book" method="post">
                            <input type="hidden" name="action" value="save">

                            <div class="mb-3">
                                <label for="maSach" class="form-label">Mã sách</label>
                                <input type="text" class="form-control" id="maSach" name="maSach"
                                       value="${book.maSach}" ${action == 'edit' ? 'readonly' : 'required'}>
                                <c:if test="${action == 'edit'}">
                                    <small class="text-muted">Mã sách không thể thay đổi</small>
                                </c:if>
                            </div>

                            <div class="mb-3">
                                <label for="tenSach" class="form-label">Tên sách</label>
                                <input type="text" class="form-control" id="tenSach" name="tenSach"
                                       value="${book.tenSach}" required>
                            </div>

                            <div class="mb-3">
                                <label for="tacGia" class="form-label">Tác giả</label>
                                <input type="text" class="form-control" id="tacGia" name="tacGia"
                                       value="${book.tacGia}" required>
                            </div>

                            <div class="mb-3">
                                <label for="nhaXuatBan" class="form-label">Nhà xuất bản</label>
                                <input type="text" class="form-control" id="nhaXuatBan" name="nhaXuatBan"
                                       value="${book.nhaXuatBan}" required>
                            </div>

                            <div class="mb-3">
                                <label for="namXuatBan" class="form-label">Năm xuất bản</label>
                                <input type="number" class="form-control" id="namXuatBan" name="namXuatBan"
                                       value="${book.namXuatBan}" required min="1900" max="2024">
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/admin/book?action=list"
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