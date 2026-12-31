using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using ViecLamWeb.Data;

namespace ViecLamWeb
{
    public partial class Search : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlNganh.DataSource = DbHelper.ExecuteQuery("SELECT MaNganh, TenNganh FROM tblNganhNghe");
                ddlNganh.DataTextField = "TenNganh";
                ddlNganh.DataValueField = "MaNganh";
                ddlNganh.DataBind();
                ddlNganh.Items.Insert(0, new ListItem("-- Tất cả ngành --", "0"));

                if (Request.QueryString["cat"] != null)
                {
                    ddlNganh.SelectedValue = Request.QueryString["cat"];
                }
                BindResults();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindResults();
        }

        private void BindResults()
        {
            string sql = @"SELECT v.MaVL, v.TieuDe, c.TenCongTy, n.TenNganh, v.MucLuong, v.DiaDiem
                           FROM tblVieclam v
                           INNER JOIN tblCongTy c ON v.MaCongTy = c.MaCongTy
                           INNER JOIN tblNganhNghe n ON v.MaNganh = n.MaNganh
                           WHERE (@Keyword = '' OR v.TieuDe LIKE N'%' + @Keyword + '%')
                             AND (@MaNganh = 0 OR v.MaNganh = @MaNganh)
                             AND (@DiaDiem = '' OR v.DiaDiem LIKE N'%' + @DiaDiem + '%')
                           ORDER BY v.MaVL DESC";

            int maNganh;
            int.TryParse(ddlNganh.SelectedValue, out maNganh);
            gvResults.DataSource = DbHelper.ExecuteQuery(sql,
                new SqlParameter("@Keyword", txtKeyword.Text.Trim()),
                new SqlParameter("@MaNganh", maNganh),
                new SqlParameter("@DiaDiem", txtDiaDiem.Text.Trim()));
            gvResults.DataBind();
        }
    }
}
