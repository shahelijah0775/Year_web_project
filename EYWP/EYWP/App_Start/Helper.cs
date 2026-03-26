using Microsoft.Win32;
using System.Data.SqlClient;
using System.Web;

namespace EYWP
{
    public static class Helper
    {
        private static bool IsSql15()
        {
            var key = Microsoft.Win32.Registry.LocalMachine.OpenSubKey(
                @"SOFTWARE\Microsoft\Microsoft SQL Server\MSSQL15E.LOCALDB\MSSQLServer\CurrentVersion", false);
            return (key != null);
        }
        public static SqlConnection ConnectToDb()
        {
            string path = IsSql15()
                ? HttpContext.Current.Server.MapPath("App_Data/usersDB.mdf")
                : HttpContext.Current.Server.MapPath("App_Data/usersDBold.mdf");

            string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename="
                                + path + ";Integrated Security=True;Connect Timeout=30";
            return new SqlConnection(connString);
        }
        public static SqlConnection ConnectToProfileDb()
        {
            string path = IsSql15()
                ? HttpContext.Current.Server.MapPath("App_Data/userProfile.mdf")
                : HttpContext.Current.Server.MapPath("App_Data/userProfileDBold.mdf");

            string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename="
                                + path + ";Integrated Security=True;Connect Timeout=30";
            return new SqlConnection(connString);
        }
    }
}