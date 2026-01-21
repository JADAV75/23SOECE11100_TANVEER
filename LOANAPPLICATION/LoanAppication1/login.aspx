c<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>User Login</h1>
        <div>
            <label>
                <tr>
                    <td>Email: </td>
                    <td>
                        <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
                    </td>
                </tr>
                </br>
                <tr>
                    <td>pssword: </td>
                    <td>
                        <asp:TextBox ID="txtpassword" runat="server"></asp:TextBox>
                    </td>
                </tr>
                </tr>
            </label>
        </div>
        <asp:Button ID="signin" runat="server" OnClick="signin_Click" style="margin-bottom: 0px" Text="Sign in" Width="54px" />
        <asp:Button ID="reset" runat="server" OnClick="reset_Click" Text="Reset" />
    </form>
</body>
</html>

