using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EYWP
{
    public partial class AdminPanel : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.User.Identity.IsAuthenticated)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsAdmin(Page.User.Identity.Name))
            {
                Response.Redirect("Profile.aspx");
                return;
            }

            if (!IsPostBack)
                LoadUsers();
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

        private void LoadUsers()
        {
            string connStr = ConfigurationManager.ConnectionStrings["UserDbConnection"].ConnectionString;
            using (var conn = new SqlConnection(connStr))
            {
                conn.Open();
                var cmd = new SqlCommand("SELECT uName, fName, lName, email, isAdmin FROM usersTbl", conn);
                var reader = cmd.ExecuteReader();
                gvUsers.DataSource = reader;
                gvUsers.DataBind();
            }
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteUser")
            {
                string uName = e.CommandArgument.ToString();

                if (uName == Page.User.Identity.Name)
                {
                    lblStatus.Text = "Нельзя удалить себя.";
                    return;
                }

                string connStr = ConfigurationManager.ConnectionStrings["UserDbConnection"].ConnectionString;
                using (var conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    var cmd = new SqlCommand("DELETE FROM usersTbl WHERE uName = @u", conn);
                    cmd.Parameters.AddWithValue("@u", uName);
                    cmd.ExecuteNonQuery();
                }
                string connStr2 = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=userProfile;Integrated Security=True;Connect Timeout=30";
                using (var conn2 = new SqlConnection(connStr2))
                {
                    conn2.Open();
                    var cmd2 = new SqlCommand("DELETE FROM userProfileTbl WHERE uName = @u", conn2);
                    cmd2.Parameters.AddWithValue("@u", uName);
                    cmd2.ExecuteNonQuery();
                }

                lblStatus.Text = $"Пользователь '{uName}' удалён.";
                LoadUsers();
            }
        }
    }
}