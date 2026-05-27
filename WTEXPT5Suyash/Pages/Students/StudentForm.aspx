<%-- =============================================
     File: Pages/Students/StudentForm.aspx
     Purpose: Add and Edit Student form.
              Demonstrates ALL validation controls:
              - RequiredFieldValidator
              - CompareValidator
              - RangeValidator
              - RegularExpressionValidator
              Also uses FormView for edit mode display.
============================================= --%>
<%@ Page Title="Student Form" Language="C#"
    MasterPageFile="~/Masters/Site.Master"
    AutoEventWireup="true"
    CodeBehind="StudentForm.aspx.cs"
    Inherits="StudentMS.Web.Pages.Students.StudentForm" %>

<asp:Content ID="MainCont" ContentPlaceHolderID="MainContent" runat="server">

    <h2 id="FormTitle" runat="server">➕ Add New Student</h2>

    <asp:Label ID="lblMsg" runat="server" EnableViewState="false" />

    <div class="card shadow-sm" style="max-width:650px;">
        <div class="card-body">

            <!-- Hidden field stores StudentID when editing -->
            <asp:HiddenField ID="hfStudentID" runat="server" Value="0" />

            <!-- First Name -->
            <div class="mb-3">
                <label>First Name <span class="text-danger">*</span></label>
                <asp:TextBox ID="txtFirstName" runat="server"
                    CssClass="form-control" MaxLength="50" />
                <%-- VALIDATOR 1: RequiredFieldValidator --%>
                <asp:RequiredFieldValidator ID="rfvFirstName" runat="server"
                    ControlToValidate="txtFirstName"
                    ErrorMessage="First Name is required."
                    CssClass="text-danger small"
                    Display="Dynamic" />
            </div>

            <!-- Last Name -->
            <div class="mb-3">
                <label>Last Name <span class="text-danger">*</span></label>
                <asp:TextBox ID="txtLastName" runat="server"
                    CssClass="form-control" MaxLength="50" />
                <asp:RequiredFieldValidator ID="rfvLastName" runat="server"
                    ControlToValidate="txtLastName"
                    ErrorMessage="Last Name is required."
                    CssClass="text-danger small"
                    Display="Dynamic" />
            </div>

            <!-- Email -->
            <div class="mb-3">
                <label>Email Address <span class="text-danger">*</span></label>
                <asp:TextBox ID="txtEmail" runat="server"
                    CssClass="form-control" MaxLength="100"
                    TextMode="Email" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email is required."
                    CssClass="text-danger small"
                    Display="Dynamic" />
                <%-- VALIDATOR 2: RegularExpressionValidator — email format --%>
                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Enter a valid email address."
                    CssClass="text-danger small"
                    Display="Dynamic" />
            </div>

            <!-- Phone -->
            <div class="mb-3">
                <label>Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server"
                    CssClass="form-control" MaxLength="15" />
                <%-- VALIDATOR 3: RegularExpressionValidator — phone digits only --%>
                <asp:RegularExpressionValidator ID="revPhone" runat="server"
                    ControlToValidate="txtPhone"
                    ValidationExpression="^[0-9]{7,15}$"
                    ErrorMessage="Phone must be 7–15 digits."
                    CssClass="text-danger small"
                    Display="Dynamic" />
            </div>

            <!-- Date of Birth -->
            <div class="mb-3">
                <label>Date of Birth <span class="text-danger">*</span></label>
                <asp:TextBox ID="txtDOB" runat="server"
                    CssClass="form-control" TextMode="Date" />
                <asp:RequiredFieldValidator ID="rfvDOB" runat="server"
                    ControlToValidate="txtDOB"
                    ErrorMessage="Date of Birth is required."
                    CssClass="text-danger small"
                    Display="Dynamic" />
                <%-- VALIDATOR 4: CompareValidator — DOB must be before today --%>
                <asp:CompareValidator ID="cvDOB" runat="server"
                    ControlToValidate="txtDOB"
                    Operator="LessThan"
                    Type="Date"
                    ValueToCompare='<%# DateTime.Today.ToString("yyyy-MM-dd") %>'
                    ErrorMessage="Date of Birth must be in the past."
                    CssClass="text-danger small"
                    Display="Dynamic" />
            </div>

            <!-- GPA -->
            <div class="mb-3">
                <label>GPA <span class="text-danger">*</span></label>
                <asp:TextBox ID="txtGPA" runat="server"
                    CssClass="form-control" MaxLength="4" />
                <asp:RequiredFieldValidator ID="rfvGPA" runat="server"
                    ControlToValidate="txtGPA"
                    ErrorMessage="GPA is required."
                    CssClass="text-danger small"
                    Display="Dynamic" />
                <%-- VALIDATOR 5: RangeValidator — GPA between 0 and 4 --%>
                <asp:RangeValidator ID="rvGPA" runat="server"
                    ControlToValidate="txtGPA"
                    MinimumValue="0"
                    MaximumValue="4"
                    Type="Double"
                    ErrorMessage="GPA must be between 0.00 and 4.00."
                    CssClass="text-danger small"
                    Display="Dynamic" />
            </div>

            <!-- Enroll Date (only for Add mode) -->
            <asp:Panel ID="pnlEnrollDate" runat="server">
                <div class="mb-3">
                    <label>Enrollment Date <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtEnrollDate" runat="server"
                        CssClass="form-control" TextMode="Date" />
                    <asp:RequiredFieldValidator ID="rfvEnrollDate" runat="server"
                        ControlToValidate="txtEnrollDate"
                        ErrorMessage="Enrollment Date is required."
                        CssClass="text-danger small"
                        Display="Dynamic" />
                    <%-- CompareValidator: EnrollDate >= DOB --%>
                    <asp:CompareValidator ID="cvEnrollDate" runat="server"
                        ControlToValidate="txtEnrollDate"
                        ControlToCompare="txtDOB"
                        Operator="GreaterThan"
                        Type="Date"
                        ErrorMessage="Enrollment Date must be after Date of Birth."
                        CssClass="text-danger small"
                        Display="Dynamic" />
                </div>
            </asp:Panel>

            <!-- Validation Summary -->
            <asp:ValidationSummary ID="valSummary" runat="server"
                CssClass="alert alert-danger"
                HeaderText="Please fix the following errors:"
                DisplayMode="BulletList"
                ShowMessageBox="false"
                ShowSummary="true" />

            <!-- Submit -->
            <asp:Button ID="btnSave" runat="server" Text="💾 Save Student"
                CssClass="btn btn-primary"
                OnClick="btnSave_Click" />
            <asp:HyperLink NavigateUrl="~/Pages/Students/StudentList.aspx"
                CssClass="btn btn-secondary ms-2" runat="server">
                ← Back to List
            </asp:HyperLink>

        </div>
    </div>

    <br /><br />

    <%-- ════════════════════════════════════════
         FORMVIEW — DATA CONTROL #7
         Shows the saved/selected student in
         ReadOnly mode after save, using BLL data.
         ════════════════════════════════════════ --%>
    <asp:FormView ID="fvStudentSaved" runat="server"
        Visible="false"
        CssClass="card mt-3 p-3 shadow-sm"
        DefaultMode="ReadOnly"
        Width="500px">
        <ItemTemplate>
            <h5>✅ Saved Record Preview</h5>
            <table class="table table-sm">
                <tr><th>Name</th>
                    <td><%# Eval("FirstName") %> <%# Eval("LastName") %></td></tr>
                <tr><th>Email</th>  <td><%# Eval("Email") %></td></tr>
                <tr><th>Phone</th>  <td><%# Eval("Phone") %></td></tr>
                <tr><th>GPA</th>    <td><%# Eval("GPA","{0:F2}") %></td></tr>
                <tr><th>DOB</th>
                    <td><%# Eval("DateOfBirth","{0:dd MMM yyyy}") %></td></tr>
                <tr><th>Enrolled</th>
                    <td><%# Eval("EnrollDate","{0:dd MMM yyyy}") %></td></tr>
            </table>
        </ItemTemplate>
    </asp:FormView>

</asp:Content>