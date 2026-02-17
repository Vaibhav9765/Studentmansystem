<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ForgetPassword.aspx.cs"
    Inherits="Project.ForgetPassword" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Forget Password</title>

    <style>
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

        .form-container {
            width: 420px;
            background: #ffffff;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.25);
            padding: 35px;
        }

        .form-title {
            text-align: center;
            font-size: 26px;
            font-weight: 600;
            margin-bottom: 25px;
            color: #333;
        }

        label {
            font-weight: 600;
            margin-bottom: 6px;
            display: block;
            color: #444;
        }

        .input-box {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            border-radius: 8px;
            border: 2px solid #dcdcdc;
            margin-bottom: 12px;
            transition: 0.3s;
            box-sizing: border-box;
        }

        .input-box:focus {
            border-color: #1d976c;
            box-shadow: 0 0 0 3px rgba(29,151,108,0.15);
            outline: none;
        }

        .button-area {
            display: flex;
            gap: 12px;
            margin-top: 10px;
        }

        .btn {
            flex: 1;
            padding: 12px;
            font-size: 15px;
            font-weight: 600;
            border-radius: 8px;
            border: none;
            cursor: pointer;
        }

        .btn-primary {
            background-color: #1d976c;
            color: white;
        }

        .btn-primary:hover {
            background-color: #15845d;
        }

        .btn-danger {
            background-color: #dc3545;
            color: white;
        }

        .btn-danger:hover {
            background-color: #c82333;
        }

        .error {
            color: red;
            font-size: 13px;
            margin-bottom: 8px;
            display: block;
        }

        .message {
            text-align: center;
            margin-top: 15px;
            font-weight: 600;
        }
    </style>
</head>

<body>
<form id="form1" runat="server" autocomplete="off">

    <div class="form-container">

        <div class="form-title">
            Reset Password
        </div>

        <asp:ValidationSummary runat="server"
            CssClass="error"
            HeaderText="Please fix the following errors:" />

        <!-- USERNAME -->
        <label>User Name</label>
        <asp:TextBox ID="txtUserName" runat="server"
            CssClass="input-box" autocomplete="off" />

        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtUserName"
            ErrorMessage="Username required"
            CssClass="error" />

        <!-- SECURITY QUESTION -->
        <label>Security Question</label>
        <asp:DropDownList ID="DropDownQuestion" runat="server" CssClass="input-box">
            <asp:ListItem Text="Security Question ?" Value=""></asp:ListItem>
            <asp:ListItem Text="Who Is Your Favourite Celebrity ?" 
                          Value="Who Is Your Favourite Celebrity ?"></asp:ListItem>
            <asp:ListItem Text="Who Is Your Best Friend ?" 
                          Value="Who Is Your Best Friend ?"></asp:ListItem>
            <asp:ListItem Text="What Is Your Favourite Color ?" 
                          Value="What Is Your Favourite Color ?"></asp:ListItem>
        </asp:DropDownList>

        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="DropDownQuestion"
            InitialValue=""
            ErrorMessage="Please select a security question"
            CssClass="error" />

        <!-- ANSWER -->
        <label>Answer</label>
        <asp:TextBox ID="txtAnswer" runat="server"
            CssClass="input-box" autocomplete="off" />

        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtAnswer"
            ErrorMessage="Answer required"
            CssClass="error" />

        <!-- NEW PASSWORD -->
        <label>New Password</label>
        <asp:TextBox ID="txtNewPassword" runat="server"
            TextMode="Password"
            CssClass="input-box"
            autocomplete="new-password" />

        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtNewPassword"
            ErrorMessage="New password required"
            CssClass="error" />

        <!-- BUTTONS -->
        <div class="button-area">
            <asp:Button ID="btnReset" runat="server"
                Text="Reset Password"
                CssClass="btn btn-primary"
                OnClick="btnReset_Click" />

            <asp:Button ID="btnClear" runat="server"
                Text="Clear"
                CssClass="btn btn-danger"
                CausesValidation="false"
                OnClick="btnClear_Click" />
        </div>

        <div class="message">
            <asp:Label ID="lblMessage" runat="server" />
        </div>

    </div>

</form>
</body>
</html>
