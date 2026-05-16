using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.Security;
using System.Web.UI;

namespace EYWP
{
    public partial class Site : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.User.Identity.IsAuthenticated)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            { 
                string userName = Page.User.Identity.Name;
                pnlAdmin.Visible = IsAdmin(userName);
            }
        }

        private bool IsAdmin(string userName)
        {
            string connStr = ConfigurationManager.ConnectionStrings["UserDbConnection"].ConnectionString;
            using (var conn = new SqlConnection(connStr))
            {
                conn.Open();
                var cmd = new SqlCommand("SELECT isAdmin FROM usersTbl WHERE uName = @u", conn);
                cmd.Parameters.AddWithValue("@u", userName);
                object result = cmd.ExecuteScalar();
                return result != null && (bool)result;
            }
        }

        protected void lbLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}