// File: Pages/Reports/ReportView.aspx.cs
using System;
using System.Data;
using System.Web.UI;
using StudentMS.Web.BLL;

namespace StudentMS.Web.Pages.Reports
{
    public partial class ReportView : Page
    {
        private StudentBLL _stuBLL = new StudentBLL();
        private EnrollmentBLL _enrBLL = new EnrollmentBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadStudentDropDown();
        }

        private void LoadStudentDropDown()
        {
            DataTable dt = _stuBLL.GetAllStudents();
            ddlStudents.DataSource = dt;
            ddlStudents.DataTextField = "FirstName";   // display
            ddlStudents.DataValueField = "StudentID";   // value
            ddlStudents.DataBind();
            ddlStudents.Items.Insert(0, "-- Select Student --");
        }

        protected void ddlStudents_Changed(object sender, EventArgs e)
        {
            if (!int.TryParse(ddlStudents.SelectedValue, out int id) || id <= 0)
                return;

            // Bind FormView to student info
            DataTable stuDT = _stuBLL.GetStudentByID(id);
            fvStudentInfo.DataSource = stuDT;
            fvStudentInfo.DataBind();
            fvStudentInfo.Visible = true;

            // Bind ListView to student's enrollments
            DataTable enrDT = _enrBLL.GetEnrollmentsByStudent(id);
            lvStudentCourses.DataSource = enrDT;
            lvStudentCourses.DataBind();
        }
    }
}