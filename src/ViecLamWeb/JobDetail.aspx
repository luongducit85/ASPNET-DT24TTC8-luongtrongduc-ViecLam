<%@ Page Title="Chi tiết việc làm" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="JobDetail.aspx.cs" Inherits="JobDetail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2><asp:Label ID="lblTieuDe" runat="server" ForeColor="#0056b3"></asp:Label></h2>
    <p><b>Công ty:</b> <asp:Label ID="lblCongTy" runat="server"></asp:Label></p>
    <p><b>Mức lương:</b> <asp:Label ID="lblLuong" runat="server" ForeColor="Red"></asp:Label></p>
    <p><b>Địa điểm:</b> <asp:Label ID="lblDiaDiem" runat="server"></asp:Label></p>
    <p><b>Mô tả công việc:</b><br /><asp:Label ID="lblMoTa" runat="server"></asp:Label></p>
    <hr />
    <h3>NỘP HỒ SƠ ỨNG TUYỂN</h3>
    <table>
        <tr>
            <td>Họ và tên:</td>
            <td><asp:TextBox ID="txtHoTen" runat="server" Width="250px"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtHoTen" ErrorMessage="Nhập họ tên" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td>Email:</td>
            <td><asp:TextBox ID="txtEmail" runat="server" Width="250px"></asp:TextBox>
                <asp:RegularExpressionValidator ID="rev1" runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Email không hợp lệ" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td>Đính kèm CV (.pdf, .doc, .docx):</td>
            <td><asp:FileUpload ID="fuCV" runat="server" /></td>
        </tr>
        <tr>
            <td></td>
            <td><asp:Button ID="btnUngTuyen" runat="server" Text="Gửi hồ sơ" OnClick="btnUngTuyen_Click" /></td>
        </tr>
    </table>
    <asp:Label ID="lblMessage" runat="server" Font-Bold="true" ForeColor="Green"></asp:Label>
</asp:Content>
