using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;

namespace EYWP
{
    public class Helper
    {
        public static SqlConnection ConnectToDb()
        {
            string connString = ConfigurationManager
                .ConnectionStrings["EYWPConnection"].ConnectionString;
            return new SqlConnection(connString);
        }

        public static void DoQuery(string sql)
        {
            using (SqlConnection conn = ConnectToDb())
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public static bool IsExist(string sql)
        {
            using (SqlConnection conn = ConnectToDb())
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    return reader.Read();
                }
            }
        }

        public static DataTable ExecuteDataTable(string sql)
        {
            using (SqlConnection conn = ConnectToDb())
            {
                conn.Open();
                DataTable dt = new DataTable();
                using (SqlDataAdapter adapter = new SqlDataAdapter(sql, conn))
                {
                    adapter.Fill(dt);
                }
                return dt;
            }
        }
    }
}