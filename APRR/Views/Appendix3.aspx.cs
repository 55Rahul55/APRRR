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
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Appendix3 : System.Web.UI.Page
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
                    //divPopup.Visible = false;

                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    string ProjectID = "";
                    if (portalUser != null)
                    {
                        // ProjectID = portalUser.UserID.ToString();
                    }
                    if (Session["Apptype"] != null && Session["AppNo"] != null)
                    {

                        if (Session["AppNo"].ToString() != "")
                        {
                            ProjectID = Session["AppNo"].ToString().Trim();
                            hfappno.Value = ProjectID;

                        }
                        else
                        {
                            hfappno.Value = "";
                            Response.Redirect("/APRR/Views/Appendix1.aspx");
                        }

                    }
                    else
                    {
                        Response.Redirect("/APRR/Views/Appendix1.aspx");
                        hfappno.Value = "";
                    }
                    #region " Check Submission Flag "

                   
                    Get_Appendix3_Details();

                    BindReports(hfappno.Value.Trim());
                    string ProjectId = hfappno.Value.Trim();
                    lblFProjectId.Text = ProjectId;
                    lblAProjectId.Text = ProjectId;
                    lblA2ProjectId.Text = ProjectId;
                    lblA3ProjectId.Text = ProjectId;

                    CheckSubmission(hfappno.Value);

                    #endregion


                }
            }

        }

        public void CheckSubmission(string ProjectID)
        {
            Appendix1Bal objbal = new Appendix1Bal();
            DataTable dtDetails = new DataTable();
            dtDetails = objbal.GetAppendixDetailsSubmissionFlag(ProjectID);
            string SubmissionFlag = "";
            btnSave.Enabled = true;
            btnSubmit.Enabled = true;
            if (dtDetails.Rows.Count > 0)
            {
                SubmissionFlag = dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                hdnSubmitFlag.Value= dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                if (SubmissionFlag == "Y")
                {
                    btnSave.Enabled = false;
                    btnSubmit.Enabled = false;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton();", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "ShowButton();", true);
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
                if (hfappno.Value != "")
                {
                    AppendixBAL abl = new AppendixBAL();
                    DataTable dt = abl.Get_Appendix3_Details_BAL(hfappno.Value.Trim());
                    if (dt.Rows.Count > 0)
                    {
                        txtProjectName.Text = dt.Rows[0]["NameOfProject"].ToString();
                        txtDepartmentletterNo.Text = dt.Rows[0]["DeptLetterNo"].ToString();
                        txtEstimatedcostofProject.Text = dt.Rows[0]["EstimatedCostOfProject"].ToString();
                        //txtDate.Text = Convert.ToDateTime(dt.Rows[0]["Date"]).ToString("dd/MM/yyyy");
                        txtDate.Text = dt.Rows[0]["Date"].ToString();

                        //txtProjectName.ReadOnly = true;
                        txtDepartmentletterNo.ReadOnly = true;
                        txtEstimatedcostofProject.ReadOnly = true;
                        txtDate.Enabled = false;
                    }
                    else
                    {
                        BindProjectName();
                        txtDepartmentletterNo.ReadOnly = false;
                        txtEstimatedcostofProject.ReadOnly = false;
                        txtDate.Enabled = true;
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
                System.Threading.Thread.Sleep(5000);
                AppendixBAL abl = new AppendixBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string projectName = txtProjectName.Text;
                string deptletter = txtDepartmentletterNo.Text;
                decimal estcost = Convert.ToDecimal(txtEstimatedcostofProject.Text);
                DateTime? date = DateTime.ParseExact(txtDate.Text, "dd/MM/yyyy", null);
                IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
                string sysip = ip.AddressList[0].ToString();
                bool res = abl.InsertAppendix3BAL(projectName, deptletter, date, estcost, portalUser.UserID.ToString().Trim(), System.DateTime.Now, sysip, hfappno.Value);
                if (res)
                {
                    BindReports(hfappno.Value.Trim());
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

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            System.Threading.Thread.Sleep(5000);
            //string mobileno = string.Empty;
            AppendixBAL abl = new AppendixBAL();
            //if (Session["Mobileno"].ToString() != "" || Session["Mobileno"].ToString() != null)
            //{
            //    mobileno = Session["Mobileno"].ToString();
            //}
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            if (hfappno.Value != "")
            {

                #region " Check Data in Appendix 1A, Appendix 2 & 3 "
                string Flag = "";
                DataTable dtData = new DataTable();
                dtData = abl.GetAppendixFinalSubmissionFlag(hfappno.Value.Trim());
                if (dtData.Rows.Count>0)
                {
                    Flag = dtData.Rows[0]["ID"].ToString();
                }

                #endregion
                if (Flag.Trim() == "1") // Success
                {
                    string path = GeneratePdfs(hfappno.Value);
                    DataTable dt = abl.UpdateAppendix3FinalSubBAL(hfappno.Value, path);
                    if (dt.Rows.Count > 0)
                    {
                        if (dt.Rows[0]["ID"].ToString() == "1")
                        {
                            DataTable edt = abl.GetProjectNameAndDeptNameBAL(portalUser.UserID.ToString().Trim());
                            string msg = string.Format(SMSTemplates.ProjectSubmission, edt.Rows[0]["Project_Name"].ToString());
                            SendSMSService.Sendmessage(msg, edt.Rows[0]["Mobile"].ToString());
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                title: 'Submited!',
                                text: 'Details Submited Successfully',
                                icon: 'success'
                            }).then((value) => {
                                window.location ='ReqrptDashBoard.aspx';
                            });", true);
                            // ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Submited!','Details Submited Successfully','success');", true);
                            CheckSubmission(hfappno.Value);
                            BindReports(hfappno.Value.Trim());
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
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save in Appendix-III','error');", true);
                        }
                    }

                }
                else if (Flag.Trim() == "2")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save & Continue in Appendix-I(A)','error');", true);
                }
                else if (Flag.Trim() == "3")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save & Continue in Appendix-II','error');", true);
                }
                else if (Flag.Trim() == "4")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save in Appendix-III','error');", true);
                }
            }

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
                    PdfConvert.ConvertHtmlToPdf(url, fpath);
                    //   var wkhtmlDir = @"D:\Pdf\ICG\";
                    //   var wkhtml = @"D:\PDFEXE\IncomeGen.exe";

                    //using (var p = new Process())
                    //{
                    //    p.StartInfo.CreateNoWindow = true;
                    //    p.StartInfo.RedirectStandardOutput = true;
                    //    p.StartInfo.RedirectStandardError = true;
                    //    p.StartInfo.RedirectStandardInput = true;
                    //    p.StartInfo.UseShellExecute = false;
                    //    p.StartInfo.FileName = wkhtml;
                    //    p.StartInfo.WorkingDirectory = wkhtmlDir;

                    //    string switches = "";
                    //    switches += "--print-media-type ";
                    //    switches += "--margin-top 5mm --margin-bottom 5mm --margin-right 10mm --margin-left 10mm ";
                    //    switches += "--page-size A4 ";
                    //    switches += "--disable-smart-shrinking";
                    //    p.StartInfo.Arguments = switches + " " + url + " " + id + ".pdf";
                    //    try
                    //    {
                    //        p.Start();
                    //        //read output
                    //        byte[] buffer = new byte[327689];
                    //        byte[] file;
                    //        using (var ms = new MemoryStream())
                    //        {
                    //            while (true)
                    //            {
                    //                int read = p.StandardOutput.BaseStream.Read(buffer, 0, buffer.Length);

                    //                if (read <= 0)
                    //                {
                    //                    break;
                    //                }
                    //                ms.Write(buffer, 0, read);
                    //            }
                    //            file = ms.ToArray();
                    //        }
                    //        // wait or exit
                    //        if (!p.WaitForExit(60000))
                    //        {
                    //            p.Kill();
                    //        }
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                    //        // read the exit code, close process
                    //        int returnCode = p.ExitCode;
                    //        p.Close();
                    //        result = true;
                    //    }
                    //    catch (Exception ex)
                    //    {
                    //        p.Close();
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                    //        //p.Close();
                    //        //result = false;
                    //    }
                    //}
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


        #region " Popup "

        public void BindReports(string ProjectId)
        {
            try
            {
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                ds = ubal.GetAppendixReportsDataDynamicPreview(ProjectId);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    // lblName.Text = "నవీన్";
                    lblName.Text = ds.Tables[0].Rows[0]["DeptName"].ToString();
                    //lblName.Text = "";
                    lblDesignationName.Text = ds.Tables[0].Rows[0]["Designation"].ToString();
                    lblDistrict.Text = ds.Tables[0].Rows[0]["DistName"].ToString();
                    lblAcquire.Text = ds.Tables[0].Rows[0]["Acres"].ToString();
                    lblProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblFProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblAProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblA2ProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblA3ProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblNameproject.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();



                }
                if (ds.Tables[1].Rows.Count > 0)
                {
                    lblProject.Text = ds.Tables[1].Rows[0]["Project_Name"].ToString();
                    lblDistricName.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                    lblMandalName.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                    lblVillageName.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                    lblAreaAgri.Text = ds.Tables[1].Rows[0]["Area_Agri_Land"].ToString();
                    lblReason.Text = ds.Tables[1].Rows[0]["Reason_Agri"].ToString();
                }
                if (ds.Tables[3].Rows.Count > 0)
                {
                    lblReason2.Text = ds.Tables[3].Rows[0]["Reason_NonAgri"].ToString();
                }
                if (ds.Tables[5].Rows.Count > 0)
                {
                    lblNameOfProject.Text = ds.Tables[5].Rows[0]["NameOfProject"].ToString();
                    lblDepartment.Text = ds.Tables[5].Rows[0]["NameOfDept"].ToString();
                    lblDesignation.Text = ds.Tables[5].Rows[0]["Requisition_Sign"].ToString();
                    lblPurpose.Text = ds.Tables[5].Rows[0]["PurposeOfAcquisition"].ToString();
                    lblReq1.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(1) of the Act by the GovDepartment"].ToString();
                    lblReq2.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(1)(a) to 2(1) (f) of the Act"].ToString();
                    lblReq3.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(2) (a) or (b) of the Act"].ToString();
                    lblFamilies.Text = ds.Tables[5].Rows[0]["How many families are affected as described u/s 3(c)(i) to (vi) of the Act"].ToString();
                    lblReq4.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 40 of the Act"].ToString();
                    lblGround.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 40 of the Act on what ground"].ToString();
                    lblLandacquired.Text = ds.Tables[5].Rows[0]["land to be acquired already been taken over form the owners by private negotiation"].ToString();
                    lblDate.Text = ds.Tables[5].Rows[0]["what date and on what terms"].ToString();
                    lblDateofissue.Text = ds.Tables[5].Rows[0]["Date of issue of administrative approval for the project"].ToString();
                    lblDelayReason.Text = ds.Tables[5].Rows[0]["Reasons for delay in filing requisition"].ToString();
                    lblpossession.Text = ds.Tables[5].Rows[0]["By what time possession of the land is required"].ToString();
                }

                if (ds.Tables[6].Rows.Count > 0)
                {
                    lblDeparmentLetter.Text = ds.Tables[6].Rows[0]["DeptLetterNo"].ToString();
                    lblDeptDate.Text = ds.Tables[6].Rows[0]["Dated"].ToString();
                    lblEstimateCost.Text = ds.Tables[6].Rows[0]["EstimatedCostOfProject"].ToString();
                }

                if (ds.Tables[9].Rows.Count > 0)
                {
                    lbltotalareaunderrequisitionagri.Text = ds.Tables[9].Rows[0]["Agri_Total"].ToString();
                    lbltotalareaunderrequisitionnonagri.Text = ds.Tables[9].Rows[0]["Non_Agri_Total"].ToString();
                }
                if (ds.Tables[10].Rows.Count > 0)
                {
                    pnlappendix1agri.Visible = true;
                    repappendix1agri.DataSource = ds.Tables[10];
                    repappendix1agri.DataBind();
                    decimal TotSaleExtent = 0, AreaUnderRequisition = 0;


                    foreach (DataRow ext in ds.Tables[10].Rows)
                    {
                        TotSaleExtent += Convert.ToDecimal(ext["Agri_Total"].ToString());

                    }


                    Label lblagritotal = repappendix1agri.Controls[repappendix1agri.Controls.Count - 1].Controls[0].FindControl("lblagritotal") as Label;
                    lblagritotal.Text = TotSaleExtent.ToString();
                }
                else
                {
                    pnlappendix1agri.Visible = false;
                }

                if (ds.Tables[11].Rows.Count > 0)
                {
                    pnlappendix1nonagri.Visible = true;
                    repappendix1nonagri.DataSource = ds.Tables[11];
                    repappendix1nonagri.DataBind();
                    decimal TotSaleExtent = 0, AreaUnderRequisition = 0;


                    foreach (DataRow ext in ds.Tables[11].Rows)
                    {
                        TotSaleExtent += Convert.ToDecimal(ext["Non_Agri_Total"].ToString());

                    }
                    Label lblnonagritotal = repappendix1nonagri.Controls[repappendix1nonagri.Controls.Count - 1].Controls[0].FindControl("lblnonagritotal") as Label;
                    lblnonagritotal.Text = TotSaleExtent.ToString();
                }
                else
                {
                    pnlappendix1nonagri.Visible = false;
                }


                //List<DataTable> lstagri = SplitDataTableTomultipleAgri(ds.Tables[7], 25);
                //List<DataTable> lstNonagri = SplitDataTableTomultipleAgri(ds.Tables[8], 25);
                //GridView gv = new GridView();
                //Label lblPIDAG1 = new Label();
                //Label lblPNameAG1 = new Label();
                //Label lblPIDNonAG1 = new Label();
                //Label lblPNameNonAG1 = new Label();

                if (ds.Tables[7].Rows.Count > 0)
                {

                    //lblProjectIDAG1.Text= ds.Tables[0].Rows[0]["Project_Name"].ToString();

                    //lblProjecNameAG1.Text = ProjectId;
                    lblProjectIDAG1.Text= ProjectId;

                    lblProjecNameAG1.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    

                    gvAgri1.DataSource = ds.Tables[7];
                    gvAgri1.DataBind();
                }

                divnonagri.Visible = false;

                if (ds.Tables[8].Rows.Count > 0)
                {
                    //lblProjectIDNAG1.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();

                    //lblProjecNameNAG1.Text = ProjectId;
                    lblProjectIDNAG1.Text = ProjectId;

                    lblProjecNameNAG1.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();

                    gvNonAgri1.DataSource = ds.Tables[8];
                    gvNonAgri1.DataBind();

                    divnonagri.Visible = true;
                }


                //if (lstagri.Count > 0)
                //{
                //    lstargri.DataSource = lstagri;
                //    lstargri.DataBind();
                //    for (int i = 0; i < lstargri.Items.Count; i++)
                //    {
                //        if (lstagri[i].Rows.Count > 0)
                //        {
                //            gv = (GridView)(lstargri.Items[i].FindControl("gvAgri1"));
                //            lblPIDAG1 = (Label)(lstargri.Items[i].FindControl("lblProjectIDAG1"));
                //            lblPIDAG1.Text = ProjectId;
                //            lblPNameAG1 = (Label)(lstargri.Items[i].FindControl("lblProjecNameAG1"));
                //            lblPNameAG1.Text = ds.Tables[5].Rows[0]["NameOfProject"].ToString();
                //            gv.DataSource = lstagri[i];
                //            gv.DataBind();
                //        }

                //    }
                //}
                //if (lstNonagri.Count > 0)
                //{
                //    if (lstNonagri[0].Rows.Count > 0)
                //    {
                //        lstnonagri.DataSource = lstNonagri;
                //        lstnonagri.DataBind();
                //        for (int i = 0; i < lstnonagri.Items.Count; i++)
                //        {
                //            if (lstNonagri[i].Rows.Count > 0)
                //            {
                //                gv = (GridView)(lstnonagri.Items[i].FindControl("gvNonAgri1"));
                //                lblPIDAG1 = (Label)(lstnonagri.Items[i].FindControl("lblProjectIDNAG1"));
                //                lblPIDAG1.Text = ProjectId;
                //                lblPNameAG1 = (Label)(lstnonagri.Items[i].FindControl("lblProjecNameNAG1"));
                //                lblPNameAG1.Text = ds.Tables[5].Rows[0]["NameOfProject"].ToString();
                //                gv.DataSource = lstNonagri[i];
                //                gv.DataBind();
                //            }

                //        }
                //    }
                //    else
                //    {
                //        divnonagri.Visible = false;
                //    }

                //}

            }
            catch (Exception)
            {

                throw;
            }

        }

        public List<DataTable> SplitDataTableTomultipleAgri(DataTable originalTable, int batchSize)
        {
            List<DataTable> dts = new List<DataTable>();
            DataTable dt = new DataTable();
            dt = originalTable.Clone();
            int j = 0;
            int k = 1;
            if (originalTable.Rows.Count <= batchSize)
            {
                dt.TableName = "Table_" + k;
                dt = originalTable.Copy();
                dts.Add(dt.Copy());
            }
            else
            {
                for (int i = 0; i < originalTable.Rows.Count; i++)
                {
                    dt.NewRow();
                    dt.ImportRow(originalTable.Rows[i]);
                    if ((i + 1) == originalTable.Rows.Count)
                    {
                        dt.TableName = "Table_" + k;
                        dts.Add(dt.Copy());
                        dt.Rows.Clear();
                        k++;
                    }
                    else if (++j == batchSize)
                    {
                        dt.TableName = "Table_" + k;
                        dts.Add(dt.Copy());
                        dt.Rows.Clear();
                        k++;
                        j = 0;
                    }
                }
            }

            return dts;
        }

        public List<DataTable> SplitDataTableTomultipleNonAgri(DataTable originalTable, int batchSize)
        {
            List<DataTable> dts = new List<DataTable>();
            DataTable dt = new DataTable();
            dt = originalTable.Clone();
            int j = 0;
            int k = 1;
            if (originalTable.Rows.Count <= batchSize)
            {
                dt.TableName = "Table_" + k;
                dt = originalTable.Copy();
                dts.Add(dt.Copy());
            }
            else
            {
                for (int i = 0; i < originalTable.Rows.Count; i++)
                {
                    dt.NewRow();
                    dt.ImportRow(originalTable.Rows[i]);
                    if ((i + 1) == originalTable.Rows.Count)
                    {
                        dt.TableName = "Table_" + k;
                        dts.Add(dt.Copy());
                        dt.Rows.Clear();
                        k++;
                    }
                    else if (++j == batchSize)
                    {
                        dt.TableName = "Table_" + k;
                        dts.Add(dt.Copy());
                        dt.Rows.Clear();
                        k++;
                        j = 0;
                    }
                }
            }

            return dts;
        }


        protected void btnPreview_Click(object sender, EventArgs e)
        {
            try
            {
                //CheckSubmission(hfappno.Value);
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Hi','success');", true);
                //divPopup.Visible = true;
                //BindReports(hfappno.Value.Trim());
            }
            catch (Exception)
            {

                throw;
            }
        }

        decimal TotAGAreaUnderRequisition = 0, TotAGSubDivisionExtent=0;
        protected void gvAgri1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    
                    TotAGSubDivisionExtent += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "RSR_SubDivisionExtent"));
                    TotAGAreaUnderRequisition += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "AreaUnderRequisition"));

                }
                if (e.Row.RowType == DataControlRowType.Footer)
                {
                    Label lblTotalRSR_SubDivisionExtent = e.Row.FindControl("lblTotalRSR_SubDivisionExtent") as Label;
                    Label lblTotalAreaUnderRequisition = e.Row.FindControl("lblTotalAreaUnderRequisition") as Label;

                    lblTotalRSR_SubDivisionExtent.Text = TotAGSubDivisionExtent.ToString();

                    lblTotalAreaUnderRequisition.Text = TotAGAreaUnderRequisition.ToString();

                }

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }


        decimal TotNonAGAreaUnderRequisition = 0, TotNonAGSubDivisionExtent = 0;
        protected void gvNonAgri1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {

                    TotNonAGAreaUnderRequisition += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "RSR_SubDivisionExtent"));
                    TotNonAGSubDivisionExtent += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "AreaUnderRequisition"));

                }
                if (e.Row.RowType == DataControlRowType.Footer)
                {
                    Label lblTotalRSR_SubDivisionExtent = e.Row.FindControl("lblTotalRSR_SubDivisionExtent") as Label;
                    Label lblTotalAreaUnderRequisition = e.Row.FindControl("lblTotalAreaUnderRequisition") as Label;

                    lblTotalRSR_SubDivisionExtent.Text = TotNonAGAreaUnderRequisition.ToString();

                    lblTotalAreaUnderRequisition.Text = TotNonAGSubDivisionExtent.ToString();

                }

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }


        #endregion


    }
}