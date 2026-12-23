CREATE DATABASE ViecLamDB;
GO
USE ViecLamDB;
GO

-- 1. Bảng Ngành nghề
CREATE TABLE tblNganhNghe (
    MaNganh INT IDENTITY(1,1) PRIMARY KEY,
    TenNganh NVARCHAR(100) NOT NULL
);

-- 2. Bảng Nhà tuyển dụng / Công ty
CREATE TABLE tblCongTy (
    MaCongTy INT IDENTITY(1,1) PRIMARY KEY,
    TenCongTy NVARCHAR(150) NOT NULL,
    DiaChi NVARCHAR(200),
    Website NVARCHAR(100),
    Logo NVARCHAR(100)
);

-- 3. Bảng Tin tuyển dụng
CREATE TABLE tblViecLam (
    MaVL INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe NVARCHAR(200) NOT NULL,
    MaNganh INT FOREIGN KEY REFERENCES tblNganhNghe(MaNganh),
    MaCongTy INT FOREIGN KEY REFERENCES tblCongTy(MaCongTy),
    MucLuong NVARCHAR(50),
    DiaDiem NVARCHAR(100),
    MoTa NVARCHAR(MAX),
    YeuCau NVARCHAR(MAX),
    HanNop DATETIME,
    NgayDang DATETIME DEFAULT GETDATE()
);

-- 4. Bảng Ứng viên / Hồ sơ đăng ký
CREATE TABLE tblUngVien (
    MaUV INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATETIME,
    GioiTinh NVARCHAR(10),
    DiaChi NVARCHAR(200),
    DienThoai NVARCHAR(20),
    Email NVARCHAR(100) UNIQUE NOT NULL,
    MatKhau NVARCHAR(100) NOT NULL,
    TrinhDo NVARCHAR(50),
    KyNang NVARCHAR(MAX),
    KinhNghiem NVARCHAR(MAX),
    LuongMongMuon NVARCHAR(50)
);

-- 5. Bảng Nộp đơn ứng tuyển (kèm file CV upload)
CREATE TABLE tblUngTuyen (
    MaUT INT IDENTITY(1,1) PRIMARY KEY,
    MaVL INT FOREIGN KEY REFERENCES tblViecLam(MaVL),
    HoTen NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    FileCV NVARCHAR(255),
    NgayNop DATETIME DEFAULT GETDATE()
);

-- Dữ liệu mẫu
INSERT INTO tblNganhNghe (TenNganh) VALUES
(N'Công nghệ thông tin'),
(N'Kế toán - Tài chính'),
(N'Sản xuất - Vận hành'),
(N'Marketing - Bán hàng');

INSERT INTO tblCongTy (TenCongTy, DiaChi, Website, Logo) VALUES
(N'Công ty Phần mềm ABC', N'TP.HCM', N'https://abc.vn', N'images/logo1.png'),
(N'Tập đoàn XYZ', N'Đồng Nai', N'https://xyz.vn', N'images/logo2.png');

INSERT INTO tblViecLam (TieuDe, MaNganh, MaCongTy, MucLuong, DiaDiem, MoTa, YeuCau, HanNop) VALUES
(N'Lập trình viên ASP.NET / C#', 1, 1, N'15 - 25 triệu', N'TP.HCM', N'Phát triển web bằng ASP.NET Web Forms và SQL Server.', N'Có kinh nghiệm C#, ADO.NET', '2027-03-31'),
(N'Chuyên viên Kế toán tổng hợp', 2, 2, N'12 - 18 triệu', N'Đồng Nai', N'Lập báo cáo tài chính và quản lý chứng từ.', N'Tốt nghiệp chuyên ngành Kế toán', '2027-03-15');
