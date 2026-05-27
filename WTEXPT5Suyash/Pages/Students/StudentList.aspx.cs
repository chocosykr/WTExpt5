// File: Pages/Students/StudentList.aspx.cs
using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using StudentMS.Web.BLL;

namespace StudentMS.Web.Pages.Students
{
    public partial class StudentList : Page
    {
        private StudentBLL _bll = new StudentBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindGrid();
        }

        // Binds GridView from BLL
        private void BindGrid(string keyword = "")
        {
            DataTable dt = string.IsNullOrWhiteSpace(keyword)
                ? _bll.GetAllStudents()
                : _bll.SearchStudents(keyword);

            // Sort support — store last sort in ViewState
            if (ViewState["SortExpr"] != null)
            {
                DataView dv = dt.DefaultView;
                dv.Sort = ViewState["SortExpr"].ToString();
                dt = dv.ToTable();
            }

            gvStudents.DataSource = dt;
            gvStudents.DataBind();
        }

        // Search button
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGrid(txtSearch.Text.Trim());
        }

        // Clear search
        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            BindGrid();
        }

        // GridView paging
        protected void gvStudents_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvStudents.PageIndex = e.NewPageIndex;
            BindGrid(txtSearch.Text.Trim());
        }

        // GridView sorting
        protected void gvStudents_Sorting(object sender, GridViewSortEventArgs e)
        {
            ViewState["SortExpr"] = e.SortExpression;
            BindGrid(txtSearch.Text.Trim());
        }

        // GridView row commands (Delete)
        protected void gvStudents_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteStu")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                _bll.DeleteStudent(id);

                lblMsg.Text = "✅ Student deleted successfully.";
                lblMsg.CssClass = "alert alert-success";
                BindGrid();
            }
        }

        // Show DetailsView when a row is selected
        protected void gvStudents_SelectedIndexChanged(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(gvStudents.SelectedDataKey.Value);
            DataTable dt = _bll.GetStudentByID(id);

            dvStudent.DataSource = dt;
            dvStudent.DataBind();
            dvStudent.Visible = true;
        }
    }
}