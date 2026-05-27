// =============================================
// File: StudentMS.DAL / EnrollmentDAL.cs
// Purpose: Database operations for Enrollments.
// =============================================
using StudentMS.Web.DAL;
using System.Data;
using System.Data.SqlClient;

namespace StudentMS.Web.DAL
{
    public class EnrollmentDAL
    {
        /// <summary>All enrollments with student and course names joined.</summary>
        public DataTable GetAllEnrollments()
        {
            string sql = @"
                SELECT e.EnrollmentID,
                       s.FirstName + ' ' + s.LastName AS StudentName,
                       c.CourseCode, c.CourseName,
                       e.EnrollDate, e.Grade
                FROM Enrollments e
                JOIN Students s ON e.StudentID = s.StudentID
                JOIN Courses  c ON e.CourseID  = c.CourseID
                ORDER BY e.EnrollDate DESC";
            return DBHelper.ExecuteQuery(sql);
        }

        /// <summary>Enrollments for a specific student.</summary>
        public DataTable GetEnrollmentsByStudent(int studentID)
        {
            string sql = @"
                SELECT e.EnrollmentID, c.CourseCode, c.CourseName,
                       c.Credits, e.EnrollDate, e.Grade
                FROM Enrollments e
                JOIN Courses c ON e.CourseID = c.CourseID
                WHERE e.StudentID = @SID";
            SqlParameter[] p = { new SqlParameter("@SID", studentID) };
            return DBHelper.ExecuteQuery(sql, p);
        }

        public int AddEnrollment(int studentID, int courseID)
        {
            string sql = @"INSERT INTO Enrollments (StudentID, CourseID, EnrollDate)
                           VALUES (@SID, @CID, GETDATE())";
            SqlParameter[] p = {
                new SqlParameter("@SID", studentID),
                new SqlParameter("@CID", courseID)
            };
            return DBHelper.ExecuteNonQuery(sql, p);
        }

        public int UpdateGrade(int enrollmentID, string grade)
        {
            string sql = "UPDATE Enrollments SET Grade = @Grade WHERE EnrollmentID = @ID";
            SqlParameter[] p = {
                new SqlParameter("@ID",    enrollmentID),
                new SqlParameter("@Grade", grade)
            };
            return DBHelper.ExecuteNonQuery(sql, p);
        }
    }
}