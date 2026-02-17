<asp:GridView ID="gvProfile" runat="server"
    AutoGenerateColumns="False"
    GridLines="None"
    CssClass="gv"
    Width="60%"
    DataKeyNames="RegNO"
    ShowHeader="false"
    OnRowEditing="gvProfile_RowEditing"
    OnRowUpdating="gvProfile_RowUpdating"
    OnRowCancelingEdit="gvProfile_RowCancelingEdit"
    HorizontalAlign="Center">

    <Columns>
        <asp:TemplateField>
            <ItemTemplate>
                <div style="text-align:left; padding:10px;">
                    <b>Reg No:</b> <%# Eval("RegNO") %>
                </div>
                <div style="text-align:left; padding:10px;">
                    <b>Name:</b> <%# Eval("Name") %>
                </div>
                <div style="text-align:left; padding:10px;">
                    <b>Gender:</b> <%# Eval("Gender") %>
                </div>
                <div style="text-align:left; padding:10px;">
                    <b>Mobile:</b> <%# Eval("MobileNo") %>
                </div>
                <div style="text-align:left; padding:10px;">
                    <b>Course:</b> <%# Eval("Course") %>
                </div>
                <div style="text-align:left; padding:10px;">
                    <b>Email ID:</b> <%# Eval("EmailId") %>
                </div>
            </ItemTemplate>

            <EditItemTemplate>
                <div style="text-align:left; padding:10px;">
                    <b>Reg No:</b> <%# Eval("RegNO") %>
                </div>

                <div style="text-align:left; padding:10px;">
                    <b>Name:</b>
                    <asp:TextBox ID="txtName" runat="server" Text='<%# Bind("Name") %>' />
                </div>

                <div style="text-align:left; padding:10px;">
                    <b>Gender:</b>
                    <asp:TextBox ID="txtGender" runat="server" Text='<%# Bind("Gender") %>' />
                </div>

                <div style="text-align:left; padding:10px;">
                    <b>Mobile:</b>
                    <asp:TextBox ID="txtMobile" runat="server" Text='<%# Bind("MobileNo") %>' />
                </div>

                <div style="text-align:left; padding:10px;">
                    <b>Course:</b>
                    <asp:TextBox ID="txtCourse" runat="server" Text='<%# Bind("Course") %>' />
                </div>

                <div style="text-align:left; padding:10px;">
                    <b>Email ID:</b>
                    <asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("EmailId") %>' />
                </div>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:CommandField ShowEditButton="True" />
    </Columns>
</asp:GridView>
