using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

public partial class JobRegister : System.Web.UI.Page
{
    string connStr = WebConfigurationManager.ConnectionStrings["strViecLam"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnDangKy_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        using (SqlConnection cnn = new SqlConnection(connStr))
        {
            cnn.Open();

            // 1. Kiểm tra Email đã tồn tại trong hệ thống chưa
            string checkSql = "SELECT COUNT(*) FROM tblUngVien WHERE Email = @Email";
            SqlCommand checkCmd = new SqlCommand(checkSql, cnn);
            checkCmd.Parameters.Add("@Email", SqlDbType.NVarChar).Value = txtEmail.Text.Trim();
            int exists = (int)checkCmd.ExecuteScalar();

            if (exists > 0)
            {
                lblThongBao.ForeColor = System.Drawing.Color.Red;
                lblThongBao.Text = "Email này đã được đăng ký! Vui lòng sử dụng email khác.";
                return;
            }

            // 2. Thêm hồ sơ ứng viên mới vào tblUngVien
            string insertSql = @"INSERT INTO tblUngVien (HoTen, Email, MatKhau, DienThoai, TrinhDo, KyNang) 
                                 VALUES (@HoTen, @Email, @MatKhau, @DienThoai, @TrinhDo, @KyNang)";
            SqlCommand cmd = new SqlCommand(insertSql, cnn);
            cmd.Parameters.Add("@HoTen", SqlDbType.NVarChar).Value = txtHoTen.Text.Trim();
            cmd.Parameters.Add("@Email", SqlDbType.NVarChar).Value = txtEmail.Text.Trim();
            cmd.Parameters.Add("@MatKhau", SqlDbType.NVarChar).Value = txtMatKhau.Text.Trim();
            cmd.Parameters.Add("@DienThoai", SqlDbType.NVarChar).Value = txtDienThoai.Text.Trim();
            cmd.Parameters.Add("@TrinhDo", SqlDbType.NVarChar).Value = ddlTrinhDo.SelectedValue;
            cmd.Parameters.Add("@KyNang", SqlDbType.NVarChar).Value = txtKyNang.Text.Trim();

            cmd.ExecuteNonQuery();
        }

        lblThongBao.ForeColor = System.Drawing.Color.Green;
        lblThongBao.Text = "Đăng ký hồ sơ ứng viên thành công!";
        
        // Xóa trắng các ô nhập sau khi lưu thành công
        txtHoTen.Text = "";
        txtEmail.Text = "";
        txtMatKhau.Text = "";
        txtDienThoai.Text = "";
        txtKyNang.Text = "";
    }
}
