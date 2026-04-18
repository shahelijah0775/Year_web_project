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
            PDFUploading();            
        }

        protected void PDFUploading()
        {
            Response.Redirect("PDFUploader.aspx");
        }

    }
}