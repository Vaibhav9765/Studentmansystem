<%@ Page Title="Student Profile"
    Language="C#"
    MasterPageFile="~/Studentdash.master"
    AutoEventWireup="true"
    CodeBehind="ViewProfile.aspx.cs"
    Inherits="Project.ViewProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-container">
        <h2 style="text-align:center; margin-bottom:20px;">Student Profile</h2>

        <asp:GridView ID="gvProfile" runat="server"
            AutoGenerateColumns="False"
            GridLines="None"
            CssClass="gv"
            Width="100%"
            DataKeyNames="RegNO"
            OnRowEditing="gvProfile_RowEditing"
            OnRowUpdating="gvProfile_RowUpdating"
            OnRowCancelingEdit="gvProfile_RowCancelingEdit">

            <Columns>
                <asp:BoundField DataField="RegNO" HeaderText="Reg No" ReadOnly="True" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Gender" HeaderText="Gender" />
                <asp:BoundField DataField="MobileNo" HeaderText="Mobile" />
                <asp:BoundField DataField="Course" HeaderText="Course" />
                <asp:BoundField DataField="EmailId" HeaderText="Email ID" />
                <asp:CommandField ShowEditButton="True" />
            </Columns>
        </asp:GridView>

        <!-- 🔽 Back link placed exactly below GridView -->
        <div style="text-align:center; margin-top: 16px;">
            <asp:HyperLink ID="HyperLink6" runat="server" NavigateUrl="~/Welcome.aspx" CssClass="back-link">
                ← Back to Dashboard
            </asp:HyperLink>
        </div>
    </div>

    <style>
        /* GridView theme */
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

        /* Edit mode inputs */
        .gv input[type="text"],
        .gv input[type="email"],
        .gv input[type="number"] {
            width: 100%;
            padding: 8px 10px;
            border-radius: 6px;
            border: 1.5px solid #bbb;
            font-family: "Segoe UI", Arial;
            font-size: 14px;
            box-sizing: border-box;
        }

        .gv input[type="text"]:focus {
            outline: none;
            border-color: #1d976c;
            box-shadow: 0 0 0 3px rgba(29,151,108,0.15);
        }

        /* Edit/Update/Cancel links */
        .gv a {
            color: #1d976c;
            font-weight: 600;
            text-decoration: none;
            margin-right: 8px;
        }

        .gv a:hover {
            text-decoration: underline;
        }

        /* Back to Dashboard (exact copied style) */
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

</asp:Content>
