// =============================================
// File: StudentMS.DAL / CourseDAL.cs
// Purpose: CRUD database operations for Courses.
// =============================================
using StudentMS.Web.DAL;
using System;
using System.Data;
using System.Data.SqlClient;

namespace StudentMS.Web.DAL
{
    public class CourseDAL
    {
        public DataTable GetAllCourses()
        {
            string sql = "SELECT * FROM Courses WHERE IsActive = 1 ORDER BY CourseCode";
            return DBHelper.ExecuteQuery(sql);
        }

        public DataTable GetCourseByID(int courseID)
        {
            string sql = "SELECT * FROM Courses WHERE CourseID = @ID";
            SqlParameter[] p = { new SqlParameter("@ID", courseID) };
            return DBHelper.ExecuteQuery(sql, p);
        }

        public int AddCourse(string code, string name, int credits, string dept)
        {
            string sql = @"INSERT INTO Courses (CourseCode, CourseName, Credits, Department)
                           VALUES (@Code, @Name, @Credits, @Dept);
                           SELECT SCOPE_IDENTITY();";
            SqlParameter[] p = {
                new SqlParameter("@Code",    code),
                new SqlParameter("@Name",    name),
                new SqlParameter("@Credits", credits),
                new SqlParameter("@Dept",    dept)
            };
            return Convert.ToInt32(DBHelper.ExecuteScalar(sql, p));
        }

        public int UpdateCourse(int id, string code, string name, int credits, string dept)
        {
            string sql = @"UPDATE Courses
                           SET CourseCode = @Code, CourseName = @Name,
                               Credits = @Credits, Department = @Dept
                           WHERE CourseID = @ID";
            SqlParameter[] p = {
                new SqlParameter("@ID",      id),
                new SqlParameter("@Code",    code),
                new SqlParameter("@Name",    name),
                new SqlParameter("@Credits", credits),
                new SqlParameter("@Dept",    dept)
            };
            return DBHelper.ExecuteNonQuery(sql, p);
        }

        public int DeleteCourse(int id)
        {
            string sql = "UPDATE Courses SET IsActive = 0 WHERE CourseID = @ID";
            SqlParameter[] p = { new SqlParameter("@ID", id) };
            return DBHelper.ExecuteNonQuery(sql, p);
        }
    }
}