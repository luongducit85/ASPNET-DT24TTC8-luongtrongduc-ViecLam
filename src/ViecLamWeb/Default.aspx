<%@ Page Title="Trang chủ" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>VIỆC LÀM MỚI NHẤT</h2>
    <asp:DataList ID="dlViecLam" runat="server" Width="100%" RepeatColumns="1">
        <ItemTemplate>
            <div style="border: 1px solid #ccc; padding: 10px; margin-bottom: 10px; border-radius: 4px;">
                <asp:HyperLink ID="hlTieuDe" runat="server" 
                    Text='<%# Eval("TieuDe") %>' 
                    NavigateUrl='<%# "JobDetail.aspx?MaVL=" + Eval("MaVL") %>' 
                    Font-Bold="true" Font-Size="16px" ForeColor="#0056b3" /><br />
                <b>Công ty:</b> <%# Eval("TenCongTy") %><br />
                <b>Mức lương:</b> <span style="color:red;"><%# Eval("MucLuong") %></span> | 
                <b>Địa điểm:</b> <%# Eval("DiaDiem") %><br />
                <b>Hạn nộp:</b> <%# Eval("HanNop", "{0:dd/MM/yyyy}") %>
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
