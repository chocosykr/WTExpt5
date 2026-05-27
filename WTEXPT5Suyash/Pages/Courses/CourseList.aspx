<%-- =============================================
     File: Pages/Courses/CourseList.aspx
     Purpose: Displays all courses.
              Uses Repeater and SqlDataSource.
============================================= --%>
<%@ Page Title="Course List" Language="C#"
    MasterPageFile="~/Masters/Site.Master"
    AutoEventWireup="true"
    CodeBehind="CourseList.aspx.cs"
    Inherits="StudentMS.Web.Pages.Courses.CourseList" %>

<asp:Content ID="MainCont" ContentPlaceHolderID="MainContent" runat="server">

    <h2>📚 Course List</h2>

    <div class="text-end mb-3">
        <asp:HyperLink NavigateUrl="~/Pages/Courses/CourseForm.aspx"
            CssClass="btn btn-success" runat="server">
            ➕ Add New Course
        </asp:HyperLink>
    </div>

    <asp:Label ID="lblMsg" runat="server" EnableViewState="false" />

    <%-- SqlDataSource for Courses --%>
    <asp:SqlDataSource ID="SqlDSCourses" runat="server"
        ConnectionString="<%$ ConnectionStrings:StudentDB %>"
        SelectCommand="SELECT * FROM Courses WHERE IsActive = 1 ORDER BY CourseCode"
        DeleteCommand="UPDATE Courses SET IsActive=0 WHERE CourseID=@CourseID">
        <DeleteParameters>
            <asp:Parameter Name="CourseID" Type="Int32" />
        </DeleteParameters>
    </asp:SqlDataSource>

    <%-- GRIDVIEW bound to SqlDataSource — DATA CONTROL (uses SqlDataSource) --%>
    <asp:GridView ID="gvCourses" runat="server"
        DataSourceID="SqlDSCourses"
        AutoGenerateColumns="false"
        DataKeyNames="CourseID"
        CssClass="table table-bordered table-hover"
        AllowPaging="true"
        PageSize="6"
        EmptyDataText="No courses available.">
        <HeaderStyle BackColor="#198754" ForeColor="White" />
        <Columns>
            <asp:BoundField DataField="CourseCode"  HeaderText="Code"       />
            <asp:BoundField DataField="CourseName"  HeaderText="Course Name" />
            <asp:BoundField DataField="Credits"     HeaderText="Credits"    />
            <asp:BoundField DataField="Department"  HeaderText="Department" />
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:HyperLink runat="server"
                        NavigateUrl='<%# "~/Pages/Courses/CourseForm.aspx?id=" + Eval("CourseID") %>'
                        CssClass="btn btn-sm btn-warning">Edit</asp:HyperLink>
                    <asp:LinkButton runat="server"
                        CommandName="Delete"
                        CommandArgument='<%# Eval("CourseID") %>'
                        CssClass="btn btn-sm btn-danger ms-1"
                        OnClientClick="return confirm('Delete this course?');">
                        Delete</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <hr />
    <h4>📋 Course Cards</h4>

    <%-- REPEATER bound to same SqlDataSource — DATA CONTROL --%>
    <asp:Repeater ID="rptCourses" runat="server"
        DataSourceID="SqlDSCourses">
        <HeaderTemplate>
            <div class="row">
        </HeaderTemplate>
        <ItemTemplate>
            <div class="col-md-4 mb-3">
                <div class="card h-100 border-success">
                    <div class="card-header bg-success text-white fw-bold">
                        <%# Eval("CourseCode") %> — <%# Eval("CourseName") %>
                    </div>
                    <div class="card-body">
                        <p><b>Department:</b> <%# Eval("Department") %></p>
                        <p><b>Credits:</b>    <%# Eval("Credits") %></p>
                    </div>
                </div>
            </div>
        </ItemTemplate>
        <FooterTemplate>
            </div>
        </FooterTemplate>
    </asp:Repeater>

</asp:Content>