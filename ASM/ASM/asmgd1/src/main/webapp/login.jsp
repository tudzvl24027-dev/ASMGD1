<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng Nhập Hệ Thống</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #f1f5f9; /* Nền xám nhạt nhẹ nhàng */
        }
        .login-box {
            max-width: 420px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            background-color: #ffffff !important;
        }
        .form-label {
            color: #334155;
            font-weight: 700 !important; /* Làm chữ nhãn ô nhập đậm lên */
        }
        .btn-submit {
            background-color: #0d6efd !important;
            color: white !important;
            font-weight: 700;
            padding: 10px;
            border-radius: 6px;
            border: none;
        }
        .btn-submit:hover {
            background-color: #0b5ed7 !important;
        }
    </style>
</head>
<body class="d-flex align-items-center" style="height: 100vh;">
    <div class="container card shadow-sm p-4 login-box">
        <h3 class="text-center fw-bold text-primary mb-4 text-uppercase">Đăng Nhập</h3>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger p-2 small text-center fw-bold mb-3">${error}</div>
        </c:if>

        <form action="login" method="POST">
            <div class="mb-3">
                <label class="form-label">Tên đăng nhập (ID)</label>
                <input type="text" name=\"username\" class="form-control" placeholder="Nhập mã sinh viên/ID..." required>
            </div>
            <div class="mb-3">
                <label class="form-label">Mật khẩu</label>
                <input type="password" name="password" class="form-control" placeholder="Nhập mật khẩu..." required>
            </div>
            <div class="mb-3 form-check">
                <input type="checkbox" name="remember" class="form-check-input" id="rem">
                <label class="form-check-label small fw-semibold text-secondary" for="rem">Ghi nhớ tài khoản?</label>
            </div>
            <button type="submit" class="btn btn-submit w-100">ĐĂNG NHẬP NGAY</button>
        </form>
        <div class="text-center mt-3">
            <a href="register" class="small text-decoration-none fw-bold text-success">Chưa có tài khoản? Đăng ký tại đây</a>
        </div>
    </div>
</body>
</html>