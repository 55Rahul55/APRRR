using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class ApplicationUploads : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            try
            {
                DateTime Now = DateTime.Now;
                string CurrentDate = Now.Year.ToString() + Now.Month.ToString() + Now.Day.ToString() +
                                     Now.Hour.ToString() + Now.Minute.ToString() + Now.Second.ToString();

                if (uploadFiles.HasFiles)
                {
                    lblNoofFiles.Text = "Total Files :- " + uploadFiles.PostedFiles.Count;

                    foreach (HttpPostedFile file in uploadFiles.PostedFiles)
                    {
                        file.SaveAs(System.IO.Path.Combine("E:\\APRRPackagesDocs\\Uploads\\", CurrentDate + "_" + file.FileName));
                        lblFilesUploaded.Text += String.Format("{0} <br/> ", "File Name :-" + file.FileName);
                    }

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "MSG", "alert(File Size must not be greater than 2GB)", true);
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

    }
}