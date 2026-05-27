// =============================================
// File: StudentMS.BLL / EnrollmentBLL.cs
// Purpose: Business rules for Enrollments.
// =============================================
using StudentMS.Web.DAL;
using System;
using System.Data;

namespace StudentMS.Web.BLL
{
    public class EnrollmentBLL
    {
        private readonly EnrollmentDAL _dal = new EnrollmentDAL();

        public DataTable GetAllEnrollments() => _dal.GetAllEnrollments();

        public DataTable GetEnrollmentsByStudent(int studentID)
        {
            if (studentID <= 0) throw new ArgumentException("Invalid Student ID.");
            return _dal.GetEnrollmentsByStudent(studentID);
        }

        public bool EnrollStudent(int studentID, int courseID)
        {
            if (studentID <= 0 || courseID <= 0)
                throw new ArgumentException("Invalid Student or Course ID.");

            return _dal.AddEnrollment(studentID, courseID) > 0;
        }

        public bool UpdateGrade(int enrollmentID, string grade)
        {
            // Valid grades: A+, A, A-, B+, B, B-, C+, C, C-, D, F
            string[] validGrades = { "A+", "A", "A-", "B+", "B", "B-", "C+", "C", "C-", "D", "F" };
            if (Array.IndexOf(validGrades, grade.ToUpper()) < 0)
                throw new ArgumentException("Invalid grade value.");

            return _dal.UpdateGrade(enrollmentID, grade.ToUpper()) > 0;
        }
    }
}