using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Appendix3Multi : System.Web.UI.Page
    {
        AppendixBAL Abl = new AppendixBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["LoginUserName"] == null)
            {
                Response.Redirect("/APRR/Views/Login.aspx");
            }
            else
            {
                if (!IsPostBack)
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    string ProjectID = "";
                    if (portalUser != null)
                    {
                        ProjectID = portalUser.UserID.ToString();
                    }
                    #region " Check Submission Flag "
                    Appendix1Bal objbal = new Appendix1Bal();
                    DataTable dtDetails = new DataTable();
                    dtDetails = objbal.GetAppendixDetailsSubmissionFlag(ProjectID);
                    string SubmissionFlag = "";
                    btnSave.Enabled = true;
                    btnSubmit.Enabled = true;
                    if (dtDetails.Rows.Count > 0)
                    {
                        SubmissionFlag = dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                        if (SubmissionFlag == "Y")
                        {
                            btnSave.Enabled = false;
                            btnSubmit.Enabled = false;
                        }
                    }
                    #endregion
                    Get_Appendix3_Details();

                }
            }

        }
        public void BindProjectName()
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    AppendixBAL abl = new AppendixBAL();
                    DataTable dt = abl.GetProjectNameAndDeptNameBAL(portalUser.UserID.ToString().Trim());
                    if (dt.Rows.Count > 0)
                    {
                        txtProjectName.Text = dt.Rows[0]["Project_Name"].ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public void Get_Appendix3_Details()
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    AppendixBAL abl = new AppendixBAL();
                    DataTable dt = abl.Get_Appendix3_Details_BAL(portalUser.UserID.ToString().Trim());
                    if (dt.Rows.Count > 0)
                    {
                        txtProjectName.Text = dt.Rows[0]["NameOfProject"].ToString();
                        txtDepartmentletterNo.Text = dt.Rows[0]["DeptLetterNo"].ToString();
                        txtEstimatedcostofProject.Text = dt.Rows[0]["EstimatedCostOfProject"].ToString();
                        txtDate.Text = Convert.ToDateTime(dt.Rows[0]["Date"]).ToString("dd/MM/yyyy");
                    }
                    else
                    {
                        BindProjectName();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        //public static int save()
        //{
        //    int res = 0;
        //    try
        //    {
        //        AppendixBAL abl = new AppendixBAL();
        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //        string projectName = txtProjectName.Text;
        //        string deptletter = txtDepartmentletterNo.Text;
        //        decimal estcost = Convert.ToDecimal(txtEstimatedcostofProject.Text);
        //        DateTime? date = DateTime.ParseExact(txtDate.Text, "dd/MM/yyyy", null);
        //        IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
        //        string sysip = ip.AddressList[0].ToString();
        //        res = 0; //abl.InsertAppendix3BAL(projectName, deptletter, date, estcost, portalUser.UserID.ToString().Trim(), System.DateTime.Now, sysip);
        //                 //if (res == 1)
        //                 //{
        //                 //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Saved Successfully','success');", true);
        //                 //    ClearControlls();
        //                 //}
        //                 //else
        //                 //{
        //                 //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Details Not Saved','error');", true);
        //                 //}
        //        return res;
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                AppendixBAL abl = new AppendixBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string projectName = txtProjectName.Text;
                string deptletter = txtDepartmentletterNo.Text;
                decimal estcost = Convert.ToDecimal(txtEstimatedcostofProject.Text);
                DateTime? date = DateTime.ParseExact(txtDate.Text, "dd/MM/yyyy", null);
                IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
                string sysip = ip.AddressList[0].ToString();
                bool res = abl.InsertAppendix3BAL(projectName, deptletter, date, estcost, portalUser.UserID.ToString().Trim(), System.DateTime.Now, sysip,"");
                if (res)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Saved Successfully','success');", true);
                    //ClearControlls();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Details Not Saved','error');", true);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public void ClearControlls()
        {
            txtDate.Text = "";
            txtDepartmentletterNo.Text = "";
            txtEstimatedcostofProject.Text = "";
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/Appendix2.aspx");
        }
        public string GeneratePdfs(string id)
        {
            RequestsBAL rbal = new RequestsBAL();
            DataSet ds = rbal.GetRequestsByCOLid(id);
            string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + pid + "\\" + id + "\\" + id + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"].ToString() + "\\" + pid + "\\" + id))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"].ToString() + "\\" + pid + "\\" + id);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/Form1Dynamic.aspx?t=" + id;
                    //string strappno = "?RequestId=" + lblAppNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    //if (report == "Requisitions")
                    //{
                    //    url = "http://localhost/Views/Form1.aspx";
                    //}
                    //else if (report == "Appendix-I")
                    //{
                    //    url = "http://localhost/Views/AppendixIReport.aspx";
                    //}
                    //else if (report == "Appendix-II")
                    //{
                    //    url = "http://localhost/Views/AppendixIIReport.aspx";
                    //}
                    //else if (report == "Appendix-III")
                    //{
                    //    url = "http://localhost/Views/AppendixIIIReport.aspx";

                    //}



                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + pid + "\\" + id;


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
                        p.StartInfo.Arguments = switches + " " + url + " " + id + ".pdf";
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
                            if (!p.WaitForExit(60000))
                            {
                                p.Kill();
                            }
                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                            // read the exit code, close process
                            int returnCode = p.ExitCode;
                            p.Close();
                            result = true;
                        }
                        catch (Exception ex)
                        {
                            p.Close();
                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                            //p.Close();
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
            }

            return fpath;
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            AppendixBAL abl = new AppendixBAL();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            if (portalUser != null)
            {
                //string path = GeneratePdfs(hfappno.Value);
                DataTable dt = abl.UpdateAppendix3FinalSubBAL(portalUser.UserID.ToString().Trim(),"");
                if (dt.Rows.Count > 0)
                {
                    if (dt.Rows[0]["ID"].ToString() == "1")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Submited!','Details Submited Successfully','success');", true);
                    }
                    else if (dt.Rows[0]["ID"].ToString() == "2")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save & Continue in Appendix-I(A)','error');", true);
                    }
                    else if (dt.Rows[0]["ID"].ToString() == "3")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save & Continue in Appendix-II','error');", true);
                    }
                    else if (dt.Rows[0]["ID"].ToString() == "4")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save & Continue in Appendix-III','error');", true);
                    }
                }
            }

        }
    }
}