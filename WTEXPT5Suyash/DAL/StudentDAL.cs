// =============================================
// File: StudentMS.DAL / StudentDAL.cs
// Purpose: All CRUD database operations for
//          the Students table.
// =============================================
using StudentMS.Web.DAL;
using System;
using System.Data;
using System.Data.SqlClient;

namespace StudentMS.Web.DAL
{
    public class StudentDAL
    {
        // ── READ ──────────────────────────────────────────────

        /// <summary>Returns all active students.</summary>
        public DataTable GetAllStudents()
        {
            string sql = @"SELECT StudentID, FirstName, LastName, Email,
                                  Phone, DateOfBirth, EnrollDate, GPA, IsActive
                           FROM Students
                           ORDER BY LastName, FirstName";
            return DBHelper.ExecuteQuery(sql);
        }

        /// <summary>Returns one student by ID.</summary>
        public DataTable GetStudentByID(int studentID)
        {
            string sql = @"SELECT * FROM Students WHERE StudentID = @ID";
            SqlParameter[] p = { new SqlParameter("@ID", studentID) };
            return DBHelper.ExecuteQuery(sql, p);
        }

        /// <summary>Search students by name or email.</summary>
        public DataTable SearchStudents(string keyword)
        {
            string sql = @"SELECT * FROM Students
                           WHERE FirstName  LIKE @kw
                              OR LastName   LIKE @kw
                              OR Email      LIKE @kw
                           ORDER BY LastName";
            SqlParameter[] p = { new SqlParameter("@kw", "%" + keyword + "%") };
            return DBHelper.ExecuteQuery(sql, p);
        }

        // ── CREATE ────────────────────────────────────────────

        /// <summary>Inserts a new student. Returns new StudentID.</summary>
        public int AddStudent(string firstName, string lastName, string email,
                              string phone, DateTime dob, DateTime enrollDate, decimal gpa)
        {
            string sql = @"INSERT INTO Students
                               (FirstName, LastName, Email, Phone, DateOfBirth, EnrollDate, GPA)
                           VALUES
                               (@FN, @LN, @Email, @Phone, @DOB, @Enroll, @GPA);
                           SELECT SCOPE_IDENTITY();";

            SqlParameter[] p = {
                new SqlParameter("@FN",     firstName),
                new SqlParameter("@LN",     lastName),
                new SqlParameter("@Email",  email),
                new SqlParameter("@Phone",  phone),
                new SqlParameter("@DOB",    dob),
                new SqlParameter("@Enroll", enrollDate),
                new SqlParameter("@GPA",    gpa)
            };

            object result = DBHelper.ExecuteScalar(sql, p);
            return Convert.ToInt32(result);
        }

        // ── UPDATE ────────────────────────────────────────────

        /// <summary>Updates an existing student record.</summary>
        public int UpdateStudent(int studentID, string firstName, string lastName,
                                 string email, string phone, DateTime dob, decimal gpa)
        {
            string sql = @"UPDATE Students
                           SET FirstName  = @FN,
                               LastName   = @LN,
                               Email      = @Email,
                               Phone      = @Phone,
                               DateOfBirth= @DOB,
                               GPA        = @GPA
                           WHERE StudentID = @ID";

            SqlParameter[] p = {
                new SqlParameter("@ID",    studentID),
                new SqlParameter("@FN",    firstName),
                new SqlParameter("@LN",    lastName),
                new SqlParameter("@Email", email),
                new SqlParameter("@Phone", phone),
                new SqlParameter("@DOB",   dob),
                new SqlParameter("@GPA",   gpa)
            };

            return DBHelper.ExecuteNonQuery(sql, p);
        }

        // ── DELETE ────────────────────────────────────────────

        /// <summary>Soft-deletes a student (sets IsActive = 0).</summary>
        public int DeleteStudent(int studentID)
        {
            string sql = "UPDATE Students SET IsActive = 0 WHERE StudentID = @ID";
            SqlParameter[] p = { new SqlParameter("@ID", studentID) };
            return DBHelper.ExecuteNonQuery(sql, p);
        }
    }
}