using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI;
using System.IO;
namespace EYWP
{
    public partial class EssayTutor : Page
    {

        protected void Page_Load(Object sender, EventArgs e)
        {

            if (Session["AnalysisResult"] == null)
            {
                Response.Redirect("PDFUploader.aspx");
                return;
            }

            string json = Session["AnalysisResult"].ToString();
            var report = JObject.Parse(json);

            string debugUser = Session["username"]?.ToString() ?? "NULL";
            string debugSaved = Session["ScoresSaved"]?.ToString() ?? "NULL";
            lblResult.Text = $"<p style='color:red'>DEBUG: username='{debugUser}' | ScoresSaved='{debugSaved}'</p>";

            lblResult.Text += $@"
<h3>Структурный анализ</h3>
<p>Соответствие теме: {report["analysis"]["structural_analysis"]["topic_compliance"]["score"]}/5 — {report["analysis"]["structural_analysis"]["topic_compliance"]["explanation"]}</p>
<p>Проблема: {report["analysis"]["structural_analysis"]["problem"]["analytical_quality"]} — {report["analysis"]["structural_analysis"]["problem"]["explanation"]}</p>
<p>Тезис: {report["analysis"]["structural_analysis"]["thesis"]["quality"]} — {report["analysis"]["structural_analysis"]["thesis"]["explanation"]}</p>
<p>Композиция: {report["analysis"]["structural_analysis"]["composition"]["score"]}/5 — {report["analysis"]["structural_analysis"]["composition"]["explanation"]}</p>
<p>Заключение: {report["analysis"]["structural_analysis"]["conclusion"]["explanation"]}</p>

<h3>Аргументация</h3>
<p>Оценка: {report["analysis"]["argumentation"]["score"]}/20 — {report["analysis"]["argumentation"]["explanation"]}</p>

<h3>Факт-чекинг</h3>
<p>Оценка: {report["fact_checking"]["fact_checking"]["score"]}/10 — {report["fact_checking"]["fact_checking"]["summary"]}</p>
<p>Термины: {report["fact_checking"]["term_checking"]["score"]}/5 — {report["fact_checking"]["term_checking"]["summary"]}</p>

<h3>Язык</h3>
<p>Стиль: {report["language"]["style"]["score"]}/5 — {report["language"]["style"]["explanation"]}</p>
<p>Грамматика: {report["language"]["grammar"]["score"]}/5 — {report["language"]["grammar"]["summary"]}</p>
";

            if (Session["ScoresSaved"] != null) return;

            string userName = Page.User.Identity.Name;
            if (string.IsNullOrEmpty(userName))
            {
                lblResult.Text += "<p style='color:red'>DEBUG: userName is null — сессия потеряна</p>";
                return;
            }

            int topicScore = report["analysis"]["structural_analysis"]["topic_compliance"]["score"]?.Value<int>() ?? 0;
            int compositionScore = report["analysis"]["structural_analysis"]["composition"]["score"]?.Value<int>() ?? 0;
            int argumentationScore = report["analysis"]["argumentation"]["score"]?.Value<int>() ?? 0;
            int factScore = report["fact_checking"]["fact_checking"]["score"]?.Value<int>() ?? 0;
            int termScore = report["fact_checking"]["term_checking"]["score"]?.Value<int>() ?? 0;
            int styleScore = report["language"]["style"]["score"]?.Value<int>() ?? 0;
            int grammarScore = report["language"]["grammar"]["score"]?.Value<int>() ?? 0;

            int totalScore = topicScore + compositionScore + argumentationScore + factScore + termScore + styleScore + grammarScore;
            lblResult.Text += $"<p style='color:red'>DEBUG: totalScore={totalScore}</p>";

            try
            {
                string connStr = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=userProfile;Integrated Security=True;Connect Timeout=30";
                using (var conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string sql = @"
                        UPDATE userProfileTbl
                        SET
                            lastScore     = @totalScore,
                            averageScore  = (averageScore * writtenEssays + @totalScore) / (writtenEssays + 1),
                            writtenEssays = writtenEssays + 1
                        WHERE uName = @userName";

                    using (var cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@totalScore", totalScore);
                        cmd.Parameters.AddWithValue("@userName", userName);
                        int rows = cmd.ExecuteNonQuery();
                        lblResult.Text += $"<p style='color:red'>DEBUG: rows affected={rows}</p>";
                    }
                }

                Session["ScoresSaved"] = true;
                GenerateSchedule(json, Page.User.Identity.Name);
            }
            catch (Exception ex)
            {
                lblResult.Text += $"<p style='color:red'>DB ERROR: {ex.Message}</p>";
            }

        }

            private void GenerateSchedule(string reportJson, string userName)
        {
            try
            {
                var psi = new System.Diagnostics.ProcessStartInfo
                {
                    FileName = @"C:\Users\elijah\source\repos\Year_web_project1\EYWP\EYWP\.venv\Scripts\python.exe",
                    Arguments = "schedule_gen.py",
                    WorkingDirectory = Server.MapPath("~/"),
                    RedirectStandardInput = true,
                    RedirectStandardOutput = true,
                    RedirectStandardError = true,
                    UseShellExecute = false,
                    CreateNoWindow = true,
                    StandardOutputEncoding = System.Text.Encoding.UTF8
                };

                using (var process = System.Diagnostics.Process.Start(psi))
                {
                    process.StandardInput.Write(reportJson);
                    process.StandardInput.Close();

                    string output = process.StandardOutput.ReadToEnd();
                    process.WaitForExit();

                    output = output.Trim().TrimStart('\uFEFF');
                    var tasks = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Newtonsoft.Json.Linq.JObject>>(output);

                    string connStr = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=userProfile;Integrated Security=True;Connect Timeout=30";
                    using (var conn = new System.Data.SqlClient.SqlConnection(connStr))
                    {
                        conn.Open();
                        foreach (var task in tasks)
                        {
                            var cmd = new System.Data.SqlClient.SqlCommand(@"
                        INSERT INTO Schedule (uName, taskDate, taskTitle, isAuto)
                        VALUES (@uName, @taskDate, @taskTitle, 1)", conn);
                            cmd.Parameters.AddWithValue("@uName", userName);
                            cmd.Parameters.AddWithValue("@taskDate", task["date"].ToString());
                            cmd.Parameters.AddWithValue("@taskTitle", task["task"].ToString());
                            cmd.ExecuteNonQuery();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                File.AppendAllText(Server.MapPath("~/python_log.txt"), "\nSchedule Error: " + ex.Message);
            }
        }
    }
}