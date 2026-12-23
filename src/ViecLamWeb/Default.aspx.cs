using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadViecLam();
        }
    }

    private void LoadViecLam()
    {
        string connStr = WebConfigurationManager.ConnectionStrings["strViecLam"].ConnectionString;
        using (SqlConnection cnn = new SqlConnection(connStr))
        {
            string sql = @"SELECT v.MaVL, v.TieuDe, c.TenCongTy, v.MucLuong, v.DiaDiem, v.HanNop 
                           FROM tblViecLam v INNER JOIN tblCongTy c ON v.MaCongTy = c.MaCongTy 
                           ORDER BY v.NgayDang DESC";
            SqlDataAdapter da = new SqlDataAdapter(sql, cnn);
            DataSet ds = new DataSet();
            da.Fill(ds);
            dlViecLam.DataSource = ds;
            dlViecLam.DataBind();
        }
    }
}
