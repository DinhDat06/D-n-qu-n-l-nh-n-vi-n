 USE [Quản lí nhân viên]
 GO

 -- 1. Bảng Nhân viên
CREATE TABLE NhanVien (
    NhanVienId INT IDENTITY(1,1) PRIMARY KEY,
    MaNhanVien VARCHAR(20) UNIQUE,
    HoTen NVARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    SoDienThoai VARCHAR(15),
    NgaySinh DATE,
    DiaChi NVARCHAR(255),
    ChucVu NVARCHAR(50),
    TrangThai NVARCHAR(30),
    NgayVaoLam DATE,
    NgayTao DATETIME DEFAULT GETDATE()
);

-- 2. Bảng Hợp đồng nhân viên (con của NhanVien)
CREATE TABLE HopDongNhanVien (
    HopDongId INT IDENTITY(1,1) PRIMARY KEY,
    NhanVienId INT NOT NULL,
    LoaiHopDong NVARCHAR(50),
    NgayBatDau DATE NOT NULL,
    NgayKetThuc DATE,
    LuongCoBan DECIMAL(18,2) NOT NULL,
    TrangThai NVARCHAR(30),
    CONSTRAINT FK_HopDong_NhanVien FOREIGN KEY (NhanVienId) REFERENCES NhanVien(NhanVienId)
);

-- 3. Bảng Check list nhân viên mới (con của NhanVien)
CREATE TABLE CheckListNhanVienMoi (
    CheckListId INT IDENTITY(1,1) PRIMARY KEY,
    NhanVienId INT NOT NULL,
    TenHangMuc NVARCHAR(150) NOT NULL,
    MoTa NVARCHAR(255),
    DaHoanThanh BIT NOT NULL DEFAULT 0,
    NgayHoanThanh DATETIME,
    CONSTRAINT FK_CheckList_NhanVien FOREIGN KEY (NhanVienId) REFERENCES NhanVien(NhanVienId)
);

-- 4. Bảng Lịch làm
CREATE TABLE LichLam (
    LichLamId INT IDENTITY(1,1) PRIMARY KEY,
    NgayLamViec DATE NOT NULL,
    TieuDe NVARCHAR(100),
    GhiChu NVARCHAR(255),
    NguoiTaoId INT,
    CONSTRAINT FK_LichLam_NhanVien FOREIGN KEY (NguoiTaoId) REFERENCES NhanVien(NhanVienId)
);

-- 5. Bảng Các ca làm trong ngày (con của LichLam)
CREATE TABLE CaLamTrongNgay (
    CaLamId INT IDENTITY(1,1) PRIMARY KEY,
    LichLamId INT NOT NULL,
    TenCa NVARCHAR(50) NOT NULL,
    GioBatDau TIME NOT NULL,
    SoGioLam DECIMAL(5,2) NOT NULL,
    CONSTRAINT FK_CaLam_LichLam FOREIGN KEY (LichLamId) REFERENCES LichLam(LichLamId)
);

-- 6. Bảng Chấm công (Check-in / Check-out)
CREATE TABLE ChamCong (
    ChamCongId INT IDENTITY(1,1) PRIMARY KEY,
    NhanVienId INT NOT NULL,
    NgayChamCong DATE NOT NULL,
    GioCheckIn DATETIME,
    GioCheckOut DATETIME,
    SoGioLam DECIMAL(5,2),
    TrangThai NVARCHAR(30),
    CONSTRAINT FK_ChamCong_NhanVien FOREIGN KEY (NhanVienId) REFERENCES NhanVien(NhanVienId)
);

-- 7. Bảng Đơn từ
CREATE TABLE DonTu (
    DonTuId INT IDENTITY(1,1) PRIMARY KEY,
    NhanVienId INT NOT NULL,
    LoaiDon NVARCHAR(50) NOT NULL,
    LyDo NVARCHAR(300),
    TuNgayGio DATETIME,
    DenNgayGio DATETIME,
    SoTien DECIMAL(18,2),
    TrangThaiDuyet NVARCHAR(20) NOT NULL DEFAULT N'ChoDuyet',
    NguoiDuyetId INT,
    NgayGui DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_DonTu_NhanVien FOREIGN KEY (NhanVienId) REFERENCES NhanVien(NhanVienId),
    CONSTRAINT FK_DonTu_NguoiDuyet FOREIGN KEY (NguoiDuyetId) REFERENCES NhanVien(NhanVienId)
);

-- 8. Bảng Kho hàng (dùng MaMatHang làm khóa chính vì bỏ KhoId)
CREATE TABLE KhoHang (
    MaMatHang VARCHAR(30) PRIMARY KEY,
    TenMatHang NVARCHAR(120) NOT NULL,
    KhuVucKho NVARCHAR(100),
    DonViTinh NVARCHAR(20),
    SoLuongTon INT NOT NULL DEFAULT 0,
    TrangThai NVARCHAR(30),
    NgayCapNhat DATETIME DEFAULT GETDATE()
);

-- 9. Bảng Phiếu kho (bỏ KhoId và GhiChu)
CREATE TABLE PhieuKho (
    PhieuKhoId INT IDENTITY(1,1) PRIMARY KEY,
    MaMatHang VARCHAR(30) NOT NULL,
    NhanVienId INT NOT NULL,
    LoaiPhieu NVARCHAR(30) NOT NULL,
    SoLuong INT NOT NULL,
    KhuVucMoi NVARCHAR(100),
    NgayThucHien DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_PhieuKho_KhoHang FOREIGN KEY (MaMatHang) REFERENCES KhoHang(MaMatHang),
    CONSTRAINT FK_PhieuKho_NhanVien FOREIGN KEY (NhanVienId) REFERENCES NhanVien(NhanVienId)
);

-- 10. Bảng Báo cáo
CREATE TABLE BaoCao (
    BaoCaoId INT IDENTITY(1,1) PRIMARY KEY,
    NhanVienId INT NOT NULL,
    NgayBaoCao DATE NOT NULL,
    TieuDe NVARCHAR(150) NOT NULL,
    NoiDung NVARCHAR(MAX),
    TrangThai NVARCHAR(30),
    NgayTao DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_BaoCao_NhanVien FOREIGN KEY (NhanVienId) REFERENCES NhanVien(NhanVienId)
);

-- 11. Bảng Bảng lương
CREATE TABLE BangLuong (
    BangLuongId INT IDENTITY(1,1) PRIMARY KEY,
    NhanVienId INT NOT NULL,
    Thang INT NOT NULL,
    Nam INT NOT NULL,
    TongNgayCong DECIMAL(5,2),
    TongGioLam DECIMAL(7,2),
    LuongCoBan DECIMAL(18,2),
    PhuCapVaThuong DECIMAL(18,2),
    KhauTru DECIMAL(18,2),
    TongLuong DECIMAL(18,2),
    NgayChot DATETIME,
    CONSTRAINT FK_BangLuong_NhanVien FOREIGN KEY (NhanVienId) REFERENCES NhanVien(NhanVienId)
);