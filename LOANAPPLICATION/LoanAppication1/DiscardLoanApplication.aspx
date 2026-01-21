<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="DiscardLoanApplication.aspx.cs" Inherits="DiscardLoanApplication" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

    <center>
        <h2>DISCARD LOAN APPLICATION</h2>
    </center>
    <br />


    Loan No :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;
    <asp:TextBox ID="ln" runat="server"></asp:TextBox>
    <asp:RequiredFieldValidator
        ControlToValidate="san"
        ErrorMessage="Loan No is required"
        ForeColor="Red"
        runat="server" />
    <asp:Button ID="gld" runat="server" Text="Get Loan Details" />
    <br />
    <br />
    Saving Account No :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:TextBox ID="san" runat="server"></asp:TextBox>
    <asp:RequiredFieldValidator
        ControlToValidate="san"
        ErrorMessage="Account No is required"
        ForeColor="Red"
        runat="server" />
    <br />
    <br />

    Account Holder Name :&nbsp;&nbsp;
    <asp:TextBox ID="ahn" runat="server"></asp:TextBox>
    <asp:RequiredFieldValidator
        ControlToValidate="ahn"
        ErrorMessage="Holder name is required"
        ForeColor="Red"
        runat="server" />
    <br />
    <br />

    Loan Category :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:DropDownList ID="ddloancategory" runat="server">

        <asp:ListItem>Property Loan</asp:ListItem>
        <asp:ListItem>Education Loan</asp:ListItem>
    </asp:DropDownList>
    <asp:RequiredFieldValidator
        ControlToValidate="ddloancategory"
        InitialValue=""
        ErrorMessage="Loan category is required"
        ForeColor="Red"
        runat="server" />
    <br />
    <br />

    Loan Type :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:DropDownList ID="ddloantype" runat="server">

        <asp:ListItem>Fixed Rate</asp:ListItem>
        <asp:ListItem>Variable</asp:ListItem>
    </asp:DropDownList>
    <asp:RequiredFieldValidator
        ControlToValidate="ddloantype"
        InitialValue=""
        ErrorMessage="Loan type is required"
        ForeColor="Red"
        runat="server" />
    <br />
    <br />

    Loan Issue Date : &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:TextBox ID="lid" runat="server" TextMode="Date"></asp:TextBox>

    <asp:RequiredFieldValidator
        ControlToValidate="lid"
        ErrorMessage="Issue Date is required"
        ForeColor="Red"
        runat="server" />

    <asp:CompareValidator
        ControlToValidate="lid"
        Operator="DataTypeCheck"
        Type="Date"
        ErrorMessage="Invalid date you entered"
        ForeColor="Red"
        runat="server" />

    <br />
    <br />

    Loan Amount :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:TextBox ID="la" runat="server"></asp:TextBox>

    <asp:RequiredFieldValidator
        ControlToValidate="la"
        ErrorMessage="Amount is required"
        ForeColor="Red"
        runat="server" />

    <asp:RangeValidator
        ControlToValidate="la"
        MinimumValue="50000"
        MaximumValue="2000000"
        Type="Integer"
        ErrorMessage="Amount must be within 50000 to 2000000"
        ForeColor="Red"
        runat="server" />
    <br />
    <br />

    Current Address :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:TextBox ID="ca" runat="server" TextMode="MultiLine"></asp:TextBox>
    <asp:RequiredFieldValidator
        ControlToValidate="ca"
        ErrorMessage="Address is required"
        ForeColor="Red"
        runat="server" />
    <br />
    <br />

    Loan Remarks :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;                 
    <asp:TextBox ID="r" runat="server" TextMode="MultiLine"></asp:TextBox>
    <asp:RequiredFieldValidator
        ControlToValidate="r"
        ErrorMessage="Remarks is required"
        ForeColor="Red"
        runat="server" />
    <br />
    <br />

    <center>
        <asp:Button ID="Discard" runat="server"
            Text="Discard Application"
            Width="220px" />
        <asp:CustomValidator ID="CustomValidator1" runat="server" EnableClientScript="False" ErrorMessage="Record Removed Successfully" ForeColor="Green"></asp:CustomValidator>
    </center>

</asp:Content>