CREATE DATABASE OE_Entertainment;
GO
USE OE_Entertainment;
GO
-- 1. Bảng User (Người dùng)
CREATE TABLE [User] (
    Id NVARCHAR(50) PRIMARY KEY,
    [Password] NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    Fullname NVARCHAR(100) NOT NULL,
    Admin BIT NOT NULL DEFAULT 0
);

-- 2. Bảng Video (Tiểu phẩm)
CREATE TABLE Video (
    Id NVARCHAR(50) PRIMARY KEY,
    Title NVARCHAR(255) NOT NULL,
    Poster NVARCHAR(255) NULL,
    Views INT NOT NULL DEFAULT 0,
    [Description] NVARCHAR(MAX) NULL,
    Active BIT NOT NULL DEFAULT 1
);

-- 3. Bảng Favorite (Yêu thích)
CREATE TABLE Favorite (
    Id BIGINT IDENTITY(1,1) PRIMARY KEY,
    UserId NVARCHAR(50) FOREIGN KEY REFERENCES [User](Id) ON DELETE CASCADE,
    VideoId NVARCHAR(50) FOREIGN KEY REFERENCES Video(Id) ON DELETE CASCADE,
    LikeDate DATE NOT NULL DEFAULT GETDATE(),
    CONSTRAINT UNIQUE_User_Video UNIQUE (UserId, VideoId) -- Một user chỉ like 1 video 1 lần
);

-- 4. Bảng Share (Chia sẻ qua Email)
CREATE TABLE Share (
    Id BIGINT IDENTITY(1,1) PRIMARY KEY,
    UserId NVARCHAR(50) FOREIGN KEY REFERENCES [User](Id),
    VideoId NVARCHAR(50) FOREIGN KEY REFERENCES Video(Id) ON DELETE CASCADE,
    Emails NVARCHAR(MAX) NOT NULL, -- Danh sách email nhận cách nhau dấu phẩy
    ShareDate DATE NOT NULL DEFAULT GETDATE()
);
SELECT * FROM "User";
SELECT * FROM Favorite;
SELECT * FROM Share;
SELECT * FROM Video;

-- Xóa dữ liệu cũ nếu có để tránh trùng lặp
DELETE FROM Video;
GO

-- Chèn 1 video mẫu chuẩn chỉnh bằng link mày vừa gửi
INSERT INTO Video (Id, Title, Poster, Views, [Description], Active) VALUES
(
    'QHEy3IhBZJc', -- Mã Video ID lấy từ link YouTube của mày
    N'Tiểu phẩm hài: Lâu ghê mới gặp', -- Tên video tiếng Việt chuẩn
    'https://i.ytimg.com/vi/QHEy3IhBZJc/maxresdefault.jpg', -- Link ảnh đại diện chuẩn HD của video này
    789, -- Số lượt xem giả lập
    N'Tiểu phẩm hài kịch đặc sắc mang lại tiếng cười sảng khoái.', -- Mô tả
    1 -- Trạng thái hiển thị công khai
);
GO
--
INSERT INTO Video (Id, Title, Poster, Views, [Description], Active) VALUES
(
    'Y4jC7n4YTis', -- Mã Video ID lấy từ link YouTube của mày
    N'Truyện cười dân gian Trạng Quỳnh', -- Tên tiểu phẩm
    'https://i.ytimg.com/vi/Y4jC7n4YTis/maxresdefault.jpg', -- Link ảnh chuẩn mày gửi
    520, -- Số lượt xem giả lập
    N'Chương trình hài kịch tình huống tương tác thực tế đầy bất ngờ.', -- Mô tả
    1 -- Trạng thái hiển thị công khai
);
GO
INSERT INTO Video (Id, Title, Poster, Views, [Description], Active) VALUES
(
    'oOusCb2tDpQ', -- Mã Video ID lấy từ link YouTube của mày
    N'Vở chèo cổ Quan Âm Thị Kính', -- Tên tiểu phẩm tiếng Việt có dấu
'https://i.ytimg.com/vi/oOusCb2tDpQ/maxresdefault.jpg', -- Link ảnh đại diện chuẩn HD từ YouTube
    850, -- Số lượt xem giả lập
    N'Tuyển tập hài  mới nhất mang lại không khí rộn ràng và tiếng cười', -- Mô tả
    1 -- Trạng thái hiển thị công khai
);
GO
INSERT INTO Video (Id, Title, Poster, Views, [Description], Active) VALUES
(
    'myPbBr5YyDg', -- Mã Video ID lấy từ link YouTube của mày
    N'Hài kịch: Vở kịch Nghêu, Sò, Ốc, Hến', -- Tên tiểu phẩm tiếng Việt
    'https://i.ytimg.com/vi/myPbBr5YyDg/maxresdefault.jpg', -- Link ảnh đại diện chuẩn HD đã làm sạch
    920, -- Số lượt xem giả lập
    N'Tiểu phẩm hài kịch vui nhộn với những tình huống dở khóc dở cười.', -- Mô tả
    1 -- Trạng thái hiển thị công khai
);
GO
INSERT INTO Video (Id, Title, Poster, Views, [Description], Active) VALUES
(
    'vYZCtmMD32o', -- Mã Video ID lấy từ link YouTube của mày
    N'Hài kịch: Vở kịch Bệnh Sĩ (Lưu Quang Vũ)', -- Tên tiểu phẩm
    'https://i.ytimg.com/vi/vYZCtmMD32o/maxresdefault.jpg', -- Link ảnh đại diện chuẩn HD sắc nét
    640, -- Số lượt xem giả lập
    N'Tiểu phẩm hài  vui nhộn mang lại những tràng cười sảng khoái.', -- Mô tả
    1 -- Trạng thái hiển thị công khai
);
GO
USE OE_Entertainment;
GO

-- Lệnh sửa lại ảnh Poster và thông tin chuẩn chỉnh cho Video số 5
UPDATE Video 
SET Title = N'Hài kịch: Trưởng Giả Học Làm Sang', 
    Poster = 'https://cdn.thuvienphapluat.vn//uploads/Hoidapphapluat/2024/TTTT/241218/truong-gia-hoc-lam-sang.jpg', -- Link ảnh phong cảnh trung gian chuyên dụng cho lập trình viên
    Views = 720
WHERE Id = 'ML5eYVBJsNk';
GO



-- Chèn video số 6 chuẩn tiểu phẩm hài Hoài Linh để hoàn thiện dự án Giai đoạn 1
INSERT INTO Video (Id, Title, Poster, Views, [Description], Active) VALUES
(
    'XaRRC9ncEuM', -- Mã Video ID chuẩn từ link YouTube hài Hoài Linh
    N'Hài kịch: Vở hài kịch Dạ Cổ Hoài Lang (Thanh Hoàng)', -- Tên tiểu phẩm xịn sò
    'https://i.ytimg.com/vi/XaRRC9ncEuM/sddefault.jpg', -- Link ảnh đại diện gốc HD bao căng nét
    950, -- Số lượt xem giả lập
    N'Tiểu phẩm hài kịch kinh điển với sự tham gia của danh hài Thanh Hoàng.', -- Mô tả
    1 -- Trạng thái hiển thị công khai
);
GO