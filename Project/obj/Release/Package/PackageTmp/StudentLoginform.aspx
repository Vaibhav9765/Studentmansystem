<%@ Page Title="Student Login" Language="C#"
    AutoEventWireup="true"
    CodeBehind="StudentLoginform.aspx.cs"
    Inherits="Project.StudentLoginform" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Login</title>

<style type="text/css">
    body {
        margin: 0;
        padding: 0;
        font-family: "Segoe UI", Arial, sans-serif;
        height: 100vh;
        background: linear-gradient(135deg, #1e3c72, #2a5298);
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .top-right {
        position: absolute;
        top: 20px;
        right: 30px;
    }

    .login-container {
        width: 420px;
        background-color: #ffffff;
        border-radius: 12px;
        box-shadow: 0px 15px 35px rgba(0, 0, 0, 0.25);
        padding: 35px;
    }

    .login-title {
        text-align: center;
        font-size: 28px;
        font-weight: 600;
        color: #333;
        margin-bottom: 30px;
    }

    .label {
        font-size: 15px;
        font-weight: 600;
        color: #444;
        display: block;
        margin-bottom: 6px;
    }

    .input-box {
        width: 100%;
        padding: 10px 12px;
        font-size: 15px;
        border-radius: 6px;
        border: 1px solid #ccc;
        box-sizing: border-box;
        margin-bottom: 4px;
    }

    .validator {
        color: red;
        font-size: 13px;
        display: block;
        margin-bottom: 8px;
    }

    .button-area {
        display: flex;
        gap: 12px;
        justify-content: center;
        padding-top: 15px;
    }

    .btn {
        padding: 10px 18px;
        font-size: 15px;
        font-weight: 600;
        border-radius: 6px;
        border: none;
        cursor: pointer;
        width: 48%;
    }

    .btn-login {
        background-color: #2a5298;
        color: white;
    }

    .btn-register {
        background-color: #28a745;
        color: white;
    }

    .btn-admin {
        background-color: #ffffff;
        color: #2a5298;
        border: 2px solid #ffffff;
        padding: 8px 16px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
    }

    .message {
        text-align: center;
        margin-top: 15px;
        font-size: 14px;
        color: red;
    }
</style>
</head>

<body>
<form id="form1" runat="server" autocomplete="off">

    <div class="top-right">
        <asp:HyperLink ID="hlAdminLogin"
            runat="server"
            NavigateUrl="~/Login.aspx"
            CssClass="btn-admin">
            Admin Login
        </asp:HyperLink>
    </div>

    <div class="login-container">

        <div class="login-title">Student Login</div>

        <!-- Registration No -->
        <label class="label">Registration No</label>
        <asp:TextBox ID="txtRegNo"
            runat="server"
            CssClass="input-box"
            placeholder="Enter Reg No"
            autocomplete="off" />

        <asp:RequiredFieldValidator
            ID="rfvRegNo"
            runat="server"
            ControlToValidate="txtRegNo"
            ErrorMessage="Registration No is required"
            CssClass="validator"
            Display="Dynamic" />

        <asp:RegularExpressionValidator
            ID="revRegNo"
            runat="server"
            ControlToValidate="txtRegNo"
            ValidationExpression="^\d+$"
            ErrorMessage="Registration No must contain only numbers"
            CssClass="validator"
            Display="Dynamic" />

        <!-- Password -->
        <label class="label">Password</label>
        <asp:TextBox ID="txtPassword"
            runat="server"
            TextMode="Password"
            CssClass="input-box"
            placeholder="Enter Password"
            autocomplete="new-password" />

        <asp:RequiredFieldValidator
            ID="rfvPassword"
            runat="server"
            ControlToValidate="txtPassword"
            ErrorMessage="Password is required"
            CssClass="validator"
            Display="Dynamic" />

        <div class="button-area">
            <asp:Button ID="btnLogin"
                runat="server"
                Text="Login"
                CssClass="btn btn-login"
                OnClick="btnLogin_Click" />

            <asp:Button ID="BtnReg"
                runat="server"
                Text="Forget Password"
                CssClass="btn btn-register"
                OnClick="BtnReg_Click"
                CausesValidation="false" />
        </div>

        <div class="message">
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </div>

    </div>

</form>
</body>
</html>
