<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách Sản phẩm</title>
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
                        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/product?action=list">🛍️ Sản phẩm</a>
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
            <h1>🛍️ Danh sách Sản phẩm</h1>
            <a href="${pageContext.request.contextPath}/admin/product?action=new" class="btn btn-primary">
                ➕ Thêm sản phẩm
            </a>
        </div>

        <!-- Search Form -->
        <form action="${pageContext.request.contextPath}/admin/product" method="get" class="mb-4">
            <input type="hidden" name="action" value="search">
            <div class="input-group">
                <input type="text" name="keyword" class="form-control" placeholder="Tìm kiếm theo tên hoặc mô tả..."
                       value="${param.keyword}">
                <button type="submit" class="btn btn-outline-secondary">🔍 Tìm kiếm</button>
                <a href="${pageContext.request.contextPath}/admin/product?action=list" class="btn btn-outline-secondary">Xóa tìm kiếm</a>
            </div>
        </form>

        <!-- Results -->
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Mã SP</th>
                        <th>Tên sản phẩm</th>
                        <th>Mô tả</th>
                        <th>Giá (VNĐ)</th>
                        <th>Số lượng</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td>${product.maSanPham}</td>
                            <td>${product.tenSanPham}</td>
                            <td>${product.moTa}</td>
                            <td>${String.format("%,.0f", product.gia)}</td>
                            <td>${product.soLuong}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/product?action=edit&maSanPham=${product.maSanPham}"
                                   class="btn btn-sm btn-warning">✏️ Sửa</a>
                                <a href="${pageContext.request.contextPath}/admin/product?action=delete&maSanPham=${product.maSanPham}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?')">🗑️ Xóa</a>
                                <a href="${pageContext.request.contextPath}/cart?action=add&maSanPham=${product.maSanPham}"
                                   class="btn btn-sm btn-success">🛒 Thêm vào giỏ</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <c:if test="${empty products}">
            <div class="alert alert-info">Không có sản phẩm nào.</div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>