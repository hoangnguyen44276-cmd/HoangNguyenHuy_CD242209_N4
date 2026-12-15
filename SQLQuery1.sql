create database QuanLySinhVien;
go

use QuanLySinhVien;
go


create table Khoa(
 MaKhoa varchar(10) primary key,
 TenKhoa nvarchar(100),);

create table SinhVien(
 MaSV varchar(10) primary key,
 HoTen nvarchar(100),
 NgaySinh date,
 GioiTinh nvarchar(10),
 MaKhoa varchar(10),

 foreign key (MaKhoa) references Khoa(MaKhoa),
);

 create table NhatKy(
  MaNK int identity(1,1) primary key,
  MaSV varchar(10),
  NgayThem datetime default getdate()
);



insert into Khoa values
('CNTT', N'Công Nghệ Thông Tin'),
('QTKD', N'Quản Trị Kinh Doanh');

insert into SinhVien values
('CD01',N'Nguyễn Văn A','2006-12-01',N'Nam','CNTT'),
('CD02',N'Phạm Thị B','2006-11-10',N'Nữ','QTKD'),
('CD03',N'Trần Văn C','2006-10-16',N'Nam','CNTT'),
('CD04',N'Lê Thị D','2006-09-12',N'Nữ','CNTT');

go
create function fc_DemSinhVien()
returns int
as
begin
 declare @SoLuong int;
 select @SoLuong=count(*) from SinhVien;

 return @SoLuong;
end
go;

SELECT dbo.fc_DemSinhVien() AS TongSinhVien;


go
CREATE VIEW vw_DanhSachSinhVien
AS
SELECT
    SV.MaSV,
    SV.HoTen,
    SV.NgaySinh,
    SV.GioiTinh,
    K.TenKhoa
FROM SinhVien SV
JOIN Khoa K
ON SV.MaKhoa = K.MaKhoa;
GO

SELECT * FROM vw_DanhSachSinhVien;

go
CREATE PROCEDURE sp_ThemSinhVien
    @MaSV VARCHAR(10),
    @HoTen NVARCHAR(100),
    @NgaySinh DATE,
    @GioiTinh NVARCHAR(10),
    @MaKhoa VARCHAR(10)
AS
BEGIN
    INSERT INTO SinhVien
    VALUES (@MaSV, @HoTen, @NgaySinh, @GioiTinh, @MaKhoa);
END;
GO


EXEC sp_ThemSinhVien
    'SV04',
    N'Phạm Văn E',
    '2005-10-20',
    N'Nam',
    'CNTT';

select *from SinhVien;

