using BCrypt.Net;
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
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
            var report = Newtonsoft.Json.Linq.JObject.Parse(json);

            lblResult.Text = $@"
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

        }

    }
}