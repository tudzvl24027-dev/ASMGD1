<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    .custom-navbar {
        font-family: system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
        background-color: #ffffff !important; /* Đổi sang nền trắng tinh */
        padding: 14px 0;
        border-bottom: 3px solid #0d6efd; /* Đường viền xanh dương tạo điểm nhấn nhấn mạnh */
    }
    .navbar-brand {
        font-size: 1.4rem;
        font-weight: 800;
        color: #0d6efd !important; /* Thương hiệu màu xanh nổi bật */
        letter-spacing: 0.5px;
    }
    .custom-navbar .nav-link {
        font-size: 1rem;
        font-weight: 700;
        color: #334155 !important; /* Chữ màu xám đen đậm, nhìn cực rõ */
        padding: 8px 16px !important;
        border-radius: 6px;
        transition: all 0.2s ease;
    }
    .custom-navbar .nav-link:hover {
        color: #0d6efd !important;
        background-color: #f1f5f9; /* Nền xám nhẹ khi chỉ chuột vào */
    }
    /* Cấu hình các nút bên góc phải */
    .btn-nav-login {
        border: 2px solid #0d6efd !important;
        color: #0d6efd !important;
        font-weight: 700;
        padding: 6px 18px;
    }
    .btn-nav-login:hover {
        background-color: #0d6efd !important;
        color: #ffffff !important;
    }
    .btn-nav-register {
        background-color: #dc3545 !important;
        border: 2px solid #dc3545 !important;
        color: #ffffff !important;
        font-weight: 700;
        padding: 6px 18px;
    }
    .btn-nav-register:hover {
        background-color: #bd2130 !important;
        border-color: #bd2130 !important;
    }
    .user-welcome-text {
        font-size: 1rem;
        font-weight: 600;
        color: #1e293b;
    }
</style>

<nav class="navbar navbar-expand-lg navbar-light custom-navbar shadow-sm">
    <div class="container">
        <a class="navbar-brand text-uppercase" href="home">OE GIẢI TRÍ</a>
        
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-3">
                <li class="nav-item">
                    <a class="nav-link text-uppercase" href="favorites">DANH SÁCH YÊU THÍCH</a>
                </li>
            </ul>
            
            <div class="d-flex align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <span class="user-welcome-text me-3">
                            Xin chào, <span class="text-primary fw-bold">${sessionScope.currentUser.fullname}</span>!
                        </span>
                        <a href="logout" class="btn btn-nav-login btn-sm rounded-2">Đăng xuất</a>
                    </c:when>
                    <c:otherwise>
                        <a href="login" class="btn btn-nav-login btn-sm me-2 rounded-2">Đăng nhập</a>
                        <a href="register" class="btn btn-nav-register btn-sm rounded-2">Đăng ký</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>