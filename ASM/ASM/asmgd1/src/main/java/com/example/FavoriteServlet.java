package com.example;

import com.example.dao.UserDao;
import com.example.entity.User;
import com.example.entity.Video;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/favorites")
public class FavoriteServlet extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Kiểm tra bảo mật: Lấy thông tin user hiện tại từ Session
        User currentUser = (User) request.getSession().getAttribute("currentUser");
        
        if (currentUser == null) {
            // Nếu chưa đăng nhập -> Đẩy về trang login kèm thông báo lỗi
            request.setAttribute("error", "Hệ thống bảo mật: Bạn vui lòng đăng nhập để xem danh sách yêu thích!");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        // Đọc tham số hành động (nếu có bấm nút Bỏ thích)
        String action = request.getParameter("action");
        String videoId = request.getParameter("id");

        if (action != null && action.equals("unlike") && videoId != null) {
            // Thực hiện xóa khỏi DB
            userDao.unlikeVideo(currentUser.getId(), videoId);
        }

        // Lấy lại danh sách video yêu thích mới nhất từ DB để hiển thị lên UI
        List<Video> favoriteVideos = userDao.getFavoriteVideosByUserId(currentUser.getId());
        
        request.setAttribute("favoriteVideos", favoriteVideos);
        request.getRequestDispatcher("/favorites.jsp").forward(request, response);
    }
}
