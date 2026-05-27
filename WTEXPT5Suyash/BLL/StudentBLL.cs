// =============================================
// File: StudentMS.BLL / StudentBLL.cs
// Purpose: Business rules for Students.
//          Sits between UI and DAL.
//          Validates input before calling DAL.
// =============================================

using StudentMS.Web.DAL;
using System;
using System.Data;

namespace StudentMS.Web.BLL
{
    public class StudentBLL
    {
        private readonly StudentDAL _dal = new StudentDAL();

        // ── READ ──────────────────────────────────────────────

        public DataTable GetAllStudents()
        {
            return _dal.GetAllStudents();
        }

        public DataTable GetStudentByID(int id)
        {
            if (id <= 0) throw new ArgumentException("Invalid Student ID.");
            return _dal.GetStudentByID(id);
        }

        public DataTable SearchStudents(string keyword)
        {
            if (string.IsNullOrWhiteSpace(keyword))
                return _dal.GetAllStudents();
            return _dal.SearchStudents(keyword.Trim());
        }

        // ── CREATE ────────────────────────────────────────────

        public int AddStudent(string firstName, string lastName, string email,
                              string phone, DateTime dob, DateTime enrollDate, decimal gpa)
        {
            // Business rule: GPA must be between 0 and 4
            if (gpa < 0 || gpa > 4.0m)
                throw new ArgumentOutOfRangeException("GPA must be between 0.00 and 4.00.");

            // Business rule: must be at least 15 years old
            int age = DateTime.Today.Year - dob.Year;
            if (age < 15)
                throw new ArgumentException("Student must be at least 15 years old.");

            return _dal.AddStudent(firstName, lastName, email,
                                   phone, dob, enrollDate, gpa);
        }

        // ── UPDATE ────────────────────────────────────────────

        public int UpdateStudent(int id, string firstName, string lastName,
                                 string email, string phone, DateTime dob, decimal gpa)
        {
            if (id <= 0) throw new ArgumentException("Invalid Student ID.");
            if (gpa < 0 || gpa > 4.0m)
                throw new ArgumentOutOfRangeException("GPA must be between 0.00 and 4.00.");

            return _dal.UpdateStudent(id, firstName, lastName, email, phone, dob, gpa);
        }

        // ── DELETE ────────────────────────────────────────────

        public bool DeleteStudent(int id)
        {
            if (id <= 0) throw new ArgumentException("Invalid Student ID.");
            return _dal.DeleteStudent(id) > 0;
        }
    }
}