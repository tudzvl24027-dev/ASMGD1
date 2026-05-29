package com.example.dao;

import com.example.entity.Video;
import com.example.utils.XJdbc;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class VideoDao {
    public List<Video> selectTop6() {
        List<Video> list = new ArrayList<>();
        String sql = "SELECT TOP 6 * FROM Video WHERE Active = 1 ORDER BY Views DESC";
        try (Connection conn = XJdbc.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Video video = new Video(
                    rs.getString("Id"),
                    rs.getString("Title"),
                    rs.getString("Poster"),
                    rs.getInt("Views"),
                    rs.getString("Description"),
                    rs.getBoolean("Active")
                );
                list.add(video);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}