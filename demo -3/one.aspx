<%@ Page Language="C#" AutoEventWireup="true" CodeFile="one.aspx.cs" Inherits="one_aspx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <asp:MultiView ID="MultiView2" runat="server" ActiveViewIndex="0">
           <asp:View ID="View2" runat="server">
               hi this from view 1<br />
               <asp:Button ID="nextbtn" runat="server" OnClick="nextbtn_Click" Text="next" />
           </asp:View>
           <asp:View ID="View3" runat="server">
               this is second view<br />
               <asp:Button ID="pbtn" runat="server" Text="previous" OnClick="pbtn_Click" />
               <asp:Button ID="btnnext" runat="server" Text="next" OnClick="btnnext_Click" />
           </asp:View>
            <asp:View ID="View4" runat="server">
    this is third view<br />
    <asp:Button ID="Button2" runat="server" Text="previous" OnClick="Button2_Click1" />
</asp:View>
       </asp:MultiView>
        </div>
</body>
</html>
<asp:AdRotator runat="server" AdvertisementFile="~/XMLFile2.xml" OnAdCreated="Unnamed1_AdCreated"></asp:AdRotator>
    <p>
        <asp:FileUpload ID="FileUpload1" runat="server" style="height: 25px" />
    </p>
    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Button" />
    <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
    <p>
        &nbsp;</p>
    <p>
        <asp:Button ID="btn2" runat="server" Text="next" OnClick="btn2_Click" />
    </p>
    </form>

