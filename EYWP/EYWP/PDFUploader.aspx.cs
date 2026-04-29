using PdfiumViewer;
using System;
using System.Drawing;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EYWP
{
    public partial class PDFUploader : Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (!fileUpload.HasFile) { ShowError("Please select a file."); return; }
            if (fileUpload.PostedFile.ContentType != "application/pdf") { ShowError("Only PDF files are allowed."); return; }
            if (fileUpload.PostedFile.ContentLength > 10 * 1024 * 1024) { ShowError("File is too large."); return; }

            try
            {
                string uploadDir = Server.MapPath("~/UploadedFiles/");
                if (!Directory.Exists(uploadDir)) Directory.CreateDirectory(uploadDir);

                string savePath = Path.Combine(uploadDir, "essay.pdf");
                fileUpload.SaveAs(savePath);

                string imageDir = Server.MapPath("~/App_Data/");
                PDF2Images(savePath, imageDir);

                string pythonPath = @"C:\Users\elijah\source\repos\Year_web_project1\EYWP\EYWP\venv_paddle\Scripts\python.exe";
                string scriptPath = Server.MapPath("~/main.py");

                var process = new System.Diagnostics.Process();
                process.StartInfo.FileName = pythonPath;
                process.StartInfo.Arguments = $"\"{scriptPath}\"";
                process.StartInfo.WorkingDirectory = Server.MapPath("~/");
                process.StartInfo.RedirectStandardOutput = true;
                process.StartInfo.RedirectStandardError = true;
                process.StartInfo.UseShellExecute = false;
                process.Start();

                string output = process.StandardOutput.ReadToEnd();
                string error = process.StandardError.ReadToEnd();
                process.WaitForExit();

                File.WriteAllText(Server.MapPath("~/python_log.txt"), output + "\n" + error);

                string reportPath = Server.MapPath("~/final_report.json");
                if (File.Exists(reportPath))
                {
                    Session["AnalysisResult"] = File.ReadAllText(reportPath);
                    Response.Redirect("EssayTutor.aspx");
                }
                else
                {
                    ShowError("Analysis failed. Check python_log.txt. Error: " + error);
                }
            }
            catch (Exception ex)
            {
                ShowError("Upload failed: " + ex.Message);
            }
        }

        protected void back()
        {
            Response.Redirect("EssayTutor.aspx");
        }

        private void ShowError(string message)
        {
            lblStatus.Text = $"<div class='alert alert-danger mt-3'>{message}</div>";
        }
        public static void PDF2Images(string savePath, string outputDir)
        {
            using (PdfiumViewer.PdfDocument document = PdfiumViewer.PdfDocument.Load(savePath))
            {
                for (int i = 0; i < document.PageCount; i++)
                {
                    using (System.Drawing.Image image = document.Render(i, 200, 200, true))
                    {
                        image.Save(Path.Combine(outputDir, $"page_{i + 1}.jpg"));
                    }
                }
            }
        }
    }
}