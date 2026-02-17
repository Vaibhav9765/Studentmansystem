<%@ Page Title="View Payment Statement"
    Language="C#"
    MasterPageFile="~/Studentdash.master"
    AutoEventWireup="true"
    CodeBehind="ViewPaymentStatement.aspx.cs"
    Inherits="Project.ViewPaymentStatement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
    .page-container {
        max-width: 1100px;
        margin: 30px auto;
        background: #ffffff;
        border-radius: 14px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        padding: 25px;
    }

    .page-title {
        text-align: center;
        font-size: 26px;
        font-weight: 700;
        margin-bottom: 8px;
    }

    .sub-title {
        text-align: center;
        color: #1d976c;
        font-weight: 600;
        margin-bottom: 20px;
    }

    /* GridView Theme */
    .gv {
        width: 100%;
        border-collapse: collapse;
        font-family: "Segoe UI", Arial;
    }

    .gv th {
        background: #1d976c;
        color: #fff;
        padding: 10px;
        text-align: left;
        font-weight: 600;
    }

    .gv td {
        padding: 10px;
        border-bottom: 1px solid #e6e6e6;
        color: #333;
    }

    .gv tr:nth-child(even) td {
        background: #f3fbf8;
    }

    .gv tr:hover td {
        background: #e8f6f1;
    }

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
</style>

<div class="page-container">

    <div class="page-title">Payment Statement</div>

    <div class="sub-title">
        <asp:Label ID="lblName" runat="server"></asp:Label>
    </div>

    <asp:GridView ID="GridView1" runat="server" 
        CssClass="gv"
        AutoGenerateColumns="true"
        GridLines="None">
    </asp:GridView>

    <div style="text-align:center;">
        <asp:HyperLink ID="HyperLink6" runat="server" NavigateUrl="~/Welcome.aspx" CssClass="back-link">
            ← Back to Dashboard
        </asp:HyperLink>
    </div>

</div>

</asp:Content>
