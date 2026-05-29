package com.example;

import com.example.dao.VideoDao;
import com.example.entity.Video;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private VideoDao videoDao = new VideoDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Lấy 6 video từ Database thật
        List<Video> listVideos = videoDao.selectTop6();
        
        request.setAttribute("videos", listVideos);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}