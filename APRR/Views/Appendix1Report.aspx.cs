using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Appendix1Report : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    hfuserid.Value = portalUser.UserID.ToString();
                    hfrole.Value = portalUser.RoleID.ToString();
                    Bindprojects();
                   
                }
                else
                {
                    // Response.Redirect("~/VIEWS/Loginform.aspx");
                }
               
            }
        }
        protected void BindURL()
        {
            hlRequisitions.NavigateUrl= "~/Views/AppendixDocuments.aspx?t=" + Encrypted.EncyptIt("Requisitions");
            hlappendi.NavigateUrl= "~/Views/AppendixDocuments.aspx?t=" + Encrypted.EncyptIt("Appendix-I");
            hlappendii.NavigateUrl= "~/Views/AppendixDocuments.aspx?t=" + Encrypted.EncyptIt("Appendix-II");
            hlappendiii.NavigateUrl= "~/Views/AppendixDocuments.aspx?t=" + Encrypted.EncyptIt("Appendix-III");
            //if (type== "Requisitions")
            //{
            //    return 
            //}
            //else if (type== "AppendixI")
            //{
            //    return 
            //}
            //else if (type == "AppendixII")
            //{
            //    return 
            //}
            //else if (type == "AppendixIII")
            //{
            //    return 
            //}
            //else
            //{
            //    return "";
            //}
        }
        public void Bindprojects()
        {
            string userid = hfuserid.Value;
           DataSet ds= rbal.GetProjectsCRR();
            if (ds.Tables[0].Rows.Count>0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddlProjectName.DataSource = ds.Tables[0];
                    ddlProjectName.DataTextField = "Project_Name"; //DistID	MandalID	MandalName
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new ListItem("--Select--", "0")); 
            }
        }
        public bool GeneratePDFgeneral()
        {
            string servicetype = "01";
            DateTime pdfcretaedDate = DateTime.Now.Date;
            string service_id = "806";
            bool result = false;
            try
            {
                DateTime cretaedDate = DateTime.Now.Date;

                //string strappno = "?RequestId=" + lblAppNo.Text.Trim();
                //string strUserid = "&Userid=" + lblUserId.Text.Trim();
                string url;
                url = "http://localhost/Views/Form1Pdf.aspx";// + strappno + strUserid;

                string path = "E:\\APRR\\";
                string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                var wkhtmlDir = path + "CRR\\";
                var wkhtml = pathEXE + "Amaravathiack.exe";

                //   var wkhtmlDir = @"D:\Pdf\ICG\";
                //   var wkhtml = @"D:\PDFEXE\IncomeGen.exe";

                using (var p = new Process())
                {
                    p.StartInfo.CreateNoWindow = true;
                    p.StartInfo.RedirectStandardOutput = true;
                    p.StartInfo.RedirectStandardError = true;
                    p.StartInfo.RedirectStandardInput = true;
                    p.StartInfo.UseShellExecute = false;
                    p.StartInfo.FileName = wkhtml;
                    p.StartInfo.WorkingDirectory = wkhtmlDir;

                    string switches = "";
                    switches += "--print-media-type ";
                    switches += "--margin-top 5mm --margin-bottom 5mm --margin-right 10mm --margin-left 10mm ";
                    switches += "--page-size A4 ";
                    switches += "--disable-smart-shrinking";
                    p.StartInfo.Arguments = switches + " " + url + " " + "151020210101AM" + ".pdf";
                    try
                    {
                        p.Start();
                        //read output
                        byte[] buffer = new byte[327689];
                        byte[] file;
                        using (var ms = new MemoryStream())
                        {
                            while (true)
                            {
                                int read = p.StandardOutput.BaseStream.Read(buffer, 0, buffer.Length);

                                if (read <= 0)
                                {
                                    break;
                                }
                                ms.Write(buffer, 0, read);
                            }
                            file = ms.ToArray();
                        }
                        // wait or exit
                        p.WaitForExit();
                        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                        // read the exit code, close process
                        int returnCode = p.ExitCode;
                        p.Close();
                        result = true;
                    }
                    catch (Exception ex)
                    {

                        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                        p.Close();
                        //result = false;
                    }
                }
            }
            catch (Exception ex)
            {
                //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                ex.Message.ToString();
                result = false;
            }
            return result;
        }
      
        public bool GeneratePdfs(string report,string id)
        {
            string servicetype = "01";
            DateTime pdfcretaedDate = DateTime.Now.Date;
            string service_id = "806";
            bool result = false;
            string url=string.Empty;
            try
            {
                DateTime cretaedDate = DateTime.Now.Date;

                //string strappno = "?RequestId=" + lblAppNo.Text.Trim();
                //string strUserid = "&Userid=" + lblUserId.Text.Trim();
               
                if (report== "Requisitions")
                {
                    url = "http://localhost/Views/Form1.aspx";
                }
                else if (report=="Appendix-I")
                {
                    url = "http://localhost/Views/AppendixIReport.aspx";
                }
                else if (report == "Appendix-II")
                {
                    url = "http://localhost/Views/AppendixIIReport.aspx";
                }
                else if (report == "Appendix-III")
                {
                    url = "http://localhost/Views/AppendixIIIReport.aspx";
                }
            

                string path = "E:\\APRR\\CRR\\"+id;
                if (!Directory.Exists(path))
                {
                    Directory.CreateDirectory(path);
                }
                string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                var wkhtmlDir = path;
                var wkhtml = pathEXE + "Amaravathiack.exe";

                //   var wkhtmlDir = @"D:\Pdf\ICG\";
                //   var wkhtml = @"D:\PDFEXE\IncomeGen.exe";

                using (var p = new Process())
                {
                    p.StartInfo.CreateNoWindow = true;
                    p.StartInfo.RedirectStandardOutput = true;
                    p.StartInfo.RedirectStandardError = true;
                    p.StartInfo.RedirectStandardInput = true;
                    p.StartInfo.UseShellExecute = false;
                    p.StartInfo.FileName = wkhtml;
                    p.StartInfo.WorkingDirectory = wkhtmlDir;

                    string switches = "";
                    switches += "--print-media-type ";
                    switches += "--margin-top 5mm --margin-bottom 5mm --margin-right 10mm --margin-left 10mm ";
                    switches += "--page-size A4 ";
                    switches += "--disable-smart-shrinking";
                    p.StartInfo.Arguments = switches + " " + url + " " + report+DateTime.Now.ToString("ddMMyyyyhhmmsstt") + ".pdf";
                    try
                    {
                        p.Start();
                        //read output
                        byte[] buffer = new byte[327689];
                        byte[] file;
                        using (var ms = new MemoryStream())
                        {
                            while (true)
                            {
                                int read = p.StandardOutput.BaseStream.Read(buffer, 0, buffer.Length);

                                if (read <= 0)
                                {
                                    break;
                                }
                                ms.Write(buffer, 0, read);
                            }
                            file = ms.ToArray();
                        }
                        // wait or exit
                        p.WaitForExit();
                        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                        // read the exit code, close process
                        int returnCode = p.ExitCode;
                        p.Close();
                        result = true;
                    }
                    catch (Exception ex)
                    {

                        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                        p.Close();
                        //result = false;
                    }
                }
            }
            catch (Exception ex)
            {
                //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                ex.Message.ToString();
                result = false;
            }
            return result;
        }

        protected void lnkRequisitions_Click(object sender, EventArgs e)
        {
            GeneratePdfs("Requisitions",ddlProjectName.SelectedValue.ToString());
        }

        protected void lnkappendone_Click(object sender, EventArgs e)
        {
            GeneratePdfs("Appendix-I", ddlProjectName.SelectedValue.ToString());
        }

     
        protected void lnkappendtwo_Click(object sender, EventArgs e)
        {
            GeneratePdfs("Appendix-II", ddlProjectName.SelectedValue.ToString());
        }

        protected void lnkappendthree_Click(object sender, EventArgs e)
        {
            GeneratePdfs("Appendix-III", ddlProjectName.SelectedValue.ToString());
        }

        protected void lnkdetails_Click(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString()!="00")
            {
                Session["AppendixID"] = ddlProjectName.SelectedValue.ToString();
                pnlform.Visible = true;
                BindURL();
            }
        }

        protected void lnkrep1_Click(object sender, EventArgs e)
        {
            GeneratePdfs("Requisitions", ddlProjectName.SelectedValue.ToString());
        }
    }
}