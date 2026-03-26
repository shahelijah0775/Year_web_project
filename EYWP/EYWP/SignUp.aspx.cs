using BCrypt.Net;
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text;
using System.Web;
using System.Web.Security;
using System.Web.UI;

namespace EYWP
{
    public partial class SignUp : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
                ProcessRegistration();
        }

        private void ProcessRegistration()
        {
            string uName = (Request.Form["username"] ?? "").Trim();
            string fName = (Request.Form["fName"] ?? "").Trim();
            string lName = (Request.Form["lName"] ?? "").Trim();
            string password = (Request.Form["password"] ?? "").Trim();
            string email = (Request.Form["email"] ?? "").Trim();
            string gender = (Request.Form["gender"] ?? "").Trim();
            string city = (Request.Form["city"] ?? "").Trim();
            string prefix = (Request.Form["prefix"] ?? "").Trim();
            string phone = (Request.Form["phone"] ?? "").Trim();

            int yearBorn;
            if (!int.TryParse(Request.Form["yearBorn"], out yearBorn))
                yearBorn = 0;

            var user = new User(uName, fName, lName, email, password, gender, city, yearBorn, prefix, phone);
            var errors = new StringBuilder();

            if (string.IsNullOrWhiteSpace(uName)) errors.AppendLine("Username is required.");
            if (string.IsNullOrWhiteSpace(fName)) errors.AppendLine("First name is required.");
            if (string.IsNullOrWhiteSpace(lName)) errors.AppendLine("Last name is required.");
            if (string.IsNullOrWhiteSpace(gender)) errors.AppendLine("Gender is required.");
            if (string.IsNullOrWhiteSpace(city)) errors.AppendLine("City is required.");

            string pwCheck = user.PasswordChecker(password);
            string emailCheck = user.EmailChecker(email);
            string yearCheck = user.YearBornChecker(yearBorn);
            string phoneCheck = user.PhoneChecker(prefix, phone);

            if (pwCheck != "Password is valid.") errors.AppendLine(pwCheck);
            if (emailCheck != "Email is valid.") errors.AppendLine(emailCheck);
            if (yearCheck != "Year is valid.") errors.AppendLine(yearCheck);
            if (phoneCheck != "Phone is valid.") errors.AppendLine(phoneCheck);

            if (errors.Length > 0)
            {
                ShowResult(false, errors.ToString());
                return;
            }

            string hashedPassword = BCrypt.Net.BCrypt.HashPassword(password);

            try
            {
                string userDbConn = ConfigurationManager.ConnectionStrings["UserDbConnection"].ConnectionString;
                string userProfileConn = ConfigurationManager.ConnectionStrings["UserProfileConnection"].ConnectionString;

                // INSERT в userDB
                using (SqlConnection conn = new SqlConnection(userDbConn))
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO [dbo].[usersTbl] " +
                    "([uName],[fName],[lName],[email],[gender],[city],[yearBorn],[prefix],[phone],[pw]) " +
                    "VALUES (@uName,@fName,@lName,@email,@gender,@city,@yearBorn,@prefix,@phone,@pw)",
                    conn))
                {
                    cmd.Parameters.AddWithValue("@uName", uName);
                    cmd.Parameters.AddWithValue("@fName", fName);
                    cmd.Parameters.AddWithValue("@lName", lName);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.Parameters.AddWithValue("@gender", gender);
                    cmd.Parameters.AddWithValue("@city", city);
                    cmd.Parameters.AddWithValue("@yearBorn", yearBorn);
                    cmd.Parameters.AddWithValue("@prefix", prefix);
                    cmd.Parameters.AddWithValue("@phone", phone);
                    cmd.Parameters.AddWithValue("@pw", hashedPassword);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                // INSERT в userProfile
                using (SqlConnection conn = new SqlConnection(userProfileConn))
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO [dbo].[userProfileTbl] " +
                    "([uName],[fName],[lName],[email],[gender],[city],[yearBorn],[prefix],[phone],[pw],[writtenEssays],[averageScore],[lastScore]) " +
                    "VALUES (@uName,@fName,@lName,@email,@gender,@city,@yearBorn,@prefix,@phone,@pw,0,0,0)",
                    conn))
                {
                    cmd.Parameters.AddWithValue("@uName", uName);
                    cmd.Parameters.AddWithValue("@fName", fName);
                    cmd.Parameters.AddWithValue("@lName", lName);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.Parameters.AddWithValue("@gender", gender);
                    cmd.Parameters.AddWithValue("@city", city);
                    cmd.Parameters.AddWithValue("@yearBorn", yearBorn);
                    cmd.Parameters.AddWithValue("@prefix", prefix);
                    cmd.Parameters.AddWithValue("@phone", phone);
                    cmd.Parameters.AddWithValue("@pw", hashedPassword);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                FormsAuthentication.SetAuthCookie(uName, false);
                Response.Redirect("Profile.aspx");
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627 || ex.Number == 2601)
                    ShowResult(false, "That username is already taken. Please choose another.");
                else
                    ShowResult(false, "DB Error " + ex.Number + ": " + ex.Message);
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

    public class User
    {
        public string UName { get; set; }
        public string FName { get; set; }
        public string LName { get; set; }
        public string Email { get; set; }
        public string Password { get; set; }
        public string Gender { get; set; }
        public string City { get; set; }
        public int YearBorn { get; set; }
        public string Prefix { get; set; }
        public string Phone { get; set; }

        public User(string uName, string fName, string lName, string email, string password,
                    string gender, string city, int yearBorn, string prefix, string phone)
        {
            UName = uName; FName = fName; LName = lName;
            Email = email; Password = password;
            Gender = gender; City = city; YearBorn = yearBorn;
            Prefix = prefix; Phone = phone;
        }

        public string PasswordChecker(string password)
        {
            if (string.IsNullOrEmpty(password) || password.Length < 8)
                return "Password must be at least 8 characters long.";
            if (password.Length > 15)
                return "Password must be no more than 15 characters long.";

            bool hasUpper = false, hasLower = false, hasDigit = false, hasSpecial = false;
            foreach (char ch in password)
            {
                if (char.IsUpper(ch)) hasUpper = true;
                else if (char.IsLower(ch)) hasLower = true;
                else if (char.IsDigit(ch)) hasDigit = true;
                else if (!char.IsLetterOrDigit(ch)) hasSpecial = true;
            }
            if (!hasUpper) return "Password must contain at least one uppercase letter.";
            if (!hasLower) return "Password must contain at least one lowercase letter.";
            if (!hasDigit) return "Password must contain at least one digit.";
            if (!hasSpecial) return "Password must contain at least one special character.";
            return "Password is valid.";
        }

        public string EmailChecker(string email)
        {
            if (string.IsNullOrWhiteSpace(email)) return "Email cannot be empty.";
            if (email.Length > 50) return "Email must be no more than 50 characters.";
            try { var addr = new System.Net.Mail.MailAddress(email); return "Email is valid."; }
            catch { return "Email is not valid."; }
        }

        public string YearBornChecker(int yearBorn)
        {
            int currentYear = DateTime.Today.Year;
            if (yearBorn < 1900 || yearBorn > currentYear)
                return "Year of birth must be between 1900 and " + currentYear + ".";
            if (currentYear - yearBorn < 13)
                return "You must be at least 13 years old to sign up.";
            return "Year is valid.";
        }

        public string PhoneChecker(string prefix, string phone)
        {
            if (string.IsNullOrWhiteSpace(prefix)) return "Phone prefix is required.";
            if (string.IsNullOrWhiteSpace(phone)) return "Phone number is required.";
            if (phone.Length != 7) return "Phone number must be exactly 7 digits.";
            foreach (char c in phone)
                if (!char.IsDigit(c)) return "Phone number must contain digits only.";
            return "Phone is valid.";
        }
    }
}