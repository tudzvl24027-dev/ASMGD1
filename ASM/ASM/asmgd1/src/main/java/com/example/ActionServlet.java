package com.example;

import com.example.dao.UserDao;
import com.example.entity.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/like", "/share"})
public class ActionServlet extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Ép kiểu mã hóa chống lỗi font chữ tiếng Việt
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // 1. Kiểm tra bảo mật theo yêu cầu đề bài (Bắt buộc đăng nhập trước khi tương tác)
        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            // Nếu chưa đăng nhập -> Đẩy về trang đăng nhập và báo lỗi bằng tiếng Việt công ty OE
            request.setAttribute("error", "Hệ thống bảo mật: Vui lòng đăng nhập tài khoản trước khi thực hiện chức năng Thích hoặc Chia sẻ!");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        String uri = request.getRequestURI();
        String videoId = request.getParameter("id");

        if (videoId != null) {
            if (uri.contains("like")) {
                // Thực hiện ghi nhận mã tiểu phẩm yêu thích vào cơ sở dữ liệu thật
                userDao.likeVideo(currentUser.getId(), videoId);
                
                // Sau khi thêm thành công, chuyển hướng người dùng thẳng sang trang danh sách yêu thích
                response.sendRedirect("favorites");
                return;
            } else if (uri.contains("share")) {
                // Chức năng chia sẻ (Giai đoạn 1 điều hướng tạm về trang chủ)
                response.sendRedirect("home");
                return;
            }
        }
        
        response.sendRedirect("home");
    }
}