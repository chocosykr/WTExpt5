// File: Default.aspx.cs
using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using StudentMS.Web.BLL;

namespace StudentMS.Web
{
    public partial class DefaultPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            // ── Stats cards for Repeater ─────────────────────
            StudentBLL stuBLL = new StudentBLL();
            CourseBLL corBLL = new CourseBLL();
            EnrollmentBLL enrBLL = new EnrollmentBLL();

            int stuCount = stuBLL.GetAllStudents().Rows.Count;
            int corCount = corBLL.GetAllCourses().Rows.Count;
            int enrCount = enrBLL.GetAllEnrollments().Rows.Count;

            var stats = new List<object>
            {
                new { Label = "Total Students",   Value = stuCount },
                new { Label = "Total Courses",    Value = corCount },
                new { Label = "Total Enrollments",Value = enrCount },
                new { Label = "Active This Year", Value = stuCount }
            };

            StatsRepeater.DataSource = stats;
            StatsRepeater.DataBind();

            // ── Recent Enrollments for DataList ──────────────
            DataTable dt = enrBLL.GetAllEnrollments();
            // Show latest 10
            DataTable top10 = dt.Clone();
            for (int i = 0; i < Math.Min(10, dt.Rows.Count); i++)
                top10.ImportRow(dt.Rows[i]);

            RecentEnrollmentsDL.DataSource = top10;
            RecentEnrollmentsDL.DataBind();
        }
    }
}