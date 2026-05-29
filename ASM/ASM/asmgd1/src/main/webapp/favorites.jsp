<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Yêu Thích Của Tôi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #f8f9fa;
        }
        .main-title {
            color: #1e293b !important;
            font-weight: 800;
            margin-bottom: 40px;
        }
        .video-card {
            background-color: #ffffff !important;
            border-radius: 10px !important;
            border: 1px solid #e2e8f0 !important;
            overflow: hidden;
        }
        .video-title {
            color: #1e293b !important;
            font-size: 1.1rem;
            font-weight: 700;
        }
        .btn-unlike {
            background-color: #dc3545 !important; /* Đổi nút Bỏ thích thành màu đỏ đậm đặc trưng */
            color: #ffffff !important;
            font-weight: 700;
            border: none;
        }
        .btn-unlike:hover {
            background-color: #bd2130 !important;
        }
        .btn-strong-share {
            background-color: #fd7e14 !important;
            color: #ffffff !important;
            font-weight: 700;
            border: none;
        }
    </style>
</head>
<body>

    <%@ include file="common/menu.jsp" %>

    <div class="container my-5">
        <h2 class="text-center text-uppercase main-title">Tiểu Phẩm Bạn Đã Thích</h2>
        
        <c:if test="${empty favoriteVideos}">
            <div class="alert alert-warning text-center fw-bold py-4 shadow-sm border-0">
                Bạn chưa bấm thích tiểu phẩm nào. Hãy quay lại <a href="home" class="alert-link text-primary">Trang chủ</a> để khám phá!
            </div>
        </c:if>

        <div class="row g-4">
            <c:forEach var="video" items="${favoriteVideos}">
                <div class="col-md-4">
                    <div class="card h-100 shadow-sm video-card">
                        <a href="detail?id=${video.id}">
                            <img src="${video.poster}" class="card-img-top" style="height: 200px; object-fit: cover;" alt="Hình đại diện">
                        </a>
                        <div class="card-body d-flex flex-column p-3">
                            <h5 class="card-title video-title mb-2">${video.title}</h5>
                            <p class="text-muted small mb-3">👁 ${video.views} lượt xem</p>
                            <div class="mt-auto d-flex justify-content-between gap-2">
                                <a href="favorites?action=unlike&id=${video.id}" class="btn btn-unlike btn-sm flex-grow-1 py-2 text-center">💔 Bỏ thích</a>
                                <a href="share?id=${video.id}" class="btn btn-strong-share btn-sm flex-grow-1 py-2 text-center">🔗 Chia sẻ</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 