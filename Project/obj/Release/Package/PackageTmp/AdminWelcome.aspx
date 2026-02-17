<%@ Page Title="Admin Dashboard"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="AdminWelcome.aspx.cs"
    Inherits="Project.WebForm1" %>

<asp:Content ID="c1" ContentPlaceHolderID="TitleContent" runat="server">
    Admin Dashboard
</asp:Content>

<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

    <style>
    .dashboard-container {
        max-width: 1000px;
        margin: 20px auto;
        padding: 20px 30px;
        background: #ffffff;
        border-radius: 14px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.12);
    }

    .dashboard-title {
        text-align: center;
        font-size: 26px;
        font-weight: 700;
        margin-bottom: 8px;
        color: #2c3e50;
    }

    .dashboard-message {
        text-align: center;
        margin-bottom: 20px;
        font-size: 15px;
        color: #1d976c;
        font-weight: 600;
    }

    .card-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 16px;
    }

    .dash-card {
        background: #f7f9fb;
        border-radius: 12px;
        padding: 18px 14px;
        text-align: center;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        transition: 0.2s ease;
    }

    .dash-card:hover {
        transform: translateY(-3px);
    }

    .dash-icon {
        font-size: 28px;
        margin-bottom: 8px;
    }

    .btn-dashboard {
        width: 100%;
        padding: 10px;
        font-size: 15px;
        font-weight: 600;
        border-radius: 8px;
        border: none;
        cursor: pointer;
        background: #1d976c;
        color: white;
    }

    .logout-area {
        text-align: center;
        margin-top: 18px;
    }

    .logout-link {
        color: #dc3545;
        font-weight: 600;
        font-size: 15px;
        text-decoration: none;
    }
</style>

<div class="dashboard-container">

    <h2 class="dashboard-title">Admin Dashboard</h2>

    <div class="dashboard-message">
        <asp:Label ID="lblmessage" runat="server"></asp:Label>
    </div>

    <div class="card-grid">

        <div class="dash-card">
            <div class="dash-icon">👨‍🎓</div>
            <asp:Button ID="Button1" runat="server"
                Text="Show All Students"
                CssClass="btn-dashboard"
                OnClick="Button1_Click" />
        </div>

        <div class="dash-card">
            <div class="dash-icon">➕</div>
            <asp:Button ID="Button2" runat="server"
                Text="Add Students"
                CssClass="btn-dashboard"
                OnClick="Registercourse_Click" />
        </div>

        <div class="dash-card">
            <div class="dash-icon">📄</div>
            <asp:Button ID="btnViewPaymentStatement" runat="server"
                Text="Payment Statement"
                CssClass="btn-dashboard"
                OnClick="btnViewPaymentStatement_Click" />
        </div>

        <div class="dash-card">
            <div class="dash-icon">💰</div>
            <asp:Button ID="btnViewDeuAmount" runat="server"
                Text="Due Amount"
                CssClass="btn-dashboard"
                OnClick="btnViewDeuAmount_Click" />
        </div>

    </div>

    <div class="logout-area">
        <asp:HyperLink ID="HyperLink8"
            runat="server"
            NavigateUrl="~/Login.aspx"
            CssClass="logout-link">
            Logout
        </asp:HyperLink>
    </div>

</div>

</asp:Content>
