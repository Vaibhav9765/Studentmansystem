<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/StudentDash.Master"
    CodeBehind="ViewdeuStudent.aspx.cs"
    Inherits="Project.ViewdeuStudent" %>

<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

<style type="text/css">
    /* Existing styles (unchanged) */
    .container {
        width: 600px;
        margin: 60px auto;
        background: #ffffff;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        text-align: center;
        animation: popIn 0.6s ease-out;
    }

    .title {
        font-size: 24px;
        font-weight: bold;
        margin-bottom: 25px;
        color: #333;
    }

    .info-label {
        font-size: 18px;
        margin: 15px 0;
        opacity: 0;                 
        animation: reveal 0.6s ease forwards;
    }

    .info-label:nth-child(2) { animation-delay: 0.1s; }
    .info-label:nth-child(3) { animation-delay: 0.25s; }
    .info-label:nth-child(4) { animation-delay: 0.4s; }
    .info-label:nth-child(5) { animation-delay: 0.55s; }

    /* Back to Dashboard style (copied exact from Payment Statement page) */
    .back-link {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        font-weight: 600;
        color: #1d976c;
    }

    .back-link:hover {
        text-decoration: underline;
    }

    /* Animations */
    @keyframes popIn {
        from {
            opacity: 0;
            transform: translateY(20px) scale(0.98);
        }
        to {
            opacity: 1;
            transform: translateY(0) scale(1);
        }
    }

    @keyframes reveal {
        from {
            opacity: 0;
            transform: translateY(10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>

<div class="container">

    <div class="title">
        Show Due Amount
    </div>

    <div class="info-label">
        👤 <strong>Student Name:</strong>
        <asp:Label ID="lblStudent" runat="server" ForeColor="Blue" Text=""></asp:Label>
    </div>

    <div class="info-label">
        💼 <strong>Final Fee:</strong>
        <asp:Label ID="lblfinalfee" runat="server" ForeColor="Blue" Text=""></asp:Label>
    </div>

    <div class="info-label">
        ✅ <strong>Paid:</strong>
        <asp:Label ID="lblFeePaid" runat="server" ForeColor="Green" Text=""></asp:Label>
    </div>

    <div class="info-label">
        ⚠️ <strong>Due:</strong>
        <asp:Label ID="lblDeu" runat="server" ForeColor="Red" Text=""></asp:Label>
    </div>

    <!-- 🔽 Back link placed exactly at bottom of container -->
    <div style="text-align:center; margin-top: 16px;">
        <asp:HyperLink ID="HyperLink6" runat="server" NavigateUrl="~/Welcome.aspx" CssClass="back-link">
            ← Back to Dashboard
        </asp:HyperLink>
    </div>

</div>

</asp:Content>
