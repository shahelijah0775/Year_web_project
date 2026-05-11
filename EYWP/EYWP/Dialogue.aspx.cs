using System;
using System.Diagnostics;

namespace EYWP
{
    public partial class Dialogue : System.Web.UI.Page
    {
        protected void btnSend_Click(object sender, EventArgs e)
        {
            string historian = ddlHistorian.SelectedValue;
            string message = txtMessage.Text.Trim();

            if (string.IsNullOrEmpty(message)) return;

            lblHistorianName.Text = ddlHistorian.SelectedItem.Text;  
            lblResponse.Text = RunPython(historian, message);
        }

        private string RunPython(string historian, string message)
        {
            var psi = new ProcessStartInfo
            {
                FileName = @"C:\Users\elijah\source\repos\Year_web_project1\EYWP\EYWP\.venv\Scripts\python.exe",
                Arguments = $"dialogue.py \"{historian}\" \"{message}\"",
                WorkingDirectory = Server.MapPath("~/"),
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                UseShellExecute = false,
                CreateNoWindow = true,
                StandardOutputEncoding = System.Text.Encoding.UTF8
            };

            using (var process = Process.Start(psi))
            {
                string output = process.StandardOutput.ReadToEnd();
                process.WaitForExit();
                return output;
            }
        }
    }
}