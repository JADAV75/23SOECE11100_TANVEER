<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            login page
            <br />
            <asp:Label ID="username" runat="server" Text="username"></asp:Label>
            <asp:TextBox ID="txtuname" runat="server" OnTextChanged="TextBox1_TextChanged" style="height: 25px"></asp:TextBox>
        </div>
        <asp:Label ID="Label2" runat="server" Text="password"></asp:Label>
        <asp:TextBox ID="Txtpass" runat="server"></asp:TextBox>
        <asp:Button ID="submit" runat="server" Text="submit" OnClick="submit_Click" />
    </form>
</body>
</html>
