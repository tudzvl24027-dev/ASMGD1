<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng Ký Thành Viên</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #f1f5f9;
        }
        .register-box {
            max-width: 460px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            background-color: #ffffff !important;
        }
        .form-label {
            color: #334155;
            font-weight: 700 !important;
        }
        .btn-submit {
            background-color: #198754 !important; /* Nút hoàn tất màu xanh lá đậm */
            color: white !important;
            font-weight: 700;
            padding: 10px;
            border: none;
            border-radius: 6px;
        }
        .btn-submit:hover {
            background-color: #157347 !important;
        }
    </style>
</head>
<body class="d-flex align-items-center" style="height: 100vh;">
    <div class="container card shadow-sm p-4 register-box">
        <h3 class="text-center fw-bold text-success mb-4 text-uppercase">Đăng Ký Tài Khoản</h3>
        
        <c:if test="${not empty message}">
            <div class="alert alert-info p-2 small text-center fw-bold mb-3">${message}</div>
        </c:if>

        <form action="register" method="POST">
            <div class="mb-3">
                <label class="form-label">Tên đăng nhập (ID)</label>
                <input type="text" name="username" class="form-control" placeholder="Tạo ID tài khoản..." required>
            </div>
            <div class="mb-3">
                <label class="form-label">Mật khẩu</label>
                <input type="password" name="password" class="form-control" placeholder="Tạo mật khẩu bảo mật..." required>
            </div>
            <div class="mb-3">
                <label class="form-label">Họ và tên</label>
                <input type="text" name="fullname" class="form-control" placeholder="Nhập họ và tên của bạn..." required>
            </div>
            <div class="mb-4">
                <label class="form-label">Địa chỉ Email</label>
                <input type="email" name="email" class="form-control" placeholder="example@gmail.com" required>
            </div>
            <button type="submit" class="btn btn-submit w-100">HOÀN TẤT ĐĂNG KÝ</button>
        </form>
        <div class="text-center mt-3">
            <a href="login" class="small text-decoration-none fw-bold text-primary">Đã có tài khoản? Quay lại Đăng nhập</a>
        </div>
    </div>
</body>
</html>