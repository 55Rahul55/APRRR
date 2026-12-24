using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;
using DAL.VModels;
using System.Net;
using APRR.Utillities;
using System.Configuration;

namespace APRR.Views
{
    public partial class Appendix2_Tah : System.Web.UI.Page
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

                    //string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                    //string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                    //string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                    //if (QueryStringparameters != null)
                    //{
                    //    ProjectID = QueryStringparameters[0];
                    //    ddlProjectName.ClearSelection();
                    //    ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                    //    ddlProjectName.Enabled = false;

                    //}
                    string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                    string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                    string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                    if (QueryStringparameters != null)
                    {
                        string[] ary = QueryStringparameters[0].Split('|');
                        txtProjId.Text = ary[0];
                        txtProjectName.Text = ary[1];
                    }
                   
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    //string ProjectID = "";
                    //if (portalUser != null)
                    //{
                    //    ProjectID = portalUser.UserID.ToString();
                    //}
                    Get_Appendix2_Details();
                    #region " Check Submission Flag "
                    Appendix1Bal objbal = new Appendix1Bal();
                    DataTable dtDetails = new DataTable();
                    dtDetails = objbal.GetAppendixDetailsSubmissionFlag(txtProjId.Text);
                    string SubmissionFlag = "";
                    //btnSave.Enabled = true;
                    if (dtDetails.Rows.Count > 0)
                    {
                        SubmissionFlag = dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                        if (SubmissionFlag == "Y")
                        {
                            //btnSave.Enabled = false;
                        }
                    }
                    #endregion
                }
            }

        }
        public void BindProjectNameAndDepartment()
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    AppendixBAL abl = new AppendixBAL();
                    DataTable dt = abl.GetProjectNameAndDeptNameBAL(txtProjId.Text);
                    if (dt.Rows.Count > 0)
                    {
                        //txtProjectName.Text = dt.Rows[0]["Project_Name"].ToString();
                        txtDeptName.Text = dt.Rows[0]["Agent_Dept_Name"].ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public void Get_Appendix2_Details()
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    AppendixBAL abl = new AppendixBAL();
                    btntxtNegotiationFilePath.Visible = false;
                    btnAdminFilePath.Visible = false;
                    //divFilenegotiation.Visible = false;
                    //divFileAdminApprove.Visible = false;
                    DataTable dt = abl.Get_Appendix2_Details_BAL(txtProjId.Text);
                    if (dt.Rows.Count > 0)
                    {
                        //divFilenegotiation.Visible = true;
                        //divFileAdminApprove.Visible = true;
                        txtProjectName.Text = dt.Rows[0]["NameOfProject"].ToString();
                        txtDeptName.Text = dt.Rows[0]["NameOfDept"].ToString();
                        txtPurposeofAcquisition.Text = dt.Rows[0]["PurposeOfAcquisition"].ToString();
                        radionrequisition21.SelectedValue = dt.Rows[0]["RequisitionOfActByGov 2-1"].ToString();
                        radionrequisition21a.SelectedValue = dt.Rows[0]["RequistionOfAct 2-1-A To 2-F"].ToString();
                        radionrequisition22ab.SelectedValue = dt.Rows[0]["RequistionOfAct 2-2-A Or B"].ToString();
                        txtManyFamiliesareaffected.Text = dt.Rows[0]["FamiliesAffectedOfAct 3-C-I To VI"].ToString();
                        radionrequisitionAct40.SelectedValue = dt.Rows[0]["RequistionOfAct 40"].ToString();
                        txtWhatground.Text = dt.Rows[0]["RequistionOfAct 40-OnGround"].ToString();
                        radiolandtobeacquiredalready.SelectedValue = dt.Rows[0]["LandToBeAcquired"].ToString();
                        txtWhatDate.Text = Convert.ToDateTime(dt.Rows[0]["LandToBeAcquired-OnDate"]).ToString("dd/MM/yyyy");
                        txtWhatterms.Text = dt.Rows[0]["Terms-Negotiation"].ToString();
                        txtDateofadministrativeapproval.Text = Convert.ToDateTime(dt.Rows[0]["DateOfIssue-ForProject"]).ToString("dd/MM/yyyy");
                        radiorequisitionisfieldafter.SelectedValue = dt.Rows[0]["RequisitionOfField-After-6WeeksFromTheDateOfProject"].ToString();
                        txtResonsfordelayinfilingrequisition.Text = dt.Rows[0]["ReasonsForDelay"].ToString();
                        txtpossessionofthelandisrequried.Text = Convert.ToDateTime(dt.Rows[0]["RequiredLandTime"]).ToString("dd/MM/yyyy");
                        txtRemarksofReqisition21.Text = dt.Rows[0]["RequisitionOfActByGov 2-1 Remarks"].ToString();
                        txtRemarksRequisition21a.Text = dt.Rows[0]["RequistionOfAct 2-1-A To 2-F Remarks"].ToString();
                        txtRemarksRequisition22ab.Text = dt.Rows[0]["RequistionOfAct 2-2-A Or B Remarks"].ToString();
                        txtWhatground.Text = dt.Rows[0]["RequistionOfAct 40 Remarks"].ToString();
                        txtRemarksLandtobeacquiredalready.Text = dt.Rows[0]["LandToBeAcquired Remarks"].ToString();
                        txtRemarksrequisitionisfieldafter.Text = dt.Rows[0]["RequisitionOfField-After-6WeeksFromTheDateOfProject Remarks"].ToString();
                        //lblFilenegotiation.Text = Path.GetFileName(dt.Rows[0]["Negotiation-FilePath"].ToString());
                        //lblFileAdminApprove.Text = Path.GetFileName(dt.Rows[0]["Project-FilePath"].ToString());
                        //hiddenFilenegotiation.Value = dt.Rows[0]["Negotiation-FilePath"].ToString();
                        //hiddenFileAdminApprove.Value = dt.Rows[0]["Project-FilePath"].ToString();
                        if (!string.IsNullOrEmpty(dt.Rows[0]["Negotiation-FilePath"].ToString()))
                        {
                            btntxtNegotiationFilePath.Visible = true;
                            txtNegotiationFilePath.Text = dt.Rows[0]["Negotiation-FilePath"].ToString();
                            string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Negotiation-FilePath"].ToString().Trim());
                            btntxtNegotiationFilePath.NavigateUrl = url;
                        }
                        if (!string.IsNullOrEmpty(dt.Rows[0]["Project-FilePath"].ToString()))
                        {
                            btnAdminFilePath.Visible = true;
                            txtAdminprojectFilePath.Text = dt.Rows[0]["Project-FilePath"].ToString();
                            string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Project-FilePath"].ToString().Trim());
                            btnAdminFilePath.NavigateUrl = url1;
                        }

                    }
                    else
                    {
                        BindProjectNameAndDepartment();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        //protected void btnSave_Click(object sender, EventArgs e)
        //{
        //    Appendix2VM api2vm = new Appendix2VM();
        //    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //    try
        //    {
        //        api2vm.NameOfProject = txtProjectName.Text;
        //        api2vm.NameOfDept = txtDeptName.Text;
        //        api2vm.PurposeOfAcquisition = txtPurposeofAcquisition.Text;
        //        api2vm.RequisitionOfActByGov2_1 = radionrequisition21.SelectedValue.ToString();
        //        api2vm.RequistionOfAct2_1_ATo2_F = radionrequisition21a.SelectedValue.ToString();
        //        api2vm.RequistionOfAct2_2_AOrB = radionrequisition22ab.SelectedValue.ToString();
        //        api2vm.FamiliesAffectedOfAct3_C_IToVI = txtManyFamiliesareaffected.Text;
        //        api2vm.RequistionOfAct40 = radionrequisitionAct40.SelectedValue.ToString();
        //        api2vm.RequistionOfAct40_OnGround = txtWhatground.Text;
        //        api2vm.LandToBeAcquired = radiolandtobeacquiredalready.SelectedValue.ToString();
        //        api2vm.LandToBeAcquired_OnDate = DateTime.ParseExact(txtWhatDate.Text, "yyyy-MM-dd", null);
        //        api2vm.Terms_Negotiation = txtWhatterms.Text;
        //        api2vm.DateOfIssue_ForProject = DateTime.ParseExact(txtDateofadministrativeapproval.Text, "yyyy-MM-dd", null);
        //        api2vm.RequisitionOfField_After_6WeeksFromTheDateOfProject = radiorequisitionisfieldafter.SelectedValue;
        //        api2vm.ReasonsForDelay = txtResonsfordelayinfilingrequisition.Text;
        //        api2vm.RequiredLandTim = DateTime.ParseExact(txtpossessionofthelandisrequried.Text, "yyyy-MM-dd", null);
        //        string filepathofAdministrion = string.Empty;
        //        string filepathnnegotiation = string.Empty;
        //        if (FileUploadadministrativeapproval.HasFile && string.IsNullOrEmpty(txtAdminprojectFilePath.Text))
        //        {
        //            api2vm.Project_FilePath = SaveFile(FileUploadadministrativeapproval, portalUser.UserID);
        //        }
        //        if (FileAttachofnegotiation.HasFile && string.IsNullOrEmpty(txtNegotiationFilePath.Text))
        //        {
        //            api2vm.Negotiation_FilePath = SaveFile(FileAttachofnegotiation, portalUser.UserID);
        //        }
        //        api2vm.CreatedBy = portalUser.UserID.ToString().Trim();
        //        api2vm.CreatedDate = System.DateTime.Now;
        //        IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
        //        api2vm.SystemIP = ip.AddressList[0].ToString();
        //        api2vm.RequisitionOfActByGov2_1Remarks = txtRemarksofReqisition21.Text;
        //        api2vm.RequistionOfAct2_1_ATo2_FRemarks = txtRemarksRequisition21a.Text;
        //        api2vm.RequistionOfAct2_2_AOrBRemarks = txtRemarksRequisition22ab.Text;
        //        api2vm.RequistionOfAct40Remarks = txtWhatground.Text;
        //        api2vm.LandToBeAcquiredRemarks = txtRemarksLandtobeacquiredalready.Text;
        //        api2vm.RequisitionOfField_After_6WeeksRemarks = txtRemarksrequisitionisfieldafter.Text;
        //        AppendixBAL abl = new AppendixBAL();
        //        int res = abl.InsertAppendixTwoBAL(api2vm);
        //        if (res == 1)
        //        {
        //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Saved Successfully','success');", true);
        //            //clearControlls();
        //            Response.Redirect("/APRR/Views/Appendix3.aspx");
        //        }
        //        else
        //        {
        //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Details Not Saved','error');", true);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        public string SaveFile(FileUpload filetobeUpload, string UserId)
        {
            string fileDbPath = string.Empty;

            HttpPostedFile _files1 = filetobeUpload.PostedFile;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixII"].ToString() + "\\" + UserId.Trim()))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixII"].ToString() + "\\" + UserId.Trim());
            }
            string serverpath = ConfigurationManager.AppSettings["APRRRBRAppendixII"].ToString() + "\\" + UserId.Trim();
            if (!Directory.Exists(serverpath))
            {
                Directory.CreateDirectory(serverpath);
                fileDbPath = serverpath + "/" + _files1.FileName.ToString();
                filetobeUpload.SaveAs(fileDbPath);
            }
            else
            {
                fileDbPath = serverpath + "/" + _files1.FileName.ToString();
                filetobeUpload.SaveAs(fileDbPath);
            }
            return fileDbPath;
        }
        public void clearControlls()
        {
            txtPurposeofAcquisition.Text = "";
            radionrequisition21.ClearSelection();
            radionrequisition21a.ClearSelection();
            radionrequisition22ab.ClearSelection();
            txtManyFamiliesareaffected.Text = "";
            radionrequisitionAct40.ClearSelection();
            txtWhatground.Text = "";
            radiolandtobeacquiredalready.ClearSelection();
            txtWhatDate.Text = "";
            txtWhatterms.Text = "";
            txtDateofadministrativeapproval.Text = "";
            radiorequisitionisfieldafter.ClearSelection();
            txtResonsfordelayinfilingrequisition.Text = "";
            txtpossessionofthelandisrequried.Text = "";
            FileUploadadministrativeapproval.Dispose();
            FileAttachofnegotiation.Dispose();
            txtRemarksofReqisition21.Text = "";
            ; txtRemarksRequisition21a.Text = "";
            txtRemarksRequisition22ab.Text = "";
            txtRemarksLandtobeacquiredalready.Text = "";
            txtRemarksrequisitionisfieldafter.Text = "";

        }
        public void ViewIframeFile(string filePathName)
        {
            WebClient user = new WebClient();
            Byte[] FileBuffer = user.DownloadData(filePathName);
            if (FileBuffer != null)
            {
                Response.ContentType = "application/pdf";
                Response.AddHeader("content-length", FileBuffer.Length.ToString());
                Response.BinaryWrite(FileBuffer);
                Response.Flush();
                Response.End();
            }
            //string embed = "<object data=\{0}\" type=\"application/pdf\" width=\"";

        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            //Response.Redirect("/APRR/Views/Appendix1BComp.aspx");
            string url = "/APRR/Views/Appendix1BTah.aspx?" + QStringEncDecrypt.Encrypt(
                txtProjId.Text.Trim());
            Response.Redirect(url, true);
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            //Response.Redirect("/APRR/Views/Appendix3_Tah.aspx");
            //string url = "/APRR/Views/Appendix3_Tah.aspx?" + QStringEncDecrypt.Encrypt(ProjID.Trim());
            //Response.Redirect(url, true);

            string url = "/APRR/Views/Appendix3_Tah.aspx?" + QStringEncDecrypt.Encrypt(
                txtProjId.Text + "|" + txtProjectName.Text);
            Response.Redirect(url, true);


        }
    }
}