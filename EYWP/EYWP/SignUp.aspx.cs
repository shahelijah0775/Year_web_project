using System;
using System.Linq;
using System.Collections.Generic;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EYWP
{
    public partial class SignUp : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (IsPostBack)
            {
                ProcessRegistration();
            }
        }

        private void ProcessRegistration()
        {
            string username = Request.Form["username"];
            string password = Request.Form["password"];
            string email = Request.Form["email"];
            DateTime birthday;

            if (!DateTime.TryParse(Request.Form["birthday"], out birthday))
            {
                birthday = DateTime.MinValue;
            }

            if (!string.IsNullOrWhiteSpace(username) || !string.IsNullOrWhiteSpace(email))
            {
                var user = new User(username, password, birthday, email);
                string report = global::EYWP.User.BuildReport(user);

                Response.Write("<div style='background: #f0f0f0; padding: 15px; margin: 20px 0; border-radius: 5px;'>");
                Response.Write("<h3>Registration Results:</h3>");
                Response.Write("<pre>" + HttpUtility.HtmlEncode(report) + "</pre>");
                Response.Write("</div>");
            }
        }
    }

    public class User
    {
        string name;
        string password;
        DateTime birthday;
        string email;

        public User(string name, string password, DateTime birthday, string email)
        {
            this.name = name;
            this.password = password;
            this.birthday = birthday;
            this.email = email;
        }

        public string Name { get => name; set => name = value; }
        public string Password { get => password; set => password = value; }
        public DateTime Birthday { get => birthday; set => birthday = value; }
        public string Email { get => email; set => email = value; }

        public string PasswordChecker(string password)
        {
            if (string.IsNullOrEmpty(password) || password.Length < 8)
            {
                return "Password must be at least 8 characters long.";
            }

            bool hasUpper = false;
            bool hasLower = false;
            bool hasDigit = false;
            bool hasSpecial = false;

            foreach (var ch in password)
            {
                if (!hasUpper && char.IsUpper(ch)) hasUpper = true;
                else if (!hasLower && char.IsLower(ch)) hasLower = true;
                else if (!hasDigit && char.IsDigit(ch)) hasDigit = true;
                else if (!hasSpecial && !char.IsLetterOrDigit(ch)) hasSpecial = true;

                if (hasUpper && hasLower && hasDigit && hasSpecial)
                {
                    break;
                }
            }

            if (!hasUpper)
            {
                return "Password must contain at least one uppercase letter.";
            }
            if (!hasLower)
            {
                return "Password must contain at least one lowercase letter.";
            }
            if (!hasDigit)
            {
                return "Password must contain at least one digit.";
            }
            if (!hasSpecial)
            {
                return "Password must contain at least one special character.";
            }
            return "Password is valid.";
        }

        public string EmailChecker(string email)
        {
            if (string.IsNullOrWhiteSpace(email))
            {
                return "Email cannot be empty.";
            }
            try
            {
                var addr = new System.Net.Mail.MailAddress(email);
                return "Email is valid.";
            }
            catch
            {
                return "Email is not valid.";
            }
        }

        public string BirthdayChecker(DateTime birthday)
        {
            if (birthday == DateTime.MinValue)
            {
                return "Birthday not provided or invalid.";
            }
            var today = DateTime.Today;
            int age = today.Year - birthday.Year;
            if (birthday > today.AddYears(-age))
            {
                age--;
            }
            if (age < 13)
            {
                return "You must be at least 18 years old to sign up.";
            }
            return "Birthday is valid.";
        }

        public static string BuildReport(User user)
        {
            var outputBuilder = new StringBuilder();
            outputBuilder.AppendLine($"Name: {user.Name}");
            outputBuilder.AppendLine($"Password: {user.PasswordChecker(user.Password)}");
            outputBuilder.AppendLine($"Email: {user.EmailChecker(user.Email)}");
            outputBuilder.AppendLine($"Birthday: {user.Birthday:yyyy-MM-dd}");
            var today = DateTime.Today;
            int age = today.Year - user.Birthday.Year;
            if (user.Birthday > today.AddYears(-age)) age--;
            outputBuilder.AppendLine($"Computed Age: {age}");
            outputBuilder.AppendLine($"Birthday Check: {user.BirthdayChecker(user.Birthday)}");
            outputBuilder.AppendLine(new string('-', 40));
            return outputBuilder.ToString();
        }
    }
}