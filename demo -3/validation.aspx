<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="validation.aspx.cs"
    Inherits="validation" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration Form</title>

    <style>
        body {
            margin: 0;
            padding: 0;
             background: linear-gradient(to right, #56ab2f, #a8e063);
    font-family: Arial;
            font-family: Arial;
        }

        .card {
            width: 400px;
            margin: 60px auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #5a3dbb;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }

        input[type=text],
        input[type=password] {
            width: 100%;
            padding: 8px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        .btn {
            width: 100%;
            padding: 10px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }

        .btn:hover {
            background: #5a67d8;
        }

        .error {
            color: red;
            font-size: 13px;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="card">
        <h2>Registration Form</h2>

        <div class="form-group">
            <label>Name</label>
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator CssClass="error"
                runat="server"
                ControlToValidate="txtName"
                ErrorMessage="Name is required" />
        </div>

        <div class="form-group">
            <label>Age</label>
            <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
            <asp:RangeValidator CssClass="error"
                runat="server"
                ControlToValidate="txtAge"
                MinimumValue="18"
                MaximumValue="60"
                Type="Integer"
                ErrorMessage="Age must be 18 to 60" />
        </div>

        <div class="form-group">
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            <asp:RegularExpressionValidator CssClass="error"
                runat="server"
                ControlToValidate="txtEmail"
                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                ErrorMessage="Invalid email format" />
        </div>

        <div class="form-group">
            <label>Password</label>
            <asp:TextBox ID="txtPass" runat="server" TextMode="Password"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Confirm Password</label>
            <asp:TextBox ID="txtCpass" runat="server" TextMode="Password"></asp:TextBox>
            <asp:CompareValidator CssClass="error"
                runat="server"
                ControlToValidate="txtCpass"
                ControlToCompare="txtPass"
                ErrorMessage="Password does not match" />
        </div>

        <div class="form-group">
            <label>Mobile Number</label>
            <asp:TextBox ID="txtMobile" runat="server"></asp:TextBox>
            <asp:CustomValidator CssClass="error"
                runat="server"
                ControlToValidate="txtMobile"
                OnServerValidate="cvMobile_ServerValidate"
                ErrorMessage="Enter 10 digit mobile number" />
        </div>

        <asp:Button ID="btnSubmit" runat="server" Text="Register" CssClass="btn" />

        <asp:ValidationSummary CssClass="error" runat="server" />

    </div>

</form>

</body>
</html>
