<%@ Page Title="Register Student"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Registercourse.aspx.cs"
    Inherits="Project.Registercourse" %>

<asp:Content ID="c1" ContentPlaceHolderID="TitleContent" runat="server">
    Register Student
</asp:Content>

<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="form-container">
  
    <h2 style="text-align:center; margin-bottom:20px;">
        Student Registration
    </h2>

    <!-- ✅ REGISTRATION NUMBER DISPLAY AT TOP -->
    <div style="text-align:center; margin-bottom:20px;">
        <asp:Label ID="lblRegNo"
            runat="server"
            Font-Size="Large"
            Font-Bold="true"
            ForeColor="Green" />
    </div>

    <!-- VALIDATION SUMMARY -->
    <asp:ValidationSummary runat="server"
        CssClass="error"
        HeaderText="Please fix the following errors:" />

    <div class="form-grid">

        <!-- NAME -->
        <div class="field">
            <label>Name</label>
            <asp:TextBox ID="txtName" runat="server" />
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtName"
                ErrorMessage="Name is required"
                CssClass="error" />
        </div>

        <!-- PASSWORD -->
        <div class="field">
            <label>Password</label>
            <asp:TextBox ID="txtPassword"
                runat="server"
                TextMode="Password"
                autocomplete="new-password" />
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtPassword"
                ErrorMessage="Password is required"
                CssClass="error" />
            <asp:HiddenField ID="hdnPassword" runat="server" />
        </div>

        <!-- GENDER -->
        <div class="field">
            <label>Gender</label>
            <div class="radio-group">
                <asp:RadioButton ID="RadioMale" runat="server" GroupName="Gender" Text="Male" />
                <asp:RadioButton ID="RadioFemale" runat="server" GroupName="Gender" Text="Female" />
                <asp:RadioButton ID="RadioOther" runat="server" GroupName="Gender" Text="Other" />
            </div>

            <asp:CustomValidator runat="server"
                ErrorMessage="Please select gender"
                CssClass="error"
                OnServerValidate="ValidateGender" />
        </div>

        <!-- COURSE -->
        <div class="field">
            <label>Course</label>
            <asp:DropDownList ID="DropDownCourse"
                runat="server"
                AutoPostBack="true"
                OnSelectedIndexChanged="DropDownCourse_SelectedIndexChanged" />

            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="DropDownCourse"
                InitialValue="-- Select Course --"
                ErrorMessage="Please select course"
                CssClass="error" />

            <asp:Label ID="lblShowCourseFee" runat="server" />
        </div>

        <!-- FINAL FEE -->
        <div class="field">
            <label>Final Fee</label>
            <asp:TextBox ID="txtFinalFees" runat="server" />
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtFinalFees"
                ErrorMessage="Final fee required"
                CssClass="error" />
        </div>

        <!-- FEE PAID -->
        <div class="field">
            <label>Fee Paid</label>
            <asp:TextBox ID="txtFeesPaid"
                runat="server"
                AutoPostBack="true"
                OnTextChanged="txtFeesPaid_TextChanged" />
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtFeesPaid"
                ErrorMessage="Fee paid required"
                CssClass="error" />
        </div>

        <!-- DUE -->
        <div class="field">
            <label>Due Amount</label>
            <asp:Label ID="lblDueAmount"
                runat="server"
                Font-Bold="true" />
        </div>

        <!-- PAYMENT MODE -->
        <div class="field">
            <label>Payment Mode</label>
            <asp:DropDownList ID="DropDownPayment" runat="server">
                <asp:ListItem>Cash</asp:ListItem>
                <asp:ListItem>UPI</asp:ListItem>
                <asp:ListItem>Card</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- MOBILE -->
        <div class="field">
            <label>Mobile</label>
            <asp:TextBox ID="txtMobileNo" runat="server" />
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtMobileNo"
                ErrorMessage="Mobile required"
                CssClass="error" />
        </div>

        <!-- EMAIL -->
        <div class="field">
            <label>Email</label>
            <asp:TextBox ID="txtEmailId" runat="server" />
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtEmailId"
                ErrorMessage="Email required"
                CssClass="error" />
        </div>

        <!-- ADDRESS -->
        <div class="field full">
            <label>Address</label>
            <asp:TextBox ID="txtAddress"
                runat="server"
                TextMode="MultiLine" />
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtAddress"
                ErrorMessage="Address required"
                CssClass="error" />
        </div>

        <!-- PINCODE -->
        <div class="field">
            <label>Pincode</label>
            <asp:TextBox ID="txtPincode" runat="server" />
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtPincode"
                ErrorMessage="Pincode required"
                CssClass="error" />
        </div>
<!-- GRADUATION -->
<div class="field">
    <label>Graduation</label>
    <asp:DropDownList ID="DropDownGraduation" runat="server">
        <asp:ListItem Value="">-- Select --</asp:ListItem>
        <asp:ListItem>UG</asp:ListItem>
        <asp:ListItem>PG</asp:ListItem>
    </asp:DropDownList>

    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="DropDownGraduation"
        InitialValue=""
        ErrorMessage="Select graduation"
        CssClass="error" />
</div>

<!-- BRANCH -->
<div class="field">
    <label>Branch</label>
    <asp:TextBox ID="txtBranch" runat="server" />
    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="txtBranch"
        ErrorMessage="Branch is required"
        CssClass="error" />
</div>

<!-- YOP -->
<div class="field">
    <label>Year of Passing</label>
    <asp:TextBox ID="txtYop" runat="server" />
    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="txtYop"
        ErrorMessage="Year of passing is required"
        CssClass="error" />

    <asp:RegularExpressionValidator runat="server"
        ControlToValidate="txtYop"
        ValidationExpression="^(19|20)\d{2}$"
        ErrorMessage="Enter valid year (e.g., 2023)"
        CssClass="error" />
</div>

<!-- PERCENTAGE -->
<div class="field">
    <label>Percentage</label>
    <asp:TextBox ID="txtPercentage" runat="server" />
    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="txtPercentage"
        ErrorMessage="Percentage is required"
        CssClass="error" />

    <asp:RangeValidator runat="server"
        ControlToValidate="txtPercentage"
        Type="Double"
        MinimumValue="0"
        MaximumValue="100"
        ErrorMessage="Percentage must be between 0 and 100"
        CssClass="error" />
</div>


        <!-- BUTTONS -->
        <div class="buttons">
            <asp:Button ID="BtnSubmit"
                runat="server"
                Text="Submit"
                CssClass="btn btn-primary"
                OnClick="BtnSubmit_Click" />

            <asp:Button ID="BtnClear"
                runat="server"
                Text="Clear"
                CssClass="btn btn-danger"
                CausesValidation="false"
                OnClick="BtnClear_Click" />
        </div>

        <!-- MESSAGE -->
        <div class="full">
            <asp:Label ID="lblmessage" runat="server" />
        </div>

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
