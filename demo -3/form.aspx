<%@ Page Language="C#" AutoEventWireup="true" CodeFile="form.aspx.cs" Inherits="form" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
          <h3>1) ViewState Example</h3>
        <asp:TextBox ID="TextBox1" runat="server" AutoPostBack="true"
            OnTextChanged="TextBox1_TextChanged"></asp:TextBox>
        <br />
        <asp:Label ID="lbviewstate" runat="server"></asp:Label>

        <hr />

        <h3>2) HiddenField Example</h3>
        <asp:HiddenField ID="HiddenField1" runat="server" />
        <br />
        <asp:Button ID="Button1" runat="server" Text="Store Hidden Value"
            OnClick="Button1_Click" />
        <br />
        <asp:Label ID="lblHidden" runat="server"></asp:Label>

        <hr />
           <h3>3) Cookies Example</h3>
        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        <br />
        <asp:Button ID="Button2" runat="server" Text="Create Cookie"
            OnClick="Button2_Click" />
        <asp:Button ID="Button3" runat="server" Text="Reset Cookie"
            OnClick="Button3_Click" />
        <br />
        <asp:Label ID="Label4" runat="server"></asp:Label>

        <hr />


            4) query string example</p>
        <p>
            //Data passed through URL</p>
        <p>
            <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
&nbsp;<asp:Button ID="Button5" runat="server" Text="send via qurey string" />
&nbsp;<asp:Label ID="Label5" runat="server" Text="querylable"></asp:Label>
        </p>
        <p>
            &nbsp;</p>
        <p>
            &nbsp;</p>
        <p>
            &nbsp;</p>

    </form>
</body>
</html>
