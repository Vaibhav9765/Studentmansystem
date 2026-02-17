<%@ Page Title="View Due Amount"
    Language="C#"
    AutoEventWireup="true"
    MasterPageFile="~/Site1.Master"
    CodeBehind="AdminViewfeeStatement.aspx.cs"
    Inherits="Project.WebForm2" %>

<asp:Content ID="c1" ContentPlaceHolderID="TitleContent" runat="server">
    View Due Amount
</asp:Content>

<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

<div class="form-container">

    <h2 style="text-align:center; margin-bottom:30px;">
        View Due Amount
    </h2>

    <!-- REG NO -->
    <div style="margin-bottom:25px;">
        <label style="font-weight:600;">Registration No</label>
        <asp:TextBox ID="txtRegNo" runat="server"
            style="width:100%; padding:12px; border-radius:8px; border:2px solid #dcdcdc;" />
    </div>

    <!-- SHOW BUTTON -->
    <div style="text-align:center; margin-bottom:20px;">
        <asp:Button ID="BtnShow" runat="server"
            Text="Show"
            CssClass="btn btn-primary"
            OnClick="BtnShow_Click" />
    </div>

    <!-- ERROR MESSAGE -->
    <div style="color:#dc3545; font-weight:600; margin-bottom:15px;">
        <asp:Label ID="lblStudentResult" runat="server" />
    </div>

    <!-- STUDENT DETAILS -->
    <div style="margin-bottom:10px; font-weight:600; color:#0d6efd;">
        <asp:Label ID="lblStudentName" runat="server" />
    </div>

    <div style="margin-bottom:10px; font-weight:600; color:#0d6efd;">
        <asp:Label ID="lblCourse" runat="server" />
    </div>

    <div style="margin-bottom:10px; font-weight:600; color:#0d6efd;">
        <asp:Label ID="lblmobile" runat="server" />
    </div>

    <div style="margin-bottom:10px; font-weight:600; color:#0d6efd;">
        <asp:Label ID="lblfinalfees" runat="server" />
    </div>

    <div style="margin-bottom:10px; font-weight:600; color:#198754;">
        <asp:Label ID="lblfeepaid" runat="server" />
    </div>

    <div style="margin-bottom:25px; font-weight:600; color:#dc3545;">
        <asp:Label ID="lblDue" runat="server" />
    </div>

    <!-- PAYMENT -->
    <div style="margin-bottom:20px;">
        <label style="font-weight:600;">Enter Amount to Pay</label>
        <asp:TextBox ID="txtAmount" runat="server"
            style="width:100%; padding:12px; border-radius:8px; border:2px solid #dcdcdc;" />
    </div>

    <div style="margin-bottom:25px;">
        <label style="font-weight:600;">Payment Mode</label>
        <asp:DropDownList ID="DropDownList1" runat="server"
            style="width:100%; padding:12px; border-radius:8px; border:2px solid #dcdcdc;">
            <asp:ListItem>UPI</asp:ListItem>
            <asp:ListItem>Cash</asp:ListItem>
            <asp:ListItem>Credit Card</asp:ListItem>
            <asp:ListItem>Debit Card</asp:ListItem>
        </asp:DropDownList>
    </div>

    <!-- STATUS MESSAGE -->
    <div style="margin-bottom:20px; font-weight:600; color:#198754;">
        <asp:Label ID="lblmessage" runat="server" />
    </div>

    <!-- SUBMIT BUTTON -->
    <div style="text-align:center; margin-bottom:15px;">
        <asp:Button ID="btnSubmit" runat="server"
            Text="Submit Payment"
            CssClass="btn btn-primary"
            OnClick="btnSubmit_Click" />
    </div>

   
    <!-- ✅ BACK TO DASHBOARD (EXACTLY BELOW GRIDVIEW) -->
    <div style="text-align:center; margin-top: 20px;">
        <asp:HyperLink ID="HyperLink6" runat="server"
            NavigateUrl="~/AdminWelcome.aspx"
            CssClass="back-link">
            ← Back to Dashboard
        </asp:HyperLink>
    </div>

</div>

</asp:Content>
