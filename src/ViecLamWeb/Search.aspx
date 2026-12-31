<%@ Page Title="Tìm kiếm việc làm" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Search.aspx.cs" Inherits="ViecLamWeb.Search" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2 class="page-title">Tìm kiếm &amp; Lọc việc làm</h2>
    <p class="page-subtitle">Tìm theo từ khóa tiêu đề, ngành nghề và địa điểm.</p>

    <div style="display:grid;grid-template-columns:1.5fr 1fr 1fr auto;gap:10px;margin-bottom:18px;">
        <asp:TextBox ID="txtKeyword" runat="server" CssClass="form-control" placeholder="Từ khóa công việc..." />
        <asp:DropDownList ID="ddlNganh" runat="server" CssClass="form-control" />
        <asp:TextBox ID="txtDiaDiem" runat="server" CssClass="form-control" placeholder="Địa điểm..." />
        <asp:Button ID="btnSearch" runat="server" Text="Tìm kiếm" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
    </div>

    <asp:GridView ID="gvResults" runat="server" AutoGenerateColumns="False" CssClass="gridview"
        EmptyDataText="Không tìm thấy việc làm phù hợp.">
        <Columns>
            <asp:BoundField DataField="TieuDe" HeaderText="Tiêu đề công việc" />
            <asp:BoundField DataField="TenCongTy" HeaderText="Công ty" />
            <asp:BoundField DataField="TenNganh" HeaderText="Ngành nghề" />
            <asp:BoundField DataField="MucLuong" HeaderText="Mức lương" />
            <asp:BoundField DataField="DiaDiem" HeaderText="Địa điểm" />
            <asp:HyperLinkField DataNavigateUrlFields="MaVL" DataNavigateUrlFormatString="JobDetail.aspx?MaVL={0}"
                Text="Chi tiết" HeaderText="Xem" />
        </Columns>
    </asp:GridView>
</asp:Content>
