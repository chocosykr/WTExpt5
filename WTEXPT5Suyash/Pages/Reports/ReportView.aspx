<%-- =============================================
     File: Pages/Reports/ReportView.aspx
     Purpose: Enrollment reports using FormView
              (student detail view) and ListView
              (course enrollment summary).
============================================= --%>
<%@ Page Title="Reports" Language="C#"
    MasterPageFile="~/Masters/Site.Master"
    AutoEventWireup="true"
    CodeBehind="ReportView.aspx.cs"
    Inherits="StudentMS.Web.Pages.Reports.ReportView" %>

<asp:Content ID="MainCont" ContentPlaceHolderID="MainContent" runat="server">

    <h2>📈 Enrollment Reports</h2>

    <div class="row">
        <div class="col-md-4">
            <label>Select Student:</label>
            <asp:DropDownList ID="ddlStudents" runat="server"
                CssClass="form-select"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlStudents_Changed" />
        </div>
    </div>
    <br />

    <%-- ════════════════════════════════════════
         FORMVIEW — shows selected student info
         in a custom read-only template
         ════════════════════════════════════════ --%>
    <asp:FormView ID="fvStudentInfo" runat="server"
        DefaultMode="ReadOnly"
        CssClass="card p-3 mb-4"
        Width="500px"
        Visible="false">
        <ItemTemplate>
            <h5>🎓 <%# Eval("FirstName") %> <%# Eval("LastName") %></h5>
            <p><b>Email:</b> <%# Eval("Email") %></p>
            <p><b>GPA:</b>   <%# Eval("GPA", "{0:F2}") %></p>
            <p><b>Enrolled:</b> <%# Eval("EnrollDate","{0:dd MMM yyyy}") %></p>
        </ItemTemplate>
    </asp:FormView>

    <%-- ════════════════════════════════════════
         LISTVIEW — shows courses the student
         is enrolled in, with DataPager
         ════════════════════════════════════════ --%>
    <asp:ListView ID="lvStudentCourses" runat="server"
        DataKeyNames="EnrollmentID">

        <LayoutTemplate>
            <h5>Enrolled Courses</h5>
            <table class="table table-bordered table-sm">
                <thead class="table-primary">
                    <tr>
                        <th>Course Code</th>
                        <th>Course Name</th>
                        <th>Credits</th>
                        <th>Grade</th>
                        <th>Enrolled On</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:PlaceHolder ID="itemPlaceholder" runat="server" />
                </tbody>
            </table>
            <asp:DataPager ID="dpCourses" runat="server"
                PagedControlID="lvStudentCourses"
                PageSize="4">
                <Fields>
                    <asp:NextPreviousPagerField ShowFirstPageButton="true"
                        ShowLastPageButton="true"
                        FirstPageText="«" PreviousPageText="‹"
                        NextPageText="›"  LastPageText="»" />
                </Fields>
            </asp:DataPager>
        </LayoutTemplate>

        <ItemTemplate>
            <tr>
                <td><%# Eval("CourseCode")  %></td>
                <td><%# Eval("CourseName")  %></td>
                <td><%# Eval("Credits")     %></td>
                <td><%# string.IsNullOrEmpty(Eval("Grade")?.ToString())
                            ? "<span class='badge bg-warning text-dark'>Pending</span>"
                            : Eval("Grade") %></td>
                <td><%# Eval("EnrollDate","{0:dd MMM yyyy}") %></td>
            </tr>
        </ItemTemplate>

        <EmptyDataTemplate>
            <tr><td colspan="5" class="text-center text-muted">
                No courses enrolled yet.</td></tr>
        </EmptyDataTemplate>
    </asp:ListView>

</asp:Content>