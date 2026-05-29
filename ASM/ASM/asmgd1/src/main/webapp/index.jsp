<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ - Hệ Thống Giải Trí OE</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #f8f9fa; /* Nền xám trắng nhạt rất dịu mắt */
        }
        .main-title {
            color: #1e293b !important; /* Tiêu đề màu tối đậm nét cực rõ */
            font-weight: 800;
            margin-bottom: 40px;
        }
        .video-card {
            background-color: #ffffff !important; /* Nền card trắng tinh */
            border-radius: 10px !important;
            border: 1px solid #e2e8f0 !important; /* Viền mỏng màu xám để phân biệt khối */
            overflow: hidden;
            transition: transform 0.2s ease;
        }
        .video-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.05) !important;
        }
        .video-title {
            color: #1e293b !important; /* Tên phim chữ đậm đen rõ ràng */
            font-size: 1.1rem;
            font-weight: 700;
            line-height: 1.4;
            height: 3rem;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .view-count {
            color: #64748b !important;
            font-size: 0.9rem;
            font-weight: 600;
        }
        
        /* Cải tiến các nút bấm sang màu nguyên bản có độ tương phản mạnh */
        .btn-strong-like {
            background-color: #0d6efd !important; /* Màu xanh dương đậm */
            color: #ffffff !important;
            font-weight: 700;
            border: none;
            padding: 8px 12px;
            border-radius: 6px;
        }
        .btn-strong-like:hover {
            background-color: #0b5ed7 !important;
        }
        
        .btn-strong-share {
            background-color: #fd7e14 !important; /* Màu cam ấm rực rỡ */
            color: #ffffff !important; /* Chữ trắng rõ ràng trên nền cam */
            font-weight: 700;
            border: none;
            padding: 8px 12px;
            border-radius: 6px;
        }
        .btn-strong-share:hover {
            background-color: #e66a08 !important;
        }
        
        .custom-pagination .page-link {
            background-color: #ffffff;
            border: 1px solid #cbd5e1;
            color: #0d6efd;
            padding: 10px 18px;
            font-weight: 700;
        }
        .custom-pagination .page-link:hover {
            background-color: #0d6efd;
            color: #ffffff;
        }
    </style>
</head>
<body>

    <%@ include file="common/menu.jsp" %>

    <div class="container my-5">
        <h2 class="text-center text-uppercase main-title">Tiểu Phẩm Hài Đặc Sắc</h2>
        
        <div class="row g-4">
            <c:forEach var="video" items="${videos}">
                <div class="col-sm-6 col-md-4">
                    <div class="card h-100 shadow-sm video-card">
                        
                        <a href="https://www.youtube.com/watch?v=${video.id}" target="_blank">
                            <img src="${video.poster}" class="card-img-top" style="height: 200px; object-fit: cover;"
                                 onerror="this.src='https://picsum.photos/300/180?random=100';" alt="Hình đại diện">
                        </a>
                        
                        <div class="card-body d-flex flex-column p-3">
                            <h5 class="card-title video-title mb-2">${video.title}</h5>
                            <p class="view-count mb-3">👁 ${video.views} lượt xem</p>
                            
                            <div class="mt-auto d-flex justify-content-between gap-2">
                                <a href="like?id=${video.id}" class="btn btn-strong-like btn-sm flex-grow-1 text-center">👍 Thích</a>
                                <a href="share?id=${video.id}" class="btn btn-strong-share btn-sm flex-grow-1 text-center">🔗 Chia sẻ</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <div class="d-flex justify-content-center mt-5">
            <nav>
                <ul class="pagination custom-pagination">
                    <li class="page-item"><a class="page-link rounded-start me-1" href="#">|&lt;</a></li>
                    <li class="page-item"><a class="page-link me-1" href="#">&lt;&lt;</a></li>
                    <li class="page-item"><a class="page-link me-1" href="#">&gt;&gt;</a></li>
                    <li class="page-item"><a class="page-link rounded-end" href="#">&gt;|</a></li>
                </ul>
            </nav>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>