// File: Pages/Students/StudentForm.aspx.cs
using System;
using System.Data;
using System.Web.UI;
using StudentMS.Web.BLL;

namespace StudentMS.Web.Pages.Students
{
    public partial class StudentForm : Page
    {
        private StudentBLL _bll = new StudentBLL();
        private bool _isEdit => hfStudentID.Value != "0";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bind CompareValidator value to today's date dynamically
            cvDOB.ValueToCompare = DateTime.Today.ToString("yyyy-MM-dd");

            if (!IsPostBack)
            {
                // Check if editing (URL: ?id=5)
                string idParam = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(idParam) && int.TryParse(idParam, out int id) && id > 0)
                {
                    hfStudentID.Value = id.ToString();
                    FormTitle.InnerText = "✏️ Edit Student";
                    pnlEnrollDate.Visible = false; // hide enroll date in edit mode
                    LoadStudentForEdit(id);
                }
            }
        }

        // Populate form for editing
        private void LoadStudentForEdit(int id)
        {
            DataTable dt = _bll.GetStudentByID(id);
            if (dt.Rows.Count == 0) return;

            DataRow row = dt.Rows[0];
            txtFirstName.Text = row["FirstName"].ToString();
            txtLastName.Text = row["LastName"].ToString();
            txtEmail.Text = row["Email"].ToString();
            txtPhone.Text = row["Phone"].ToString();
            txtGPA.Text = row["GPA"].ToString();
            txtDOB.Text = Convert.ToDateTime(row["DateOfBirth"])
                                       .ToString("yyyy-MM-dd");
        }

        // Save button handler
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string fn = txtFirstName.Text.Trim();
                string ln = txtLastName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string phone = txtPhone.Text.Trim();
                DateTime dob = Convert.ToDateTime(txtDOB.Text);
                decimal gpa = Convert.ToDecimal(txtGPA.Text);

                if (_isEdit)
                {
                    // UPDATE path
                    int id = Convert.ToInt32(hfStudentID.Value);
                    _bll.UpdateStudent(id, fn, ln, email, phone, dob, gpa);

                    lblMsg.Text = "✅ Student updated successfully!";
                    lblMsg.CssClass = "alert alert-success d-block";

                    ShowFormView(id);
                }
                else
                {
                    // INSERT path
                    DateTime enrollDate = Convert.ToDateTime(txtEnrollDate.Text);
                    int newID = _bll.AddStudent(fn, ln, email, phone, dob, enrollDate, gpa);

                    lblMsg.Text = "✅ Student added! ID = " + newID;
                    lblMsg.CssClass = "alert alert-success d-block";

                    ShowFormView(newID);
                    ClearForm();
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "❌ Error: " + ex.Message;
                lblMsg.CssClass = "alert alert-danger d-block";
            }
        }

        // Show FormView preview of saved record
        private void ShowFormView(int id)
        {
            DataTable dt = _bll.GetStudentByID(id);
            fvStudentSaved.DataSource = dt;
            fvStudentSaved.DataBind();
            fvStudentSaved.Visible = true;
        }

        private void ClearForm()
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtDOB.Text = "";
            txtGPA.Text = "";
            txtEnrollDate.Text = "";
        }
    }
}