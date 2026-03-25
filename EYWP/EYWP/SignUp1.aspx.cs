using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text;
using System.Web;
using System.Web.UI;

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

        // ------------------------------------------------------------------ //
        //  Collect form values, validate, insert into usersTbl                //
        // ------------------------------------------------------------------ //
        private void ProcessRegistration()
        {
            // --- Read every field that matches a DB column ---
            string uName = (Request.Form["username"] ?? "").Trim();
            string fName = (Request.Form["fName"] ?? "").Trim();
            string lName = (Request.Form["lName"] ?? "").Trim();
            string email = (Request.Form["email"] ?? "").Trim();
            string password = (Request.Form["password"] ?? "").Trim();
            string gender = (Request.Form["gender"] ?? "").Trim();
            string city = (Request.Form["city"] ?? "").Trim();
            string prefix = (Request.Form["prefix"] ?? "").Trim();
            string phone = (Request.Form["phone"] ?? "").Trim();

            // yearBorn — stored as INT in DB
            int yearBorn;
            if (!int.TryParse(Request.Form["yearBorn"], out yearBorn))
            {
                yearBorn = 0;
            }

            // hobbies — each is a checkbox; "1" if checked, "0" if not
            string hob1 = Request.Form["hob1"] == "1" ? "1" : "0";
            string hob2 = Request.Form["hob2"] == "1" ? "1" : "0";
            string hob3 = Request.Form["hob3"] == "1" ? "1" : "0";
            string hob4 = Request.Form["hob4"] == "1" ? "1" : "0";
            string hob5 = Request.Form["hob5"] == "1" ? "1" : "0";

            // --- Validate ---
            var errors = new StringBuilder();
            var user = new User(uName, fName, lName, email, password, gender, city, yearBorn, prefix, phone,
                                  hob1, hob2, hob3, hob4, hob5);

            string pwCheck = user.PasswordChecker(password);
            string emailCheck = user.EmailChecker(email);
            string yearCheck = user.YearBornChecker(yearBorn);
            string phoneCheck = user.PhoneChecker(prefix, phone);

            if (string.IsNullOrWhiteSpace(uName)) errors.AppendLine("Username is required.");
            if (string.IsNullOrWhiteSpace(fName)) errors.AppendLine("First name is required.");
            if (string.IsNullOrWhiteSpace(lName)) errors.AppendLine("Last name is required.");
            if (pwCheck != "Password is valid.") errors.AppendLine(pwCheck);
            if (emailCheck != "Email is valid.") errors.AppendLine(emailCheck);
            if (string.IsNullOrWhiteSpace(gender)) errors.AppendLine("Gender is required.");
            if (string.IsNullOrWhiteSpace(city)) errors.AppendLine("City is required.");
            if (yearCheck != "Year is valid.") errors.AppendLine(yearCheck);
            if (phoneCheck != "Phone is valid.") errors.AppendLine(phoneCheck);

            if (errors.Length > 0)
            {
                RenderResult(false, errors.ToString());
                return;
            }

            // --- Insert into DB ---
            string connStr = ConfigurationManager.ConnectionStrings["EYWPConnection"].ConnectionString;
            try
            {
                using (var conn = new SqlConnection(connStr))
                using (var cmd = new SqlCommand(@"
                    INSERT INTO [dbo].[usersTbl]
                        ([uName],[fName],[lName],[email],[gender],[city],[yearBorn],
                         [prefix],[phone],[hob1],[hob2],[hob3],[hob4],[hob5],[pw])
                    VALUES
                        (@uName,@fName,@lName,@email,@gender,@city,@yearBorn,
                         @prefix,@phone,@hob1,@hob2,@hob3,@hob4,@hob5,@pw)", conn))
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
                    cmd.Parameters.AddWithValue("@hob1", hob1);
                    cmd.Parameters.AddWithValue("@hob2", hob2);
                    cmd.Parameters.AddWithValue("@hob3", hob3);
                    cmd.Parameters.AddWithValue("@hob4", hob4);
                    cmd.Parameters.AddWithValue("@hob5", hob5);
                    cmd.Parameters.AddWithValue("@pw", password);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                RenderResult(true, $"Welcome, {HttpUtility.HtmlEncode(uName)}! Your account has been created.");
            }
            catch (SqlException ex)
            {
                // Duplicate primary key = username already taken
                if (ex.Number == 2627 || ex.Number == 2601)
                    RenderResult(false, "That username is already taken. Please choose another.");
                else
                    RenderResult(false, "A database error occurred. Please try again later.");
            }
        }

        // ------------------------------------------------------------------ //
        //  Render a success / error panel via the Literal control             //
        // ------------------------------------------------------------------ //
        private void RenderResult(bool success, string message)
        {
            string color = success ? "#d4edda" : "#f8d7da";
            string border = success ? "#c3e6cb" : "#f5c6cb";
            string text = success ? "#155724" : "#721c24";

            litResult.Text =
                $"<div style='background:{color};border:1px solid {border};color:{text};" +
                $"padding:15px;margin:20px 0;border-radius:5px;'>" +
                $"<pre style='margin:0;white-space:pre-wrap;'>{HttpUtility.HtmlEncode(message)}</pre>" +
                $"</div>";
        }
    }

    // ====================================================================== //
    //  Domain model — mirrors every column in usersTbl                        //
    // ====================================================================== //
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
        public string Hob1 { get; set; }
        public string Hob2 { get; set; }
        public string Hob3 { get; set; }
        public string Hob4 { get; set; }
        public string Hob5 { get; set; }

        public User(string uName, string fName, string lName, string email, string password,
                    string gender, string city, int yearBorn, string prefix, string phone,
                    string hob1, string hob2, string hob3, string hob4, string hob5)
        {
            UName = uName; FName = fName; LName = lName; Email = email;
            Password = password; Gender = gender; City = city; YearBorn = yearBorn;
            Prefix = prefix; Phone = phone;
            Hob1 = hob1; Hob2 = hob2; Hob3 = hob3; Hob4 = hob4; Hob5 = hob5;
        }

        // --- Validators ---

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

        public string YearBornChecker(int yearBorn)
        {
            int currentYear = DateTime.Today.Year;
            if (yearBorn < 1900 || yearBorn > currentYear)
                return $"Year of birth must be between 1900 and {currentYear}.";
            int age = currentYear - yearBorn;
            if (age < 13)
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