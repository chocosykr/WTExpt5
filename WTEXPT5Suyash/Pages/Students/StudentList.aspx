<%-- =============================================
     File: Pages/Students/StudentList.aspx
     Purpose: Shows all students in a GridView
              with Search, Edit, Delete, and Paging.
              Uses SqlDataSource for direct binding demo.
              Also includes DetailsView for selected record.
============================================= --%>
<%@ Page Title="Student List" Language="C#"
    MasterPageFile="~/Masters/Site.Master"
    AutoEventWireup="true"
    CodeBehind="StudentList.aspx.cs"
    Inherits="StudentMS.Web.Pages.Students.StudentList" %>

<asp:Content ID="MainCont" ContentPlaceHolderID="MainContent" runat="server">

    <h2>👨‍🎓 Student List</h2>

    <!-- Search box -->
    <div class="row mb-3">
        <div class="col-md-4">
            <asp:TextBox ID="txtSearch" runat="server"
                CssClass="form-control"
                placeholder="Search by name or email..." />
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnSearch" runat="server" Text="🔍 Search"
                CssClass="btn btn-outline-primary"
                OnClick="btnSearch_Click" />
            <asp:Button ID="btnClear" runat="server" Text="✕ Clear"
                CssClass="btn btn-outline-secondary ms-1"
                OnClick="btnClear_Click" />
        </div>
        <div class="col-md-3 offset-md-3 text-end">
            <asp:HyperLink ID="lnkAdd" runat="server"
                NavigateUrl="~/Pages/Students/StudentForm.aspx"
                CssClass="btn btn-success">
                ➕ Add New Student
            </asp:HyperLink>
        </div>
    </div>

    <!-- Alert label -->
    <asp:Label ID="lblMsg" runat="server" CssClass="alert alert-info d-none"
        EnableViewState="false" />

    <!-- ════════════════════════════════════════
         GRIDVIEW — DATA CONTROL #3
         Shows student list with paging, sorting,
         Edit and Delete command buttons.
         ════════════════════════════════════════ -->
    <asp:GridView ID="gvStudents" runat="server"
        AutoGenerateColumns="false"
        CssClass="table table-bordered table-hover table-striped"
        AllowPaging="true"
        PageSize="5"
        AllowSorting="true"
        DataKeyNames="StudentID"
        EmptyDataText="No students found."
        OnPageIndexChanging="gvStudents_PageIndexChanging"
        OnRowCommand="gvStudents_RowCommand"
        OnSelectedIndexChanged="gvStudents_SelectedIndexChanged"
        OnSorting="gvStudents_Sorting">

        <PagerSettings Mode="NumericFirstLast" />
        <PagerStyle CssClass="pagination" HorizontalAlign="Center" />
        <HeaderStyle BackColor="#343a40" ForeColor="White" />
        <SelectedRowStyle BackColor="#cfe2ff" />

        <Columns>
            <asp:BoundField DataField="StudentID"  HeaderText="ID"         SortExpression="StudentID"  />
            <asp:BoundField DataField="FirstName"  HeaderText="First Name"  SortExpression="FirstName"  />
            <asp:BoundField DataField="LastName"   HeaderText="Last Name"   SortExpression="LastName"   />
            <asp:BoundField DataField="Email"      HeaderText="Email"       SortExpression="Email"      />
            <asp:BoundField DataField="GPA"        HeaderText="GPA"
                DataFormatString="{0:F2}" HtmlEncode="false"
                SortExpression="GPA" />
            <asp:BoundField DataField="EnrollDate" HeaderText="Enrolled"
                DataFormatString="{0:dd MMM yyyy}" HtmlEncode="false" />

            <%-- Action buttons --%>
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <%-- View Details --%>
                    <asp:LinkButton runat="server" CommandName="Select"
                        CommandArgument='<%# Eval("StudentID") %>'
                        CssClass="btn btn-sm btn-info text-white">View</asp:LinkButton>

                    <%-- Edit → go to StudentForm with ID --%>
                    <asp:HyperLink runat="server"
                        NavigateUrl='<%# "~/Pages/Students/StudentForm.aspx?id=" + Eval("StudentID") %>'
                        CssClass="btn btn-sm btn-warning text-dark">Edit</asp:HyperLink>

                    <%-- Delete --%>
                    <asp:LinkButton runat="server" CommandName="DeleteStu"
                        CommandArgument='<%# Eval("StudentID") %>'
                        CssClass="btn btn-sm btn-danger"
                        OnClientClick="return confirm('Delete this student?');">Delete</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <hr />

    <!-- ════════════════════════════════════════
         DETAILSVIEW — DATA CONTROL #4
         Shows full details of selected student
         ════════════════════════════════════════ -->
    <h4>📋 Selected Student Details</h4>
    <asp:DetailsView ID="dvStudent" runat="server"
        AutoGenerateRows="true"
        CssClass="table table-bordered w-50"
        HeaderStyle-BackColor="#0d6efd"
        HeaderStyle-ForeColor="White"
        Visible="false">
    </asp:DetailsView>

    <br />

    <%-- ════════════════════════════════════════
         SQLDATASOURCE — used for demo binding
         Shows enrollment data below GridView
         ════════════════════════════════════════ --%>
    <asp:SqlDataSource ID="SqlDSEnrollments" runat="server"
        ConnectionString="<%$ ConnectionStrings:StudentDB %>"
        SelectCommand="SELECT e.EnrollmentID,
                              s.FirstName + ' ' + s.LastName AS StudentName,
                              c.CourseName, e.Grade, e.EnrollDate
                       FROM Enrollments e
                       JOIN Students s ON e.StudentID = s.StudentID
                       JOIN Courses  c ON e.CourseID  = c.CourseID
                       ORDER BY e.EnrollDate DESC">
    </asp:SqlDataSource>

    <%-- ════════════════════════════════════════
         LISTVIEW + DATAPAGER — DATA CONTROLS #5 & #6
         Shows enrollments with custom layout
         ════════════════════════════════════════ --%>
    <h4 class="mt-4">📝 All Enrollments</h4>
    <asp:ListView ID="lvEnrollments" runat="server"
        DataSourceID="SqlDSEnrollments"
        DataKeyNames="EnrollmentID">

        <LayoutTemplate>
            <table class="table table-sm table-bordered">
                <thead class="table-dark">
                    <tr>
                        <th>Student</th>
                        <th>Course</th>
                        <th>Grade</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:PlaceHolder ID="itemPlaceholder" runat="server" />
                </tbody>
            </table>
            <%-- DataPager for ListView pagination --%>
            <asp:DataPager ID="dpEnrollments" runat="server"
                PagedControlID="lvEnrollments"
                PageSize="5"
                CssClass="d-flex justify-content-center">
                <Fields>
                    <asp:NextPreviousPagerField ButtonType="Button"
                        ShowFirstPageButton="true"
                        ShowLastPageButton="true"
                        FirstPageText="«" PreviousPageText="‹"
                        NextPageText="›"  LastPageText="»" />
                    <asp:NumericPagerField ButtonCount="5" />
                </Fields>
            </asp:DataPager>
        </LayoutTemplate>

        <ItemTemplate>
            <tr>
                <td><%# Eval("StudentName") %></td>
                <td><%# Eval("CourseName")  %></td>
                <td><%# Eval("Grade") ?? "<span class='badge bg-warning'>Pending</span>" %></td>
                <td><%# Eval("EnrollDate", "{0:dd MMM yyyy}") %></td>
            </tr>
        </ItemTemplate>
        <AlternatingItemTemplate>
            <tr class="table-light">
                <td><%# Eval("StudentName") %></td>
                <td><%# Eval("CourseName")  %></td>
                <td><%# Eval("Grade") ?? "<span class='badge bg-warning'>Pending</span>" %></td>
                <td><%# Eval("EnrollDate", "{0:dd MMM yyyy}") %></td>
            </tr>
        </AlternatingItemTemplate>
        <EmptyDataTemplate>
            <tr><td colspan="4" class="text-center">No enrollments found.</td></tr>
        </EmptyDataTemplate>
    </asp:ListView>

</asp:Content>