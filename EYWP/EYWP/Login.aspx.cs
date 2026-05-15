using BCrypt.Net;
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace EYWP
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.User.Identity.IsAuthenticated)
            {
                System.Web.Security.FormsAuthentication.SetAuthCookie(lblUsername.ToString(), false);
                Session["username"] = lblUsername;
                Response.Redirect("Profile.aspx", false);
                Response.Redirect("Profile.aspx", false);
                return;
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string inputUsername = txtUsername.Text.Trim();
            string inputPassword = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(inputUsername) || string.IsNullOrEmpty(inputPassword))
            {
                ShowResult(false, "Please enter both username and password.");
                return;
            }

            string validationMessage = ValidateUser(inputUsername, inputPassword);

            if (validationMessage == null)
            {
                System.Web.Security.FormsAuthentication.SetAuthCookie(inputUsername, false);
                Response.Redirect("Profile.aspx", false);
            }
            else
            {
                ShowResult(false, validationMessage);
            }
        }

        public string ValidateUser(string inputUsername, string inputPassword)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["UserDbConnection"].ConnectionString;
            string sqlQuery = "SELECT pw FROM [dbo].[usersTbl] WHERE uName = @username";

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand(sqlQuery, connection))
            {
                command.Parameters.AddWithValue("@username", inputUsername);
                connection.Open();

                object result = command.ExecuteScalar();

                if (result == null)
                    return "User wasn't found.";

                string dbPassword = result.ToString();

                return BCrypt.Net.BCrypt.Verify(inputPassword, dbPassword)
                    ? null
                    : "Incorrect password.";
            }
        }

        private void ShowResult(bool success, string message)
        {
            string bg = success ? "#d4edda" : "#f8d7da";
            string border = success ? "#c3e6cb" : "#f5c6cb";
            string color = success ? "#155724" : "#721c24";

            litResult.Text =
                "<div style='background:" + bg + ";border:1px solid " + border + ";color:" + color + ";" +
                "padding:15px;margin:20px 0;border-radius:4px;'>" +
                "<pre style='margin:0;white-space:pre-wrap;font-family:Arial,sans-serif;'>" +
                HttpUtility.HtmlEncode(message) +
                "</pre></div>";
        }
    }
}