<%@ Page Title="Welcome"
    Language="C#"
    MasterPageFile="~/Studentdash.master"
    AutoEventWireup="true"
    CodeBehind="Welcome.aspx.cs"
    Inherits="Project.Welcome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .dashboard-container {
        max-width: 1100px;
        margin: 40px auto;
        padding: 40px;
        background: #ffffff;
        border-radius: 16px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.15);
    }

    .dashboard-title {
        text-align: center;
        margin-bottom: 10px;
        font-size: 30px;
        font-weight: bold;
    }

    .dashboard-message {
        text-align: center;
        margin-bottom: 30px;
        font-size: 18px;
        color: #1d976c;
        font-weight: 500;
    }

    .button-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 25px;
    }

    .btn-dashboard {
        padding: 18px;
        font-size: 17px;
        font-weight: 600;
        border-radius: 10px;
        border: none;
        cursor: pointer;
        background: #1d976c;
        color: white;
        transition: 0.3s ease;
    }

    .btn-dashboard:hover {
        background: #157a55;
        transform: scale(1.03);
    }

    @media (max-width: 600px) {
        .button-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="dashboard-container">

    <h2 class="dashboard-title">
        Welcome to Student Dashboard
    </h2>

    <div class="dashboard-message">
        <asp:Label ID="lblmessage" runat="server" />
    </div>

    <div class="button-grid">

        <asp:Button ID="btnDetails"
            runat="server"
            Text="See Profile"
            CssClass="btn-dashboard"
            OnClick="btnDetails_Click" />

        <asp:Button ID="btnDeu"
            runat="server"
            Text="View Due Amount"
            CssClass="btn-dashboard"
            OnClick="btnDeu_Click" />

        <asp:Button ID="btnFees"
            runat="server"
            Text="View Fee Statement"
            CssClass="btn-dashboard"
            OnClick="btnFees_Click" />

        <!-- ✅ FIXED LOGOUT BUTTON -->
        <asp:Button ID="btnEX"
            runat="server"
            Text="Logout"
            CssClass="btn-dashboard"
            OnClick="btnLogout_Click" />
    </div>

</div>

</asp:Content>
