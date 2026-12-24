using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Form : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        public string FileName { get; internal set; }
        //public static bool HasFile { get; internal set; }



        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                if (fup.HasFile)
                {
                    if (ddlServer.SelectedValue == "119")
                    {
                        fup.SaveAs("E:\\UploadedFiles_Outside\\" + fup.FileName);
                        lbl.Text = "File Uploaded to 119 Server";
                        lbl.ForeColor = System.Drawing.Color.Green;
                    }
                    else if (ddlServer.SelectedValue == "57")
                    {
                        string ip = ConfigurationManager.AppSettings["57Upload"];
                        //string ip = @"\10.100.101.57\E$\UploadedFiles\";
                        if (!Directory.Exists(ip))
                        {
                            Directory.CreateDirectory(ip);
                        }
                        fup.SaveAs(ip + fup.FileName);
                        lbl.Text = "File Uploaded to 57 Server";
                        lbl.ForeColor = System.Drawing.Color.Green;
                    }
                    else if (ddlServer.SelectedValue == "118")
                    {
                        string ip = ConfigurationManager.AppSettings["118Upload"];
                        //string ip = @"\10.100.101.57\E$\UploadedFiles\";
                        if (!Directory.Exists(ip))
                        {
                            Directory.CreateDirectory(ip);
                        }
                        fup.SaveAs(ip + fup.FileName);
                        lbl.Text = "File Uploaded to 105 Server";
                        lbl.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        lbl.Text = "Fail";
                        lbl.ForeColor = System.Drawing.Color.Red;
                    }
                }
                else
                {
                    lbl.Text = "Fail";
                    lbl.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch (Exception ex)
            {
                lbl.Text = ex.Message;
            }
        }



        protected void Button1_Click(object sender, EventArgs e)
        {
            if (ddlDownload.SelectedValue != "0")
            {
                string strFileFormat = @"E:\Downloads\";
                string file = ddlDownload.SelectedItem.Text;
                string strFilePath = strFileFormat + file;
                HttpResponse response = HttpContext.Current.Response;
                response.Clear();
                response.AppendHeader("content-disposition", "attachment; filename=" + file);
                response.ContentType = "application/octet-stream";
                response.WriteFile(strFilePath);
                response.Flush();
                response.End();
                response.Redirect("FileUploadAll.aspx");
            }
            else
            {
                lbl.Text = "Select file to download";
            }
        }

        public void DownLoad()

        {
            DirectoryInfo di = new DirectoryInfo(@"E:\Downloads");
            foreach (FileInfo file in di.GetFiles())
            {
                ddlDownload.Items.Add(file.ToString());
            }
            ddlDownload.Items.Insert(0, new ListItem("--Select--", "0"));

        }
        public void EDownLoad()

        {
            DirectoryInfo di = new DirectoryInfo(@"E:\");
            foreach (FileInfo file in di.GetFiles())
            {

                ddlDownload.Items.Add(file.ToString());
            }
            ddlDownload.Items.Insert(0, new ListItem("--Select--", "0"));

        }

        protected void txtName_TextChanged(object sender, EventArgs e)
        {
            if (txtName.Text.ToUpper() == "D")
            {
                divHide.Visible = true;
                ddlDownload.Items.Clear();
                DownLoad();
                // EDownLoad();

            }
            else
            {
                divHide.Visible = false;
            }
        }

        protected void ddlServer_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlServer.SelectedValue == "57")
            {
                txtName.Visible = true;
            }
            else
            {
                txtName.Visible = false;

            }
        }


    }
}

