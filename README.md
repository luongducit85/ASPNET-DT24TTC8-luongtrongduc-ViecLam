# ASPNET-DT24TTC8-luongtrongduc-ViecLam
# ĐỒ ÁN MÔN HỌC: CHUYÊN ĐỀ ASP.NET (MÃ HỌC PHẦN: 220064)

## 1. Thông tin sinh viên & Đề tài
- **Họ và tên:** Lương Trọng Đức
- **Lớp:** DT24TTC8
- **MSSV** 170124973
- **SĐT** 0973788357
- **Email** duclt040985@tvu-onschool.edu.vn
- **Giảng viên hướng dẫn:** TS. Đoàn Phước Miền
- **Tên đề tài:** Website Tuyển dụng Việc làm Trực tuyến (**VIECLAM**)
- **Thời gian thực hiện:** 20/12/2026 – 28/02/2027
- **Hạn nộp báo cáo:** 07/02/2027

## 2. Công nghệ sử dụng
- **Ngôn ngữ & Framework:** C#, ASP.NET Web Forms (.NET Framework 4.8)
- **Cơ sở dữ liệu:** Microsoft SQL Server (`.\SQLEXPRESS`)
- **Truy xuất dữ liệu:** ADO.NET (`SqlConnection`, `SqlCommand`, `SqlDataAdapter`, `DataSet`)
- **Giao diện & Điều hướng:** MasterPage, SiteMap (`Web.sitemap`), Menu, AdRotator (`Ads.xml`)
- **Quản lý mã nguồn:** Git & GitHub

## 3. Chức năng chính
- **Trang chủ (`Default.aspx`):** Hiển thị danh sách việc làm mới nhất bằng `DataList`.
- **Chi tiết & Nộp hồ sơ (`JobDetail.aspx`):** Xem chi tiết tin tuyển dụng và đính kèm file CV (`.pdf`, `.doc`, `.docx` < 2MB) qua `FileUpload`.
- **Đăng ký ứng viên (`JobRegister.aspx`):** Tạo hồ sơ việc làm, kiểm tra dữ liệu đầu vào bằng bộ Validation Controls.
- **Đăng tin tuyển dụng (`PostJob.aspx`):** Dành cho nhà tuyển dụng đăng tin mới vào hệ thống.
- **Tìm kiếm (`Search.aspx`):** Lọc việc làm theo ngành nghề và địa điểm.
- **Quản trị (`AdminManage.aspx`):** Quản lý danh sách tin tuyển dụng và hồ sơ ứng tuyển bằng `GridView`.

## 4. Cấu trúc thư mục
```text
.
├── README.md                  # Tài liệu hướng dẫn dự án
├── setup/
│   └── vieclam_db.sql         # Script tạo CSDL ViecLamDB và dữ liệu mẫu
├── progress-report/           # Báo cáo tiến độ hàng tuần
└── src/
    └── ViecLamWeb/            # Mã nguồn ASP.NET Web Forms
        ├── Web.config
        ├── Web.sitemap
        ├── Ads.xml
        ├── MasterPage.master
        ├── Default.aspx
        ├── JobDetail.aspx
        ├── JobRegister.aspx
        ├── PostJob.aspx
        ├── Search.aspx
        └── AdminManage.aspx
