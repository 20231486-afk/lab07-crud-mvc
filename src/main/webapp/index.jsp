<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang chủ - Hệ thống Quản lý</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .welcome-banner {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
            border-radius: 10px;
            margin-bottom: 40px;
        }
        .card-module {
            transition: transform 0.3s;
            cursor: pointer;
        }
        .card-module:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }
        .module-icon {
            font-size: 48px;
            margin-bottom: 15px;
            color: #667eea;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">🏫 Hệ thống Quản lý</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/">🏠 Trang chủ</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/sinhvien?action=list">👨‍🎓 Sinh viên</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/book?action=list">📚 Sách</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/product?action=list">🛍️ Sản phẩm</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/class?action=list">🏫 Lớp học</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/grade?action=list">📊 Điểm</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/cart">🛒 Giỏ hàng</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <c:choose>
                        <c:when test="${not empty sessionScope.username}">
                            <li class="nav-item">
                                <span class="nav-link text-success">👤 ${sessionScope.username}</span>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link btn btn-danger text-white" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item">
                                <a class="nav-link btn btn-primary text-white" href="${pageContext.request.contextPath}/login">Đăng nhập</a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="welcome-banner text-center">
            <h1 class="display-4">Chào mừng đến với Hệ thống Quản lý</h1>
            <p class="lead">Quản lý sinh viên, sách, sản phẩm và nhiều hơn nữa</p>
            <c:if test="${empty sessionScope.username}">
                <a href="${pageContext.request.contextPath}/login" class="btn btn-light btn-lg">Đăng nhập để bắt đầu</a>
            </c:if>
        </div>

        <div class="row row-cols-1 row-cols-md-3 g-4">
            <div class="col">
                <div class="card card-module h-100" onclick="window.location='${pageContext.request.contextPath}/sinhvien?action=list'">
                    <div class="card-body text-center">
                        <div class="module-icon">👨‍🎓</div>
                        <h5 class="card-title">Quản lý Sinh viên</h5>
                        <p class="card-text">Thêm, sửa, xóa và tìm kiếm sinh viên</p>
                    </div>
                </div>
            </div>
            <div class="col">
                <div class="card card-module h-100" onclick="window.location='${pageContext.request.contextPath}/admin/book?action=list'">
                    <div class="card-body text-center">
                        <div class="module-icon">📚</div>
                        <h5 class="card-title">Quản lý Sách</h5>
                        <p class="card-text">Quản lý thông tin sách, tác giả, nhà xuất bản</p>
                    </div>
                </div>
            </div>
            <div class="col">
                <div class="card card-module h-100" onclick="window.location='${pageContext.request.contextPath}/admin/product?action=list'">
                    <div class="card-body text-center">
                        <div class="module-icon">🛍️</div>
                        <h5 class="card-title">Quản lý Sản phẩm</h5>
                        <p class="card-text">Quản lý sản phẩm, giá cả, số lượng tồn kho</p>
                    </div>
                </div>
            </div>
            <div class="col">
                <div class="card card-module h-100" onclick="window.location='${pageContext.request.contextPath}/admin/class?action=list'">
                    <div class="card-body text-center">
                        <div class="module-icon">🏫</div>
                        <h5 class="card-title">Quản lý Lớp học</h5>
                        <p class="card-text">Quản lý lớp học và cố vấn học tập</p>
                    </div>
                </div>
            </div>
            <div class="col">
                <div class="card card-module h-100" onclick="window.location='${pageContext.request.contextPath}/admin/grade?action=list'">
                    <div class="card-body text-center">
                        <div class="module-icon">📊</div>
                        <h5 class="card-title">Quản lý Điểm</h5>
                        <p class="card-text">Nhập điểm và xếp loại sinh viên</p>
                    </div>
                </div>
            </div>
            <div class="col">
                <div class="card card-module h-100" onclick="window.location='${pageContext.request.contextPath}/cart'">
                    <div class="card-body text-center">
                        <div class="module-icon">🛒</div>
                        <h5 class="card-title">Giỏ hàng</h5>
                        <p class="card-text">Quản lý giỏ hàng và thanh toán</p>
                    </div>
                </div>
            </div>
        </div>

        <footer class="mt-5 text-center text-muted">
            <hr>
            <p>&copy; 2024 Hệ thống Quản lý. Built with ❤️ using Java Servlet &amp; JSP</p>
        </footer>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>