<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${action == 'new' ? 'Thêm mới' : 'Chỉnh sửa'} Sản phẩm</title>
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
                        <h3>${action == 'new' ? '➕ Thêm mới Sản phẩm' : '✏️ Chỉnh sửa Sản phẩm'}</h3>
                    </div>
                    <div class="card-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">${error}</div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/admin/product" method="post">
                            <input type="hidden" name="action" value="save">

                            <div class="mb-3">
                                <label for="maSanPham" class="form-label">Mã sản phẩm</label>
                                <input type="text" class="form-control" id="maSanPham" name="maSanPham"
                                       value="${product.maSanPham}" ${action == 'edit' ? 'readonly' : 'required'}>
                                <c:if test="${action == 'edit'}">
                                    <small class="text-muted">Mã sản phẩm không thể thay đổi</small>
                                </c:if>
                            </div>

                            <div class="mb-3">
                                <label for="tenSanPham" class="form-label">Tên sản phẩm</label>
                                <input type="text" class="form-control" id="tenSanPham" name="tenSanPham"
                                       value="${product.tenSanPham}" required>
                            </div>

                            <div class="mb-3">
                                <label for="moTa" class="form-label">Mô tả</label>
                                <textarea class="form-control" id="moTa" name="moTa" rows="3">${product.moTa}</textarea>
                            </div>

                            <div class="mb-3">
                                <label for="gia" class="form-label">Giá (VNĐ)</label>
                                <input type="number" step="0.01" class="form-control" id="gia" name="gia"
                                       value="${product.gia}" required min="0.01">
                                <small class="text-muted">Giá phải lớn hơn 0</small>
                            </div>

                            <div class="mb-3">
                                <label for="soLuong" class="form-label">Số lượng</label>
                                <input type="number" class="form-control" id="soLuong" name="soLuong"
                                       value="${product.soLuong}" required min="0">
                                <small class="text-muted">Số lượng phải lớn hơn hoặc bằng 0</small>
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/admin/product?action=list"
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