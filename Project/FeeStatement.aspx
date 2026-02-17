<%@ Page Language="C#"
    AutoEventWireup="true"
    MasterPageFile="~/Site1.Master"
    CodeBehind="FeeStatement.aspx.cs"
    Inherits="Project.FeeStatement" %>

<asp:Content ID="c1" ContentPlaceHolderID="TitleContent" runat="server">
    View Fee Statement
</asp:Content>

<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

<style>
    /* ===== LOCAL PAGE STYLES (MATCH AdminViewfeeStatement) ===== */

    .form-title {
        text-align: center;
        font-size: 26px;
        font-weight: 600;
        margin-bottom: 30px;
        color: #333;
    }

    .form-row {
        display: flex;
        gap: 20px;
        flex-wrap: wrap;
        align-items: flex-end;
        margin-bottom: 25px;
    }

    .field {
        flex: 1;
        min-width: 260px;
    }

    label {
        font-weight: 600;
        margin-bottom: 8px;
        display: block;
        color: #444;
    }

    /* SAME TEXTBOX SIZE AS AdminViewfeeStatement */
    .input-box {
        width: 100%;
        padding: 12px;
        font-size: 15px;
        border-radius: 8px;
        border: 2px solid #dcdcdc;
        transition: 0.3s ease;
        box-sizing: border-box;
    }

    .input-box:focus {
        border-color: #1d976c;
        box-shadow: 0 0 0 3px rgba(29,151,108,0.15);
        outline: none;
    }

    .button-group {
        display: flex;
        gap: 12px;
    }

    .message {
        margin-bottom: 15px;
        font-weight: 600;
        color: red;
    }

    .back-link {
        display: inline-block;
        margin-top: 25px;
        font-weight: 600;
        color: #0d6efd;
        text-decoration: none;
    }

    .back-link:hover {
        text-decoration: underline;
    }

    @media (max-width: 700px) {
        .button-group {
            width: 100%;
        }
    }
</style>

<div class="form-container">

    <div class="form-title">
        View Fee Statement
    </div>

    <!-- INPUT ROW -->
    <div class="form-row">

        <div class="field">
            <label>Enter Registration No</label>
            <asp:TextBox ID="txtRegNo"
                runat="server"
                CssClass="input-box" />
        </div>

        <div class="button-group">
            <asp:Button ID="btnShow"
                runat="server"
                Text="Show Statement"
                CssClass="btn btn-primary"
                OnClick="btnShow_Click" />

            <asp:Button ID="BtnClear"
                runat="server"
                Text="Clear"
                CssClass="btn btn-danger"
                OnClick="BtnClear_Click" />
        </div>

    </div>

    <!-- MESSAGE -->
    <div class="message">
        <asp:Label ID="lblmessage" runat="server" />
    </div>

    <!-- GRID -->
    <asp:GridView ID="GridView1"
        runat="server"
        Width="100%"
        CellPadding="6"
        GridLines="None"
        ForeColor="#333333">

        <HeaderStyle BackColor="#1d976c"
            ForeColor="White"
            Font-Bold="True" />

        <RowStyle BackColor="#f9f9f9" />
        <AlternatingRowStyle BackColor="#eafaf4" />
        <SelectedRowStyle BackColor="#cceee0"
            Font-Bold="True" />
    </asp:GridView>

    <!-- BACK LINK -->
    <a href="AdminWelcome.aspx" class="back-link">
        ← Back to Admin Page
    </a>

</div>

</asp:Content>
