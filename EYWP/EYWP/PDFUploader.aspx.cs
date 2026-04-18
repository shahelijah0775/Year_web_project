using System;
using System.IO;
using System.Web.UI;

namespace EYWP
{
    public partial class PDFUploader : Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (!fileUpload.HasFile)
            {
                ShowError("Please select a file.");
                return;
            }

            if (fileUpload.PostedFile.ContentType != "application/pdf")
            {
                ShowError("Only PDF files are allowed.");
                return;
            }

            if (fileUpload.PostedFile.ContentLength > 10 * 1024 * 1024)
            {
                ShowError("File is too large. Max size is 10MB.");
                return;
            }

            try
            {
                string uploadDir = Server.MapPath("~/UploadedFiles/");
                if (!Directory.Exists(uploadDir))
                    Directory.CreateDirectory(uploadDir);

                string fileName = "essay.pdf";
                string savePath = Path.Combine(uploadDir, fileName);

                fileUpload.SaveAs(savePath);
                Session["UploadedFilePath"] = savePath;

                back();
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
    }
}