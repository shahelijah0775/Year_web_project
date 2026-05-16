using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace EYWP
{
    public partial class Schedule : Page
    {
        string connStr = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=userProfile;Integrated Security=True;Connect Timeout=30";
        public void Page_load(object sender, EventArgs e)
        {
            if (!Page.User.Identity.IsAuthenticated)
            {
                Response.Redirect("Login.aspx");
                return;
            }
            if (!IsPostBack)
            {
                LoadTasks();
            }
        }
        private void LoadTasks()
        {
            string userName = Page.User.Identity.Name;
            using (var conn = new SqlConnection(connStr))
            {
                conn.Open();
                var cmd = new SqlCommand(@"
                    SELECT Id, taskDate, taskTitle, isDone, isAuto
                    FROM Schedule
                    WHERE uName = @u
                    ORDER BY taskDate ASC", conn);
                cmd.Parameters.AddWithValue("@u", userName);

                var reader = cmd.ExecuteReader();
                var tasks = new List<TaskItem>();
                while (reader.Read())
                {
                    tasks.Add(new TaskItem
                    {
                        Id = (int)reader["Id"],
                        TaskDate = ((DateTime)reader["taskDate"]).ToString("dd.MM.yyyy"),
                        TaskTitle = reader["taskTitle"].ToString(),
                        IsDone = (bool)reader["isDone"],
                        IsAuto = (bool)reader["isAuto"]
                    });
                }
                reader.Close();

                gvTasks.DataSource = tasks;
                gvTasks.DataBind();
            }
        }
            protected void btnAdd_Click(object sender, EventArgs e)
        {
            string title = txtTask.Text.Trim();
            string date = txtDate.Text.Trim();

            if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(date)) return;

            string userName = Page.User.Identity.Name;
            using (var conn = new SqlConnection(connStr))
            {
                conn.Open();
                var cmd = new SqlCommand(@"
                    INSERT INTO Schedule (uName, taskDate, taskTitle, isAuto)
                    VALUES (@u, @date, @title, 0)", conn);
                cmd.Parameters.AddWithValue("@u", userName);
                cmd.Parameters.AddWithValue("@date", DateTime.Parse(date));
                cmd.Parameters.AddWithValue("@title", title);
                cmd.ExecuteNonQuery();
            }

            txtTask.Text = "";
            txtDate.Text = "";
            LoadTasks();
        }
        protected void gvTasks_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());

            using (var conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlCommand cmd;

                if (e.CommandName == "ToggleDone")
                {
                    cmd = new SqlCommand("UPDATE Schedule SET isDone = ~isDone WHERE Id = @id", conn);
                }
                else 
                {
                    cmd = new SqlCommand("DELETE FROM Schedule WHERE Id = @id", conn);
                }

                cmd.Parameters.AddWithValue("@id", id);
                cmd.ExecuteNonQuery();
            }

            LoadTasks();
        }

        public class TaskItem
        {
            public int Id { get; set; }
            public string TaskDate { get; set; }
            public string TaskTitle { get; set; }
            public bool IsDone { get; set; }
            public bool IsAuto { get; set; }
        }
    }
}