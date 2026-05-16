using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Text;
using System.Web.UI;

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

            // Рендерим секции
            var sb = new StringBuilder();
            sb.Append(Section("sec1", "Структурный анализ",
                $"Соответствие теме: <span class='score-badge'>{report["analysis"]["structural_analysis"]["topic_compliance"]["score"]}/5</span> — {report["analysis"]["structural_analysis"]["topic_compliance"]["explanation"]}<br/>" +
                $"Проблема: {report["analysis"]["structural_analysis"]["problem"]["analytical_quality"]} — {report["analysis"]["structural_analysis"]["problem"]["explanation"]}<br/>" +
                $"Тезис: {report["analysis"]["structural_analysis"]["thesis"]["quality"]} — {report["analysis"]["structural_analysis"]["thesis"]["explanation"]}<br/>" +
                $"Композиция: <span class='score-badge'>{report["analysis"]["structural_analysis"]["composition"]["score"]}/5</span> — {report["analysis"]["structural_analysis"]["composition"]["explanation"]}<br/>" +
                $"Заключение: {report["analysis"]["structural_analysis"]["conclusion"]["explanation"]}"));

            sb.Append(Section("sec2", "Аргументация",
                $"Оценка: <span class='score-badge'>{report["analysis"]["argumentation"]["score"]}/20</span> — {report["analysis"]["argumentation"]["explanation"]}"));

            sb.Append(Section("sec3", "Факт-чекинг",
                $"Оценка: <span class='score-badge'>{report["fact_checking"]["fact_checking"]["score"]}/10</span> — {report["fact_checking"]["fact_checking"]["summary"]}"));

            sb.Append(Section("sec4", "Термины",
                $"Оценка: <span class='score-badge'>{report["fact_checking"]["term_checking"]["score"]}/5</span> — {report["fact_checking"]["term_checking"]["summary"]}"));

            sb.Append(Section("sec5", "Стиль",
                $"Оценка: <span class='score-badge'>{report["language"]["style"]["score"]}/5</span> — {report["language"]["style"]["explanation"]}"));

            sb.Append(Section("sec6", "Грамматика",
                $"Оценка: <span class='score-badge'>{report["language"]["grammar"]["score"]}/5</span> — {report["language"]["grammar"]["summary"]}"));

            phResult.Controls.Add(new LiteralControl(sb.ToString()));

            // Сохраняем в БД один раз
            if (Session["ScoresSaved"] != null) return;

            string userName = Page.User.Identity.Name;
            if (string.IsNullOrEmpty(userName)) return;

            int topicScore = report["analysis"]["structural_analysis"]["topic_compliance"]["score"]?.Value<int>() ?? 0;
            int compositionScore = report["analysis"]["structural_analysis"]["composition"]["score"]?.Value<int>() ?? 0;
            int argumentationScore = report["analysis"]["argumentation"]["score"]?.Value<int>() ?? 0;
            int factScore = report["fact_checking"]["fact_checking"]["score"]?.Value<int>() ?? 0;
            int termScore = report["fact_checking"]["term_checking"]["score"]?.Value<int>() ?? 0;
            int styleScore = report["language"]["style"]["score"]?.Value<int>() ?? 0;
            int grammarScore = report["language"]["grammar"]["score"]?.Value<int>() ?? 0;
            int totalScore = topicScore + compositionScore + argumentationScore + factScore + termScore + styleScore + grammarScore;

            try
            {
                string connStr = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=userProfile;Integrated Security=True;Connect Timeout=30";
                using (var conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    var cmd = new SqlCommand(@"
                        UPDATE userProfileTbl
                        SET lastScore = @totalScore,
                            averageScore = (averageScore * writtenEssays + @totalScore) / (writtenEssays + 1),
                            writtenEssays = writtenEssays + 1
                        WHERE uName = @userName", conn);
                    cmd.Parameters.AddWithValue("@totalScore", totalScore);
                    cmd.Parameters.AddWithValue("@userName", userName);
                    cmd.ExecuteNonQuery();
                }

                Session["ScoresSaved"] = true;
                GenerateSchedule(json, userName);
            }
            catch (Exception ex)
            {
                File.AppendAllText(Server.MapPath("~/python_log.txt"), "\nDB Error: " + ex.Message);
            }
        }

        private string Section(string id, string title, string content)
        {
            return $@"
<div class='section-block'>
    <h3>{title}</h3>
    <p>{content}</p>
</div>";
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
                    var tasks = Newtonsoft.Json.JsonConvert.DeserializeObject<List<JObject>>(output);

                    string connStr = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=userProfile;Integrated Security=True;Connect Timeout=30";
                    using (var conn = new SqlConnection(connStr))
                    {
                        conn.Open();
                        foreach (var task in tasks)
                        {
                            var cmd = new SqlCommand(@"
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