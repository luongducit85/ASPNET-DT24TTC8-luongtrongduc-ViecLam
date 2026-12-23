using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

public partial class JobDetail : System.Web.UI.Page
{
    string connStr = WebConfigurationManager.ConnectionStrings["strViecLam"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && Request.QueryString["MaVL"] != null)
        {
            int maVL = Convert.ToInt32(Request.QueryString["MaVL"]);
            LoadChiTiet(maVL);
        }
    }

    private void LoadChiTiet(int maVL)
    {
        using (SqlConnection cnn = new SqlConnection(connStr))
        {
            string sql = @"SELECT v.*, c.TenCongTy FROM tblViecLam v 
                           INNER JOIN tblCongTy c ON v.MaCongTy = c.MaCongTy WHERE v.MaVL = @MaVL";
            SqlCommand cmd = new SqlCommand(sql, cnn);
            cmd.Parameters.Add("@MaVL", SqlDbType.Int).Value = maVL;
            cnn.Open();
            SqlDataReader rd = cmd.ExecuteReader();
            if (rd.Read())
            {
                lblTieuDe.Text = rd["TieuDe"].ToString();
                lblCongTy.Text = rd["TenCongTy"].ToString();
                lblLuong.Text = rd["MucLuong"].ToString();
                lblDiaDiem.Text = rd["DiaDiem"].ToString();
                lblMoTa.Text = rd["MoTa"].ToString();
            }
        }
    }

    protected void btnUngTuyen_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string filePath = "";
        if (fuCV.HasFile)
        {
            string[] arr = fuCV.FileName.Split('.');
            string ext = arr[arr.Length - 1].ToLower();
            double sizeMB = (double)fuCV.FileBytes.Length / (1024 * 1024);

            if (sizeMB > 2)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Kích thước file CV phải nhỏ hơn 2MB!";
                return;
            }
            if (ext == "pdf" || ext == "doc" || ext == "docx")
            {
                string fileName = DateTime.Now.Ticks + "_" + fuCV.FileName;
                string relPath = "~/uploads/" + fileName;
                fuCV.SaveAs(Server.MapPath(relPath));
                filePath = relPath;
            }
            else
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Chỉ chấp nhận file .pdf, .doc hoặc .docx!";
                return;
            }
        }

        int maVL = Convert.ToInt32(Request.QueryString["MaVL"]);
        using (SqlConnection cnn = new SqlConnection(connStr))
        {
            string sql = "INSERT INTO tblUngTuyen (MaVL, HoTen, Email, FileCV) VALUES (@MaVL, @HoTen, @Email, @FileCV)";
            SqlCommand cmd = new SqlCommand(sql, cnn);
            cmd.Parameters.Add("@MaVL", SqlDbType.Int).Value = maVL;
            cmd.Parameters.Add("@HoTen", SqlDbType.NVarChar).Value = txtHoTen.Text.Trim();
            cmd.Parameters.Add("@Email", SqlDbType.NVarChar).Value = txtEmail.Text.Trim();
            cmd.Parameters.Add("@FileCV", SqlDbType.NVarChar).Value = filePath;
            cnn.Open();
            cmd.ExecuteNonQuery();
        }
        lblMessage.ForeColor = System.Drawing.Color.Green;
        lblMessage.Text = "Nộp hồ sơ ứng tuyển thành công!";
    }
}
