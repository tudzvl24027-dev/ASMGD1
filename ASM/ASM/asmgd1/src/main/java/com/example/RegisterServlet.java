package com.example;

import com.example.dao.UserDao;
import com.example.entity.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Ép mã hóa UTF-8 chống lỗi tiếng Việt khi nhận họ tên có dấu từ form gửi lên
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String id = request.getParameter("username");
        String pass = request.getParameter("password");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");

        User user = new User(id, pass, email, fullname, false);
        boolean success = userDao.insert(user);

        if (success) {
            request.setAttribute("message", "Đăng ký thành công! Bạn có thể chuyển sang Đăng nhập.");
        } else {
            request.setAttribute("message", "Đăng ký thất bại! Tên đăng nhập hoặc Email này đã tồn tại.");
        }
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }
}