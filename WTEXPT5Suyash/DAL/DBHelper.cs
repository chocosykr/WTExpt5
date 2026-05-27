// =============================================
// File: StudentMS.DAL / DBHelper.cs
// Purpose: Central database connection helper
//          used by all DAL classes.
// =============================================
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace StudentMS.Web.DAL
{
    public static class DBHelper
    {
        // Read connection string from Web.config of the Web project
        private static readonly string _connStr =
            ConfigurationManager.ConnectionStrings["StudentDB"].ConnectionString;

        /// <summary>Returns an open SqlConnection.</summary>
        public static SqlConnection GetConnection()
        {
            SqlConnection conn = new SqlConnection(_connStr);
            conn.Open();
            return conn;
        }

        /// <summary>
        /// Executes a SELECT query and returns a DataTable.
        /// </summary>
        public static DataTable ExecuteQuery(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        /// <summary>
        /// Executes INSERT / UPDATE / DELETE.
        /// Returns number of rows affected.
        /// </summary>
        public static int ExecuteNonQuery(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                return cmd.ExecuteNonQuery();
            }
        }

        /// <summary>
        /// Returns a single scalar value (e.g. COUNT, MAX).
        /// </summary>
        public static object ExecuteScalar(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                return cmd.ExecuteScalar();
            }
        }
    }
}