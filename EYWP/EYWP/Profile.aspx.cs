using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Web.UI;

namespace EYWP
{
    public partial class Profile : Page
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
                ShowAll();
            }
        }

        public class UserProfile
        {
            public string username { get; set; }
            public string fname { get; set; }
            public string lname { get; set; }
            public string email { get; set; }
            public string gender { get; set; }
            public string city { get; set; }
            public int yearBorn { get; set; }
            public string number { get; set; }
            public int writtenEssays { get; set; }
            public double averageScore { get; set; }
            public double lastScore { get; set; }
        }

        private UserProfile GetUserFromDB()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["UserProfileConnection"].ConnectionString;

            string sqlQuery = @"
                SELECT uName, fName, lName, email, gender, city,
                       yearBorn, prefix, phone, writtenEssays,
                       averageScore, lastScore
                FROM [dbo].[userProfileTbl]
                WHERE uName = @username";

            UserProfile profile = null;

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand(sqlQuery, connection))
            {
                command.Parameters.Add("@username", SqlDbType.NVarChar).Value = Page.User.Identity.Name;

                try
                {
                    connection.Open();
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            profile = new UserProfile
                            {
                                username = reader["uName"].ToString(),
                                fname = reader["fName"].ToString(),
                                lname = reader["lName"].ToString(),
                                email = reader["email"].ToString(),
                                gender = reader["gender"].ToString(),
                                city = reader["city"].ToString(),
                                yearBorn = Convert.ToInt32(reader["yearBorn"]),
                                number = reader["prefix"].ToString() + reader["phone"].ToString(),
                                writtenEssays = Convert.ToInt32(reader["writtenEssays"]),
                                averageScore = Convert.ToDouble(reader["averageScore"]),
                                lastScore = Convert.ToDouble(reader["lastScore"])
                            };
                        }
                    }
                }
                catch (Exception ex)
                {
                    Console.WriteLine(ex.Message);
                    litResult.Text = "<div style='color:red'>Error loading profile. Please try again later.</div>";
                }
            }

            return profile;
        }

        private void ShowAll()
        {
            UserProfile profile = GetUserFromDB();
            if (profile == null) return;

            uname.InnerText = profile.username;
            fname.InnerText = profile.fname;
            lname.InnerText = profile.lname;
            email.InnerText = profile.email ?? "";
            gender.InnerText = profile.gender;
            city.InnerText = profile.city;
            yearBorn.InnerText = profile.yearBorn.ToString();
            number.InnerText = profile.number;
            writtenEssays.InnerText = profile.writtenEssays.ToString();
            averageScore.InnerText = profile.averageScore.ToString();
            lastScore.InnerText = profile.lastScore.ToString();
        }
    }
}