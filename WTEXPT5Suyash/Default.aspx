<%-- =============================================
     File: Default.aspx
     Purpose: Home/Dashboard page showing
              summary stats using a Repeater control
============================================= --%>
<%@ Page Title="Home" Language="C#" MasterPageFile="~/Masters/Site.Master"
    AutoEventWireup="true" CodeBehind="Default.aspx.cs"
    Inherits="StudentMS.Web.DefaultPage" %>

<asp:Content ID="MainCont" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="mb-4">📊 Dashboard</h2>

    <!-- Summary cards using Repeater (DATA CONTROL #1) -->
    <div class="row mb-4">
        <%-- REPEATER — loops through summary stat items --%>
        <asp:Repeater ID="StatsRepeater" runat="server">
            <ItemTemplate>
                <div class="col-md-3">
                    <div class="card text-white bg-primary mb-3">
                        <div class="card-body text-center">
                            <h5 class="card-title"><%# Eval("Label") %></h5>
                            <h2 class="card-text"><%# Eval("Value") %></h2>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <div class="row">
        <div class="col-md-8">
            <h4>Recent Enrollments</h4>
            <%-- DATALIST — shows recent enrollments (DATA CONTROL #2) --%>
            <asp:DataList ID="RecentEnrollmentsDL" runat="server"
                RepeatColumns="1"
                BorderWidth="1px"
                CellPadding="8"
                GridLines="Both"
                Width="100%">
                <HeaderTemplate>
                    <b>Student Name</b> &nbsp;|&nbsp;
                    <b>Course</b>       &nbsp;|&nbsp;
                    <b>Date</b>         &nbsp;|&nbsp;
                    <b>Grade</b>
                </HeaderTemplate>
                <ItemTemplate>
                    <%# Eval("StudentName") %> &nbsp;|&nbsp;
                    <%# Eval("CourseName")  %> &nbsp;|&nbsp;
                    <%# Eval("EnrollDate", "{0:dd MMM yyyy}") %> &nbsp;|&nbsp;
                    <b><%# Eval("Grade") ?? "Pending" %></b>
                </ItemTemplate>
                <AlternatingItemStyle BackColor="#f0f4ff" />
            </asp:DataList>
        </div>
    </div>

</asp:Content>