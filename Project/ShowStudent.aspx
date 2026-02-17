<%@ Page Title="Show Students"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="ShowStudent.aspx.cs"
    Inherits="Project.ShowStudent" %>

<asp:Content ID="c1" ContentPlaceHolderID="TitleContent" runat="server">
    Show Students
</asp:Content>

<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .form-container {
        width: 1000px;
        max-width: 95%;
        background: #ffffff;
        margin: 40px auto;
        padding: 40px;
        border-radius: 14px;
        box-shadow: 0 18px 40px rgba(0,0,0,0.25);
    }
    .form-title { text-align:center; font-size:28px; font-weight:600; margin-bottom:20px; color:#333; }
    .message { text-align:center; margin-bottom:20px; font-size:16px; font-weight:600; }
    .grid-wrapper { display:flex; justify-content:center; }
    .grid-wrapper table { width:100%; border-collapse:collapse; }
    .grid-wrapper th { background-color:#1d976c; color:white; padding:10px; text-align:center; }
    .grid-wrapper td { padding:10px; text-align:center; border:1px solid #ddd; }
    .grid-wrapper tr:nth-child(even) { background-color:#f2f2f2; }
    .btn-delete { background-color:#dc3545; color:white; padding:6px 16px; border:none; border-radius:6px; cursor:pointer; }
    .btn-delete:hover { background-color:#b52a37; }
    .grid-wrapper input[type="text"] { width:100%; padding:6px 8px; border-radius:6px; border:1.5px solid #bbb; box-sizing:border-box; }
    .grid-wrapper a { color:#1d976c; font-weight:600; text-decoration:none; margin:0 6px; }
    .grid-wrapper a:hover { text-decoration:underline; }
    .search-bar { display:flex; gap:10px; justify-content:center; margin-bottom:20px; }
    .search-input { padding:8px 10px; border-radius:6px; border:1px solid #ccc; width:220px; }
    .back-link { text-decoration:none; color:#1d976c; font-weight:600; }
    .back-link:hover { text-decoration:underline; }
</style>

<div class="form-container">

    <div class="form-title">Student List</div>

    <!-- 🔎 SEARCH BAR -->
    <div class="search-bar">
        <asp:TextBox ID="txtSearchName" runat="server" CssClass="search-input" placeholder="Search by Name" />
        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
        <asp:Button ID="btnClearSearch" runat="server" Text="Clear" CssClass="btn btn-danger" OnClick="btnClearSearch_Click" />
    </div>

    <div class="message">
        <asp:Label ID="lblMessage" runat="server" />
    </div>

    <!-- GRID WITH PROFESSIONAL PAGING (Prev / Next only) -->
    <div class="grid-wrapper">
        <asp:GridView ID="GridView1"
            runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="RegNo"
            Width="100%"
            GridLines="None"
            AllowPaging="true"
            PageSize="5"
            PagerSettings-Mode="NextPrevious"
            PagerSettings-Position="Bottom"
            OnPageIndexChanging="GridView1_PageIndexChanging"
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowCommand="GridView1_RowCommand">

            <Columns>
                <asp:BoundField DataField="RegNo" HeaderText="Reg No" ReadOnly="True" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Gender" HeaderText="Gender" />
                <asp:BoundField DataField="EmailId" HeaderText="Email" />
                <asp:BoundField DataField="Course" HeaderText="Course" />
                <asp:CommandField ShowEditButton="True" />

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button ID="btnDelete" runat="server"
                            Text="Delete"
                            CommandName="DeleteStudent"
                            CommandArgument='<%# Eval("RegNo") %>'
                            CssClass="btn-delete" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <!-- BACK TO DASHBOARD -->
    <div style="text-align:center; margin-top: 20px;">
        <asp:HyperLink ID="HyperLink6" runat="server"
            NavigateUrl="~/AdminWelcome.aspx"
            CssClass="back-link">
            ← Back to Dashboard
        </asp:HyperLink>
    </div>

</div>

</asp:Content>
