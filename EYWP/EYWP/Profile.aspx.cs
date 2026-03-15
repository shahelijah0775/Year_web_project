using Microsoft.Win32;
using System;
using System.Data.SqlClient;
using System.Runtime.Remoting.Messaging;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EYWP
{
    public partial class Profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        private static SqlConnection ConnectToDbUsers()
        {
            string path = IsSql15()
                ? HttpContext.Current.Server.MapPath("App_Data/usersDB.mdf")
                : HttpContext.Current.Server.MapPath("App_Data/usersDBold.mdf");

            string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename="
                                + path
                                + ";Integrated Security=True;Connect Timeout=30";
            return new SqlConnection(connString);
        }
        private static SqlConnection ConnectToDbUserProfile()
        {
            string path = IsSql15()
                ? HttpContext.Current.Server.MapPath("App_Data/userProfile.mdf")
                : HttpContext.Current.Server.MapPath("App_Data/userProfileDBold.mdf");

            string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename="
                                + path
                                + ";Integrated Security=True;Connect Timeout=30";
            return new SqlConnection(connString);
        }
        private static bool IsSql15()
        {
            RegistryKey key = Registry.LocalMachine.OpenSubKey(
                @"SOFTWARE\Microsoft\Microsoft SQL Server\MSSQL15E.LOCALDB\MSSQLServer\CurrentVersion", false);
            return (key != null);
        }

        
        
    }
}