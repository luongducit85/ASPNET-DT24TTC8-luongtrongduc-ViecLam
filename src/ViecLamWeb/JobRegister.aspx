<%@ Page Title="Đăng ký ứng viên" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="JobRegister.aspx.cs" Inherits="JobRegister" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>ĐĂNG KÝ HỒ SƠ ỨNG VIÊN</h2>
    <table>
        <tr>
            <td>Họ và tên:</td>
            <td>
                <asp:TextBox ID="txtHoTen" runat="server" Width="250px"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvHoTen" runat="server" ControlToValidate="txtHoTen" ErrorMessage="Nhập họ tên" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td>Email:</td>
            <td>
                <asp:TextBox ID="txtEmail" runat="server" Width="250px"></asp:TextBox>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Email không hợp lệ" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td>Mật khẩu:</td>
            <td><asp:TextBox ID="txtMatKhau" runat="server" TextMode="Password" Width="250px"></asp:TextBox></td>
        </tr>
        <tr>
            <td>Số điện thoại:</td>
            <td><asp:TextBox ID="txtDienThoai" runat="server" Width="250px"></asp:TextBox></td>
        </tr>
        <tr>
            <td>Trình độ:</td>
            <td>
                <asp:DropDownList ID="ddlTrinhDo" runat="server" Width="258px">
                    <asp:ListItem Text="Đại học" Value="Đại học" />
                    <asp:ListItem Text="Cao đẳng" Value="Cao đẳng" />
                    <asp:ListItem Text="Trung cấp" Value="Trung cấp" />
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td>Kỹ năng nổi bật:</td>
            <td><asp:TextBox ID="txtKyNang" runat="server" TextMode="MultiLine" Rows="3" Width="250px"></asp:TextBox></td>
        </tr>
        <tr>
            <td></td>
            <td><asp:Button ID="btnDangKy" runat="server" Text="Đăng ký hồ sơ" OnClick="btnDangKy_Click" /></td>
        </tr>
    </table>
    <asp:Label ID="lblThongBao" runat="server" Font-Bold="true" ForeColor="Green"></asp:Label>
</asp:Content>
