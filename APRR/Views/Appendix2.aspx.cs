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
    public partial class Appendix2 : System.Web.UI.Page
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
                        //ProjectID = portalUser.UserID.ToString();
                    }

                    if (Session["Apptype"] != null && Session["AppNo"] != null)
                    {

                        if (Session["AppNo"].ToString() != "")
                        {
                            ProjectID = Session["AppNo"].ToString().Trim();
                            hfappno.Value = ProjectID;
                            lblAppNo.Text = ProjectID;
                            //BindSavedDetailsNonAG(ProjectID);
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


                    Appendix1Bal objbal = new Appendix1Bal();
                    DataTable dtDetails = new DataTable();
                    dtDetails = objbal.GetAppendixDetailsSubmissionFlag(ProjectID);
                    string SubmissionFlag = "";
                    btnSave.Enabled = true;
                    if (dtDetails.Rows.Count > 0)
                    {
                        SubmissionFlag = dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                        if (SubmissionFlag == "Y")
                        {
                            btnSave.Enabled = false;
                        }
                        else
                        {

                        }
                    }
                    Get_Appendix2_Details();
                    //Divradiorequisitionisfieldafter.Visible = false;
                    //divReason.Visible = false;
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
                    DataTable dt = abl.GetProjectNameAndDeptNameBAL(portalUser.UserID.ToString().Trim());
                    if (dt.Rows.Count > 0)
                    {
                        txtProjectName.Text = dt.Rows[0]["Project_Name"].ToString();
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
                if (hfappno.Value != "")
                {
                    AppendixBAL abl = new AppendixBAL();
                    btntxtNegotiationFilePath.Visible = false;
                    btnAdminFilePath.Visible = false;
                    HyperLinkSecFile.Visible = false;
                    //divFilenegotiation.Visible = false;
                    //divFileAdminApprove.Visible = false;
                    DataTable dt = abl.Get_Appendix2_Details_BAL(hfappno.Value.Trim());
                    if (dt.Rows.Count > 0)
                    {
                        //divFilenegotiation.Visible = true;
                        //divFileAdminApprove.Visible = true;
                        txtProjectName.Text = dt.Rows[0]["NameOfProject"].ToString();
                        txtDeptName.Text = dt.Rows[0]["NameOfDept"].ToString();
                        //  txtPurposeofAcquisition.Text = dt.Rows[0]["PurposeOfAcquisition"].ToString();
                        if (ddlPurposeofAcquisition.Items.FindByValue(dt.Rows[0]["PurposeOfAcquisition"].ToString()) != null)
                        {
                            ddlPurposeofAcquisition.SelectedValue = dt.Rows[0]["PurposeOfAcquisition"].ToString();
                        }
                        txtRequisitionSign.Text = dt.Rows[0]["Requisition_Sign"].ToString();
                        radionrequisition21.SelectedValue = dt.Rows[0]["RequisitionOfActByGov 2-1"].ToString();
                        radionrequisition21a.SelectedValue = dt.Rows[0]["RequistionOfAct 2-1-A To 2-F"].ToString();
                        radionrequisition22ab.SelectedValue = dt.Rows[0]["RequistionOfAct 2-2-A Or B"].ToString();
                        txtManyFamiliesareaffected.Text = dt.Rows[0]["FamiliesAffectedOfAct 3-C-I To VI"].ToString();
                        radionrequisitionAct40.SelectedValue = dt.Rows[0]["RequistionOfAct 40"].ToString();
                        txtWhatground.Text = dt.Rows[0]["RequistionOfAct 40-OnGround"].ToString();
                        radiolandtobeacquiredalready.SelectedValue = dt.Rows[0]["LandToBeAcquired"].ToString();
                        if (dt.Rows[0]["LandToBeAcquired"].ToString() == "Y")
                        {
                            DivRadiolandtobeacquiredalready.Attributes.Add("style", "display:block");
                            DivRemarksRadiolandtobeacquiredalready.Attributes.Add("style", "display:none");
                            if (!string.IsNullOrEmpty(dt.Rows[0]["LandToBeAcquired-OnDate"].ToString()))
                            {
                                //txtWhatDate.Text = Convert.ToDateTime(dt.Rows[0]["LandToBeAcquired-OnDate"]).ToString("dd/MM/yyyy");
                                txtWhatDate.Text = dt.Rows[0]["LandToBeAcquired-OnDate"].ToString();
                            }
                            txtWhatterms.Text = dt.Rows[0]["Terms-Negotiation"].ToString();
                            if (!string.IsNullOrEmpty(dt.Rows[0]["Negotiation-FilePath"].ToString()))
                            {
                                btntxtNegotiationFilePath.Visible = true;
                                hiddenNegotiationFilePath.Value = dt.Rows[0]["Negotiation-FilePath"].ToString();
                                string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Negotiation-FilePath"].ToString().Trim());
                                btntxtNegotiationFilePath.NavigateUrl = url;
                            }
                        }
                        else if (dt.Rows[0]["LandToBeAcquired"].ToString() == "N")
                        {
                            DivRadiolandtobeacquiredalready.Attributes.Add("style", "display:none");
                            DivRemarksRadiolandtobeacquiredalready.Attributes.Add("style", "display:block");
                            txtRemarksLandtobeacquiredalready.Text = dt.Rows[0]["LandToBeAcquired Remarks"].ToString();
                        }



                        if (!string.IsNullOrEmpty(dt.Rows[0]["DateOfIssue-ForProject"].ToString()))
                        {
                            //txtDateofadministrativeapproval.Text = Convert.ToDateTime(dt.Rows[0]["DateOfIssue-ForProject"]).ToString("dd/MM/yyyy");
                            txtDateofadministrativeapproval.Text = dt.Rows[0]["DateOfIssue-ForProject"].ToString();
                        }

                        radiorequisitionisfieldafter.SelectedValue = dt.Rows[0]["RequisitionOfField-After-6WeeksFromTheDateOfProject"].ToString();
                        if (dt.Rows[0]["RequisitionOfField-After-6WeeksFromTheDateOfProject"].ToString() == "N")
                        {
                            txtResonsfordelayinfilingrequisition.Text = dt.Rows[0]["ReasonsForDelay"].ToString();
                            //Divradiorequisitionisfieldafter.Visible = true;
                            //divReason.Visible = false;
                        }
                        else
                        {
                            txtResonsfordelayinfilingrequisition.Text = dt.Rows[0]["ReasonsForDelay"].ToString();
                            //Divradiorequisitionisfieldafter.Visible = true;

                        }
                        if (!string.IsNullOrEmpty(dt.Rows[0]["RequiredLandTime"].ToString()))
                        {
                            //txtpossessionofthelandisrequried.Text = Convert.ToDateTime(dt.Rows[0]["RequiredLandTime"]).ToString("dd/MM/yyyy");
                            txtpossessionofthelandisrequried.Text = dt.Rows[0]["RequiredLandTime"].ToString();
                        }

                        txtRemarksofReqisition21.Text = dt.Rows[0]["RequisitionOfActByGov 2-1 Remarks"].ToString();
                        txtRemarksRequisition21a.Text = dt.Rows[0]["RequistionOfAct 2-1-A To 2-F Remarks"].ToString();
                        txtRemarksRequisition22ab.Text = dt.Rows[0]["RequistionOfAct 2-2-A Or B Remarks"].ToString();
                        txtWhatground.Text = dt.Rows[0]["RequistionOfAct 40 Remarks"].ToString();

                        txtRemarksrequisitionisfieldafter.Text = dt.Rows[0]["RequisitionOfField-After-6WeeksFromTheDateOfProject Remarks"].ToString();
                        //lblFilenegotiation.Text = Path.GetFileName(dt.Rows[0]["Negotiation-FilePath"].ToString());
                        //lblFileAdminApprove.Text = Path.GetFileName(dt.Rows[0]["Project-FilePath"].ToString());
                        //hiddenFilenegotiation.Value = dt.Rows[0]["Negotiation-FilePath"].ToString();
                        //hiddenFileAdminApprove.Value = dt.Rows[0]["Project-FilePath"].ToString();

                        if (!string.IsNullOrEmpty(dt.Rows[0]["Project-FilePath"].ToString()))
                        {
                            btnAdminFilePath.Visible = true;

                            hiddenAdminprojectFilePath.Value = dt.Rows[0]["Project-FilePath"].ToString();
                            string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Project-FilePath"].ToString().Trim());
                            btnAdminFilePath.NavigateUrl = url1;
                        }

                        string SecFlag = dt.Rows[0]["Sec_Flag"].ToString();
                        if (!string.IsNullOrEmpty(dt.Rows[0]["Sec_Flag"].ToString()) && dt.Rows[0]["Sec_Flag"].ToString().Trim() == "F")
                        {
                            SecFlag = "N";
                        }

                        RadioButtonListSecFlag.SelectedValue = SecFlag;// dt.Rows[0]["Sec_Flag"].ToString();
                        if (dt.Rows[0]["Sec_Flag"].ToString() == "Y")
                        {
                            divSecfileUpload.Attributes.Add("style", "display:block");
                            if (!string.IsNullOrEmpty(dt.Rows[0]["Sec_Documnet"].ToString()))
                            {
                                HyperLinkSecFile.Visible = true;
                                HiddenSecFile.Value = dt.Rows[0]["Sec_Documnet"].ToString();
                                string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Sec_Documnet"].ToString().Trim());
                                HyperLinkSecFile.NavigateUrl = url;
                            }
                        }
                        else if (dt.Rows[0]["LandToBeAcquired"].ToString() == "N")
                        {
                            divSecfileUpload.Attributes.Add("style", "display:none");
                            HyperLinkSecFile.Visible = false;
                        }


                        // txtPurposeofAcquisition.ReadOnly = true;
                        ddlPurposeofAcquisition.Enabled = true; //edited on 26/06/2024  previous value - false
                        txtRequisitionSign.ReadOnly = true;
                        radionrequisition21.Enabled = false;
                        radionrequisition21a.Enabled = false;
                        radionrequisition22ab.Enabled = false;
                        txtManyFamiliesareaffected.ReadOnly = true;
                        radionrequisitionAct40.Enabled = false;
                        txtWhatground.ReadOnly = true;
                        radiolandtobeacquiredalready.Enabled = false;
                        txtWhatDate.Enabled = false;
                        txtWhatterms.ReadOnly = true;
                        txtRemarksLandtobeacquiredalready.ReadOnly = false;
                        txtDateofadministrativeapproval.Enabled = false;
                        txtResonsfordelayinfilingrequisition.ReadOnly = true;
                        txtpossessionofthelandisrequried.ReadOnly = true;
                        txtRemarksofReqisition21.ReadOnly = true;
                        txtRemarksRequisition21a.ReadOnly = true;
                        txtRemarksRequisition22ab.ReadOnly = true;
                        txtWhatground.ReadOnly = true;

                        txtRemarksrequisitionisfieldafter.ReadOnly = true;
                        RadioButtonListSecFlag.Enabled = false;
                        FileAttachofnegotiation.Enabled = false;
                        FileUploadadministrativeapproval.Enabled = false;
                        FileUploadSecFile.Enabled = false;

                    }
                    else
                    {
                        ddlPurposeofAcquisition.Enabled = true;
                        // txtPurposeofAcquisition.ReadOnly = false;
                        txtRequisitionSign.ReadOnly = false;
                        radionrequisition21.Enabled = true;
                        radionrequisition21a.Enabled = true;
                        radionrequisition22ab.Enabled = true;
                        txtManyFamiliesareaffected.ReadOnly = false;
                        radionrequisitionAct40.Enabled = true;
                        txtWhatground.ReadOnly = false;
                        radiolandtobeacquiredalready.Enabled = true;
                        txtWhatDate.Enabled = true;
                        txtWhatterms.ReadOnly = false;
                        txtRemarksLandtobeacquiredalready.ReadOnly = false;
                        txtDateofadministrativeapproval.Enabled = true;
                        txtResonsfordelayinfilingrequisition.ReadOnly = false;
                        txtpossessionofthelandisrequried.ReadOnly = false;
                        txtRemarksofReqisition21.ReadOnly = false;
                        txtRemarksRequisition21a.ReadOnly = false;
                        txtRemarksRequisition22ab.ReadOnly = false;
                        txtWhatground.ReadOnly = false;

                        txtRemarksrequisitionisfieldafter.ReadOnly = false;
                        RadioButtonListSecFlag.Enabled = true;
                        FileAttachofnegotiation.Enabled = true;
                        FileUploadadministrativeapproval.Enabled = true;
                        FileUploadSecFile.Enabled = true;

                        BindProjectNameAndDepartment();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            System.Threading.Thread.Sleep(5000);
            Appendix2VM api2vm = new Appendix2VM();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            try
            {
                api2vm.NameOfProject = txtProjectName.Text;
                api2vm.NameOfDept = txtDeptName.Text;
                api2vm.PurposeOfAcquisition = ddlPurposeofAcquisition.SelectedValue.ToString();
                api2vm.RequisitionSign = txtRequisitionSign.Text;
                api2vm.RequisitionOfActByGov2_1 = radionrequisition21.SelectedValue.ToString();
                api2vm.RequistionOfAct2_1_ATo2_F = radionrequisition21a.SelectedValue.ToString();
                api2vm.RequistionOfAct2_2_AOrB = radionrequisition22ab.SelectedValue.ToString();
                api2vm.FamiliesAffectedOfAct3_C_IToVI = txtManyFamiliesareaffected.Text;
                api2vm.RequistionOfAct40 = radionrequisitionAct40.SelectedValue.ToString();
                api2vm.RequistionOfAct40_OnGround = txtWhatground.Text;
                api2vm.LandToBeAcquired = radiolandtobeacquiredalready.SelectedValue.ToString();
                if (api2vm.LandToBeAcquired == "Y")
                {
                    string[] wary = txtWhatDate.Text.Split('/');
                    string WhatDate = "";
                    if (wary != null && wary.Length > 0)
                    {
                        WhatDate = wary[2] + "-" + wary[1] + "-" + wary[0];
                    }

                    api2vm.LandToBeAcquired_OnDate = WhatDate;
                }
                else
                {
                    api2vm.LandToBeAcquired_OnDate = "";

                }
                api2vm.Terms_Negotiation = txtWhatterms.Text;
                string[] dary = txtDateofadministrativeapproval.Text.Split('/');
                string Dateofadministrative = "";
                if (dary != null && dary.Length > 0)
                {
                    Dateofadministrative = dary[2] + "-" + dary[1] + "-" + dary[0];
                }

                api2vm.DateOfIssue_ForProject = Dateofadministrative;
                api2vm.RequisitionOfField_After_6WeeksFromTheDateOfProject = radiorequisitionisfieldafter.SelectedValue;
                api2vm.ReasonsForDelay = txtResonsfordelayinfilingrequisition.Text;
                //string[] pary = txtpossessionofthelandisrequried.Text.Split('/');
                //string possessiondate = "";
                //if (pary != null && pary.Length > 0)
                //{
                //    possessiondate = pary[2] + "-" + pary[1] + "-" + pary[0];
                //}
                api2vm.RequiredLandTim = txtpossessionofthelandisrequried.Text;
                string filepathofAdministrion = string.Empty;
                string filepathnnegotiation = string.Empty;
                if (FileUploadadministrativeapproval.HasFile)
                {
                    api2vm.Project_FilePath = SaveFile(FileUploadadministrativeapproval, portalUser.UserID);
                }
                else if (!string.IsNullOrEmpty(hiddenAdminprojectFilePath.Value.ToString()))
                {
                    api2vm.Project_FilePath = hiddenAdminprojectFilePath.Value.ToString();
                }
                if (FileAttachofnegotiation.HasFile)
                {
                    api2vm.Negotiation_FilePath = SaveFile(FileAttachofnegotiation, portalUser.UserID);
                }
                else if (!string.IsNullOrEmpty(hiddenNegotiationFilePath.Value.ToString()))
                {
                    api2vm.Negotiation_FilePath = hiddenNegotiationFilePath.Value.ToString();
                }
                if (radiolandtobeacquiredalready.SelectedValue.ToString() == "N")
                {
                    api2vm.Negotiation_FilePath = "";
                }
                api2vm.CreatedBy = hfappno.Value.Trim();
                api2vm.ProjectID = portalUser.UserID.ToString();
                api2vm.CreatedDate = System.DateTime.Now;
                IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
                api2vm.SystemIP = ip.AddressList[0].ToString();
                api2vm.RequisitionOfActByGov2_1Remarks = txtRemarksofReqisition21.Text;
                api2vm.RequistionOfAct2_1_ATo2_FRemarks = txtRemarksRequisition21a.Text;
                api2vm.RequistionOfAct2_2_AOrBRemarks = txtRemarksRequisition22ab.Text;
                api2vm.RequistionOfAct40Remarks = txtWhatground.Text;
                api2vm.LandToBeAcquiredRemarks = txtRemarksLandtobeacquiredalready.Text;
                api2vm.RequisitionOfField_After_6WeeksRemarks = txtRemarksrequisitionisfieldafter.Text;
                api2vm.SecFlagForGo = RadioButtonListSecFlag.SelectedValue;
                if (RadioButtonListSecFlag.SelectedValue.Trim() == "Y" && FileUploadSecFile.HasFile)
                {
                    api2vm.SecFileUploadPath = SaveFile(FileUploadSecFile, portalUser.UserID);
                }
                else if (RadioButtonListSecFlag.SelectedValue.Trim() == "Y" && !string.IsNullOrEmpty(HiddenSecFile.Value.ToString()))
                {
                    api2vm.SecFileUploadPath = HiddenSecFile.Value.ToString();
                }
                if (RadioButtonListSecFlag.SelectedValue.ToString() == "N")
                {
                    api2vm.SecFileUploadPath = "";
                }
                AppendixBAL abl = new AppendixBAL();
                bool res = abl.InsertAppendixTwoBAL(api2vm);
                if (res)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Saved Successfully','success');", true);
                    clearControlls();
                    Response.Redirect("/APRR/Views/Appendix3.aspx");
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
            // txtPurposeofAcquisition.Text = "";
            ddlPurposeofAcquisition.ClearSelection();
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
            txtRemarksRequisition21a.Text = "";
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
            Response.Redirect("/APRR/Views/Appendix1NonAgriculture.aspx");
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/Appendix3.aspx");
        }

        //protected void radiorequisitionisfieldafter_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    if (radiorequisitionisfieldafter.SelectedValue == "Y")
        //    {
        //       // Divradiorequisitionisfieldafter.Visible = true;
        //        divReason.Visible = true;
        //    }
        //    else
        //    {
        //       // Divradiorequisitionisfieldafter.Visible = true;
        //        divReason.Visible = false;
        //    }
        //}



        //protected void btnFilenegotiation_Click(object sender, EventArgs e)
        //{
        //    .ViewIframeFile(hiddenFilenegotiation.Value.ToString());
        //}

        //protected void btnFileAdminApprove_Click(object sender, EventArgs e)
        //{
        //    ViewIframeFile(hiddenFileAdminApprove.Value.ToString());
        //}
    }
}