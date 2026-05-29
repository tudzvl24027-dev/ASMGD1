package com.example;

import com.example.dao.UserDao;
import com.example.entity.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/login", "/logout"})
public class LoginServlet extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String uri = request.getRequestURI();
        if (uri.contains("logout")) {
            // Đăng xuất: xóa tài khoản khỏi session và chuyển hướng ngay về trang chủ
            request.getSession().removeAttribute("currentUser");
            response.sendRedirect("home");
            return;
        }
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Ép mã hóa UTF-8 chống lỗi font chữ tiếng Việt khi lấy tham số dữ liệu
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String id = request.getParameter("username");
        String pass = request.getParameter("password");

        User user = userDao.checkLogin(id, pass);
        if (user != null) {
            // Đăng nhập thành công -> lưu vào session hệ thống -> nhảy ngay về trang chủ
            request.getSession().setAttribute("currentUser", user);
            response.sendRedirect("home");
        } else {
            // Thất bại -> trả lỗi tiếng Việt về màn hình
            request.setAttribute("error", "Tên tài khoản hoặc mật khẩu không chính xác!");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}