package com.example.dao;

import com.example.entity.User;
import com.example.entity.Video;
import com.example.utils.XJdbc;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDao {
    public User checkLogin(String id, String password) {
        String sql = "SELECT * FROM [User] WHERE Id = ? AND Password = ?";
        try (Connection conn = XJdbc.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, id);
            stmt.setString(2, password);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new User(
                        rs.getString("Id"),
                        rs.getString("Password"),
                        rs.getString("Email"),
                        rs.getString("Fullname"),
                        rs.getBoolean("Admin")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insert(User user) {
        String sql = "INSERT INTO [User] (Id, Password, Email, Fullname, Admin) VALUES (?, ?, ?, ?, 0)";
        try (Connection conn = XJdbc.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, user.getId());
            stmt.setString(2, user.getPassword());
            stmt.setString(3, user.getEmail());
            stmt.setString(4, user.getFullname());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    // Thêm 2 Import này lên trên đầu file UserDao.java nếu chưa có:
// import com.example.entity.Video;
// import java.util.ArrayList;
// import java.util.List;

// Hàm 1: Lấy danh sách toàn bộ Video mà một User cụ thể đã Like
public List<Video> getFavoriteVideosByUserId(String userId) {
    List<Video> list = new ArrayList<>();
    String sql = "SELECT v.* FROM Video v JOIN Favorite f ON v.Id = f.VideoId WHERE f.UserId = ?";
    try (Connection conn = XJdbc.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, userId);
        try (ResultSet rs = stmt.executeQuery()) {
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
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return list;
}

// Hàm 2: Thực hiện xóa bản ghi thích khi người dùng bấm "Bỏ thích" (Unlike)
public boolean unlikeVideo(String userId, String videoId) {
    String sql = "DELETE FROM Favorite WHERE UserId = ? AND VideoId = ?";
    try (Connection conn = XJdbc.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, userId);
        stmt.setString(2, videoId);
        return stmt.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}
// Hàm thêm một video vào danh sách yêu thích của User (Bảng Favorite)
public boolean likeVideo(String userId, String videoId) {
    // Dùng câu lệnh kiểm tra nếu đã tồn tại bản ghi thì không chèn trùng (tránh lỗi lặp dữ liệu)
    String sql = "IF NOT EXISTS (SELECT 1 FROM Favorite WHERE UserId = ? AND VideoId = ?) " +
                 "INSERT INTO Favorite (UserId, VideoId, LikeDate) VALUES (?, ?, GETDATE())";
    try (Connection conn = XJdbc.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, userId);
        stmt.setString(2, videoId);
        stmt.setString(3, userId);
        stmt.setString(4, videoId);
        return stmt.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}
}
