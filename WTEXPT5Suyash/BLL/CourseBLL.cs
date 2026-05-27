// =============================================
// File: StudentMS.BLL / CourseBLL.cs
// Purpose: Business rules for Courses.
// =============================================

using StudentMS.Web.DAL;
using System;
using System.Data;

namespace StudentMS.Web.BLL
{
    public class CourseBLL
    {
        private readonly CourseDAL _dal = new CourseDAL();

        public DataTable GetAllCourses() => _dal.GetAllCourses();

        public DataTable GetCourseByID(int id)
        {
            if (id <= 0) throw new ArgumentException("Invalid Course ID.");
            return _dal.GetCourseByID(id);
        }

        public int AddCourse(string code, string name, int credits, string dept)
        {
            // Business rule: credits must be 1–6
            if (credits < 1 || credits > 6)
                throw new ArgumentOutOfRangeException("Credits must be between 1 and 6.");

            if (string.IsNullOrWhiteSpace(code) || string.IsNullOrWhiteSpace(name))
                throw new ArgumentException("Course code and name are required.");

            return _dal.AddCourse(code.ToUpper().Trim(), name.Trim(), credits, dept.Trim());
        }

        public int UpdateCourse(int id, string code, string name, int credits, string dept)
        {
            if (credits < 1 || credits > 6)
                throw new ArgumentOutOfRangeException("Credits must be between 1 and 6.");

            return _dal.UpdateCourse(id, code.ToUpper().Trim(), name.Trim(), credits, dept.Trim());
        }

        public bool DeleteCourse(int id) => _dal.DeleteCourse(id) > 0;
    }
}