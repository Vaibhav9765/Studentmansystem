<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="StuForgetPass.aspx.cs"
    Inherits="Project.StuForgetPass" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Reset Password</title>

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

    .container {
        width: 420px;
        background-color: #ffffff;
        border-radius: 12px;
        box-shadow: 0px 15px 35px rgba(0, 0, 0, 0.25);
        padding: 35px;
    }

    .title {
        text-align: center;
        font-size: 26px;
        font-weight: 600;
        margin-bottom: 25px;
        color: #333;
    }

    .label {
        font-weight: 600;
        margin-bottom: 6px;
        display: block;
    }

    .input-box {
        width: 100%;
        padding: 10px 12px;
        font-size: 15px;
        border-radius: 6px;
        border: 1px solid #ccc;
        margin-bottom: 4px;
        box-sizing: border-box;
    }

    .validator {
        color: red;
        font-size: 13px;
        margin-bottom: 10px;
        display: block;
    }

    .button-area {
        display: flex;
        gap: 12px;
        margin-top: 10px;
    }

    .btn {
        width: 48%;
        padding: 10px;
        font-size: 15px;
        font-weight: 600;
        border-radius: 6px;
        border: none;
        cursor: pointer;
    }

    .btn-primary {
        background-color: #2a5298;
        color: white;
    }

    .btn-danger {
        background-color: #dc3545;
        color: white;
    }

    .message {
        text-align: center;
        margin-top: 15px;
        font-size: 14px;
        color: red;
    }

    .back-link {
        display: block;
        text-align: center;
        margin-top: 12px;
        font-weight: 600;
        text-decoration: none;
        color: #2a5298;
    }

    .back-link:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>
<form id="form1" runat="server" autocomplete="off">

    <div class="container">

        <div class="title">Student Reset Password</div>

        <!-- NAME -->
        <label class="label">Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="input-box" autocomplete="off" />
        <asp:RequiredFieldValidator
            ID="rfvName"
            runat="server"
            ControlToValidate="txtName"
            ErrorMessage="Name is required"
            CssClass="validator"
            Display="Dynamic" />

        <!-- EMAIL -->
        <label class="label">Email ID</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box" autocomplete="off" />
        <asp:RequiredFieldValidator
            ID="rfvEmail"
            runat="server"
            ControlToValidate="txtEmail"
            ErrorMessage="Email is required"
            CssClass="validator"
            Display="Dynamic" />
        <asp:RegularExpressionValidator
            ID="revEmail"
            runat="server"
            ControlToValidate="txtEmail"
            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
            ErrorMessage="Enter a valid email address"
            CssClass="validator"
            Display="Dynamic" />

        <!-- NEW PASSWORD -->
        <label class="label">New Password</label>
        <asp:TextBox ID="txtNewPassword"
            runat="server"
            TextMode="Password"
            CssClass="input-box"
            autocomplete="new-password" />
        <asp:RequiredFieldValidator
            ID="rfvNewPass"
            runat="server"
            ControlToValidate="txtNewPassword"
            ErrorMessage="New Password is required"
            CssClass="validator"
            Display="Dynamic" />
        <asp:RegularExpressionValidator
            ID="revNewPass"
            runat="server"
            ControlToValidate="txtNewPassword"
            ValidationExpression="^.{4,}$"
            ErrorMessage="Password must be at least 6 characters"
            CssClass="validator"
            Display="Dynamic" />

        <!-- BUTTONS -->
        <div class="button-area">
            <asp:Button ID="btnReset"
                runat="server"
                Text="Reset"
                CssClass="btn btn-primary"
                OnClick="btnReset_Click" />

            <asp:Button ID="btnClear"
                runat="server"
                Text="Clear"
                CssClass="btn btn-danger"
                CausesValidation="false"
                OnClick="btnClear_Click" />
        </div>

        <div class="message">
            <asp:Label ID="lblMessage" runat="server" />
        </div>

        <!-- 🔙 Back to Login -->
        <asp:HyperLink ID="hlBackToLogin"
            runat="server"
            NavigateUrl="~/StudentLoginform.aspx"
            CssClass="back-link">
            ← Back to Login
        </asp:HyperLink>

    </div>

</form>

<!-- Hard stop for browser autofill -->
<script>
    window.addEventListener('load', function () {
        const inputs = document.querySelectorAll('input[type="text"], input[type="password"]');
        inputs.forEach(i => i.value = '');
    });
</script>

</body>
</html>
