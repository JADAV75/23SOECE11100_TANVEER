<%@ Page Language="C#" AutoEventWireup="true" CodeFile="mathopreation.aspx.cs" Inherits="mathopreation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="Label1" runat="server" Text="no:1"></asp:Label>
            <asp:TextBox ID="t1" runat="server"></asp:TextBox>
            <br />
            <br />
            <asp:Label ID="Label2" runat="server" Text="no2"></asp:Label>
         
            <asp:TextBox ID="t2" runat="server"></asp:TextBox>
            <br />
            <br />
            <asp:Label ID="Label3" runat="server" Text="result"></asp:Label>

            <asp:Label ID="lBlable" runat="server" Text="0"></asp:Label>
            <br />
            <asp:Button ID="btn1" runat="server" Text="Add" OnClick="btn1_Click1"  />
            <asp:Button ID="btn2" runat="server" Text="Subtract" OnClick="btn2_Click"  />
            <asp:Button ID="btn3" runat="server" Text="Multiply" OnClick="btn3_Click" />
            <asp:Button ID="btn4" runat="server" Text="Divide" OnClick="btn4_Click"/>
            <br />
            
        </div>
    </form>
    <p>
        &nbsp;</p>
</body>
</html>
