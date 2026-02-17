<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="SignIn.aspx.cs"
    Inherits="Project.SignIn" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sign Up</title>

    <style type="text/css">
        /* ===== Page Background ===== */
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

        /* ===== Card ===== */
        .login-container {
            width: 420px;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0px 15px 35px rgba(0, 0, 0, 0.25);
            padding: 35px;
        }

        /* ===== Title ===== */
        .login-title {
            text-align: center;
            font-size: 28px;
            font-weight: 600;
            color: #333;
            margin-bottom: 30px;
        }

        /* ===== Labels ===== */
        .label {
            font-size: 15px;
            font-weight: 600;
            color: #444;
            margin-bottom: 6px;
            display: block;
        }

        /* ===== Inputs ===== */
        .input-box {
            width: 100%;
            padding: 10px 12px;
            font-size: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
            margin-bottom: 6px;
            box-sizing: border-box;
        }

        .input-box:focus {
            border-color: #2a5298;
            outline: none;
        }

        /* ===== Buttons ===== */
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
            text-align: center;
        }

        .btn-login {
            background-color: #2a5298;
            color: white;
        }

        .btn-login:hover {
            background-color: #1e3c72;
        }

        .btn-clear {
            background-color: #dc3545;
            color: white;
        }

        .btn-clear:hover {
            background-color: #b52a37;
        }

        /* ===== Validation ===== */
        .error {
            color: red;
            font-size: 13px;
            margin-bottom: 8px;
            display: block;
        }

        /* ===== Message ===== */
        .message {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
            color: green;
        }

        .link {
            text-align: center;
            margin-top: 15px;
        }

        .link a {
            text-decoration: none;
            color: #2a5298;
            font-weight: 600;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="login-container">

        <div class="login-title">Sign Up</div>

        <!-- VALIDATION SUMMARY -->
        <asp:ValidationSummary
            runat="server"
            CssClass="error"
            HeaderText="Please fix the following:" />

        <!-- USER ID -->
        <label class="label">User ID</label>
        <asp:TextBox ID="txtUserId"
            runat="server"
            CssClass="input-box"
            placeholder="Enter User ID" />

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtUserId"
            ErrorMessage="User ID is required"
            CssClass="error" />

        <!-- PASSWORD -->
        <label class="label">Password</label>
        <asp:TextBox ID="txtpassword"
            runat="server"
            TextMode="Password"
            CssClass="input-box"
            autocomplete="new-password"
            placeholder="Enter Password" />

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtpassword"
            ErrorMessage="Password is required"
            CssClass="error" />

        <!-- NAME -->
        <label class="label">Name</label>
        <asp:TextBox ID="txtName"
            runat="server"
            CssClass="input-box"
            placeholder="Enter Name" />

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtName"
            ErrorMessage="Name is required"
            CssClass="error" />

        <!-- SECURITY QUESTION -->
        <label class="label">Security Question</label>
        <asp:DropDownList ID="DropDownList1"
            runat="server"
            CssClass="input-box">
            <asp:ListItem Value="">-- Select Question --</asp:ListItem>
            <asp:ListItem>What Is Your Favourite Color ?</asp:ListItem>
            <asp:ListItem>Who Is Your Favourite Celebrity ?</asp:ListItem>
            <asp:ListItem>Who Is Your Best Friend ?</asp:ListItem>
        </asp:DropDownList>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="DropDownList1"
            InitialValue=""
            ErrorMessage="Select a security question"
            CssClass="error" />

        <!-- ANSWER -->
        <label class="label">Answer</label>
        <asp:TextBox ID="txtAnswer"
            runat="server"
            CssClass="input-box"
            placeholder="Enter Answer" />

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtAnswer"
            ErrorMessage="Answer is required"
            CssClass="error" />

        <!-- BUTTONS -->
        <div class="button-area">
            <asp:Button ID="BtnSubmit"
                runat="server"
                Text="Submit"
                CssClass="btn btn-login"
                OnClick="BtnSubmit_Click" />

            <asp:Button ID="BtnClear"
                runat="server"
                Text="Clear"
                CssClass="btn btn-clear"
                CausesValidation="false"
                OnClick="BtnClear_Click" />
        </div>

        <!-- MESSAGE -->
        <div class="message">
            <asp:Label ID="lblmessage" runat="server"></asp:Label>
        </div>

        <!-- LOGIN LINK -->
        <div class="link">
            <asp:HyperLink ID="HyperLink1"
                runat="server"
                NavigateUrl="~/Login.aspx">
                Go to Login
            </asp:HyperLink>
        </div>

    </div>

</form>
</body>
</html>
