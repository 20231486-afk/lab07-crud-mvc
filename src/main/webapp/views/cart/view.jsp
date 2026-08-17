<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Giỏ hàng</title>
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
                        <a class="nav-link active" href="${pageContext.request.contextPath}/cart">🛒 Giỏ hàng</a>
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
        <h1>🛒 Giỏ hàng của bạn</h1>

        <c:if test="${not empty message}">
            <div class="alert alert-success">${message}</div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Mã SP</th>
                        <th>Tên sản phẩm</th>
                        <th>Giá</th>
                        <th>Số lượng</th>
                        <th>Thành tiền</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${cartItems}">
                        <tr>
                            <td>${item.product.maSanPham}</td>
                            <td>${item.product.tenSanPham}</td>
                            <td>${String.format("%,.0f", item.product.gia)}</td>
                            <td>
                                <form action="${pageContext.request.contextPath}/cart" method="post" class="d-flex">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="maSanPham" value="${item.product.maSanPham}">
                                    <input type="number" name="quantity" value="${item.quantity}"
                                           min="1" class="form-control form-control-sm" style="width: 70px;">
                                    <button type="submit" class="btn btn-sm btn-outline-primary ms-1">Cập nhật</button>
                                </form>
                            </td>
                            <td><strong>${String.format("%,.0f", item.total)}</strong></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/cart?action=remove&maSanPham=${item.product.maSanPham}"
                                   class="btn btn-sm btn-danger">🗑️ Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
                <tfoot>
                    <tr class="table-dark">
                        <th colspan="4" class="text-end">Tổng cộng:</th>
                        <th><strong>${String.format("%,.0f", total)} VNĐ</strong></th>
                        <th>
                            <a href="${pageContext.request.contextPath}/cart?action=clear"
                               class="btn btn-sm btn-danger"
                               onclick="return confirm('Bạn có chắc muốn xóa toàn bộ giỏ hàng?')">🗑️ Xóa hết</a>
                        </th>
                    </tr>
                </tfoot>
            </table>
        </div>

        <c:if test="${empty cartItems}">
            <div class="alert alert-info text-center">
                <h4>🛒 Giỏ hàng của bạn đang trống</h4>
                <a href="${pageContext.request.contextPath}/admin/product?action=list" class="btn btn-primary">
                    Quay lại mua sắm
                </a>
            </div>
        </c:if>

        <div class="d-flex justify-content-between mt-3">
            <a href="${pageContext.request.contextPath}/admin/product?action=list" class="btn btn-secondary">
                ⬅️ Tiếp tục mua sắm
            </a>
            <c:if test="${not empty cartItems}">
                <button class="btn btn-success" onclick="alert('Chức năng thanh toán đang được phát triển!')">
                    💳 Thanh toán
                </button>
            </c:if>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>