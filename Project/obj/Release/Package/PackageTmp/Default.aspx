<%@ Page Title="Admin Login" Language="C#"
    AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="Project.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login</title>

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

        /* 🔵 Top Right Student Button */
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
            margin-bottom: 6px;
            display: block;
        }

        .input-box {
            width: 100%;
            padding: 10px 12px;
            font-size: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
            margin-bottom: 6px;
            box-sizing: border-box;
        }

        .button-area {
            display: flex;
            gap: 12px;
        }

        .btn {
            padding: 10px 18px;
            font-size: 15px;
            font-weight: 600;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            display: inline-block;
        }

        .btn-login {
            background-color: #2a5298;
            color: white;
            width: 48%;
        }

        .btn-signup {
            background-color: #28a745;
            color: white;
            width: 48%;
            text-decoration: none;
            line-height: 38px;
        }

        .btn-student {
            background-color: #ffffff;
            color: #2a5298;
            border: 2px solid #ffffff;
        }

        .btn-student:hover {
            background-color: #2a5298;
            color: white;
        }

        .error {
            color: red;
            font-size: 13px;
            margin-bottom: 10px;
            display: block;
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
<form id="form1" runat="server">

    <!-- 🔵 Student Login Top Right -->
    <div class="top-right">
        <asp:HyperLink ID="hlStudentLogin"
            runat="server"
            NavigateUrl="~/StudentLoginform.aspx"
            CssClass="btn btn-student">
            Student Login
        </asp:HyperLink>
    </div>

    <div class="login-container">

        <div class="login-title">Admin Login</div>

        <asp:ValidationSummary
            runat="server"
            CssClass="error"
            HeaderText="Please fix the following:" />

        <label class="label">User ID</label>
        <asp:TextBox ID="txtUserId"
            runat="server"
            CssClass="input-box"
            autocomplete="off"
            placeholder="Enter User ID" />

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtUserId"
            ErrorMessage="User ID is required"
            CssClass="error" />

        <label class="label">Password</label>
        <asp:TextBox ID="txtPassword"
            runat="server"
            TextMode="Password"
            CssClass="input-box"
            autocomplete="new-password"
            placeholder="Enter Password" />

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtPassword"
            ErrorMessage="Password is required"
            CssClass="error" />

        <div class="button-area">
            <asp:Button ID="btnLogin"
                runat="server"
                Text="Login"
                CssClass="btn btn-login"
                OnClick="btnLogin_Click" />

            <asp:HyperLink ID="HyperLink1"
                runat="server"
                NavigateUrl="~/SignIn.aspx"
                CssClass="btn btn-signup">
                Sign Up
            </asp:HyperLink>
        </div>

        <div style="text-align:center; margin-top:12px;">
            <asp:HyperLink ID="hlForgotPassword"
                runat="server"
                NavigateUrl="~/ForgetPassword.aspx">
                Forgot Password?
            </asp:HyperLink>
        </div>

        <div class="message">
            <asp:Label ID="lblmessage" runat="server"></asp:Label>
        </div>

    </div>

</form>
</body>
</html>
