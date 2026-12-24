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
using System.Text.RegularExpressions;

namespace APRR.Views
{
    public partial class Appendix218ACT : System.Web.UI.Page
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
                        hfuserid.Value = portalUser.UserID.ToString();
                    }

                    if (Session["Apptype"] != null && Session["AppNo"] != null)
                    {

                        if (Session["AppNo"].ToString() != "")
                        {
                            ProjectID = Session["AppNo"].ToString().Trim();
                            hfappno.Value = ProjectID;
                            //BindSavedDetailsNonAG(ProjectID);
                        }
                        else
                        {
                            hfappno.Value = "";
                            Response.Redirect("/APRR/Views/Appendix118ACT.aspx");
                        }

                    }
                    else
                    {
                        Response.Redirect("/APRR/Views/Appendix118ACT.aspx");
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
                        //txtDeptName.Text = dt.Rows[0]["Agent_Dept_Name"].ToString();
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
                    Appendix1Bal objbal = new Appendix1Bal();
                    AppendixBAL abl = new AppendixBAL();
                    HyperLinkSecFile.Visible = false;
                    HyperLinkA1.Visible = false;
                    HyperLinkA2.Visible = false;
                    DataTable dt = abl.Get_Appendix2_Details_BAL18ACT(hfappno.Value.Trim());
                    if (dt.Rows.Count > 0)
                    {
                        //ProjectID,NameOfProject,Total_Area,Religious_Structures,Reasons_for_Inclusion Form_A1,Form_A2
                        txtProjectName.Text = dt.Rows[0]["NameOfProject"].ToString();
                        txtTotalArea.Text = dt.Rows[0]["Total_Area"].ToString();
                        txtPurposeofAcquisition.Text = dt.Rows[0]["PurposeOfAcquisition"].ToString();
                        rbtnlstYesNo.ClearSelection();
                        if (dt.Rows[0]["Religious_Structures"].ToString()!="")
                        {
                            rbtnlstYesNo.Items.FindByValue(dt.Rows[0]["Religious_Structures"].ToString().Trim().ToUpper()).Selected = true;
                        }
                       
                        txtReasons.Text = dt.Rows[0]["Reasons_for_Inclusion"].ToString();
                        if (dt.Rows[0]["Sec_Flag"].ToString()!="")
                        {
                            RadioButtonListSecFlag.SelectedValue = dt.Rows[0]["Sec_Flag"].ToString();
                        }
                     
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
                        else //if (dt.Rows[0]["LandToBeAcquired"].ToString() == "N")
                        {
                            divSecfileUpload.Attributes.Add("style", "display:none");
                            HyperLinkSecFile.Visible = false;
                            ////New
                            //divA1.Attributes.Add("style", "display:none");
                            //HyperLinkA1.Visible = false;
                            //divA2.Attributes.Add("style", "display:none");
                            //HyperLinkA2.Visible = false;
                        }
                        //New Form A1
                        divA1.Attributes.Add("style", "display:block");
                        if (!string.IsNullOrEmpty(dt.Rows[0]["Form_A1"].ToString()))
                        {
                            HyperLinkA1.Visible = true;
                            HiddenA1.Value = dt.Rows[0]["Form_A1"].ToString();
                            string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Form_A1"].ToString().Trim());
                            HyperLinkA1.NavigateUrl = url;
                        }
                        //New Form A2
                        divA2.Attributes.Add("style", "display:block");
                        if (!string.IsNullOrEmpty(dt.Rows[0]["Form_A2"].ToString()))
                        {
                            HyperLinkA2.Visible = true;
                            HiddenA2.Value = dt.Rows[0]["Form_A2"].ToString();
                            string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Form_A2"].ToString().Trim());
                            HyperLinkA2.NavigateUrl = url;
                        }
                        DataTable dtDetails = new DataTable();
                        dtDetails = objbal.GetAppendixDetailsSubmissionFlag(hfappno.Value);
                        if (dtDetails.Rows.Count > 0)
                        {
                          string  SubmissionFlag = dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                            if (SubmissionFlag == "Y")
                            {
                                txtProjectName.ReadOnly = true;
                                txtTotalArea.ReadOnly = true;
                                rbtnlstYesNo.Enabled = false;
                                txtReasons.ReadOnly = true;
                                txtPurposeofAcquisition.ReadOnly = true;

                                RadioButtonListSecFlag.Enabled = false;
                                FileUploadSecFile.Visible = false;
                                //new
                                FileuploadA1.Visible = false;
                                FileuploadA2.Visible = false;
                            }
                            else
                            {
                                txtProjectName.ReadOnly = false;
                                txtTotalArea.ReadOnly = false;
                                rbtnlstYesNo.Enabled = true;
                                txtReasons.ReadOnly = false;
                                txtPurposeofAcquisition.ReadOnly = false;

                                RadioButtonListSecFlag.Enabled = true;
                                FileUploadSecFile.Visible = true;
                                //new
                                FileuploadA1.Visible = true;
                                FileuploadA2.Visible = true;

                                BindProjectNameAndDepartment();
                            }
                        }
                       
                    }
                    else
                    {
                        txtProjectName.ReadOnly = false;
                        txtTotalArea.ReadOnly = false;
                        rbtnlstYesNo.Enabled = true;
                        txtReasons.ReadOnly = false;
                        txtPurposeofAcquisition.ReadOnly = false;

                        RadioButtonListSecFlag.Enabled = true;
                        FileUploadSecFile.Visible = true;
                        //new
                        FileuploadA1.Visible = true;
                        FileuploadA2.Visible = true;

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
                api2vm.Total_Area = txtTotalArea.Text;
                api2vm.PurposeOfAcquisition = txtPurposeofAcquisition.Text;
                api2vm.Religious_Structures = rbtnlstYesNo.SelectedValue.Trim();
                api2vm.Reasons_for_Inclusion = txtReasons.Text;

                api2vm.SecFlagForGo = RadioButtonListSecFlag.SelectedValue;
                if (FileUploadSecFile.HasFile)
                {
                    api2vm.SecFileUploadPath = savefile("", FileUploadSecFile);
                }
                else if (!string.IsNullOrEmpty(HiddenSecFile.Value.ToString()))
                {
                    api2vm.SecFileUploadPath = HiddenSecFile.Value.ToString();
                }
                if (RadioButtonListSecFlag.SelectedValue.ToString() == "N")
                {
                    api2vm.SecFileUploadPath = "";
                }
                //New FormA1
                if (FileuploadA1.HasFile)
                {
                    api2vm.FormA1UploadPath = savefile("", FileuploadA1);
                }
                else if (!string.IsNullOrEmpty(HiddenA1.Value.ToString()))
                {
                    api2vm.FormA1UploadPath = HiddenA1.Value.ToString();
                }
                else
                {
                    api2vm.FormA1UploadPath = DBNull.Value.ToString();
                }
                //New FormA2
                if (FileuploadA2.HasFile)
                {
                    //api2vm.FormA2UploadPath = savefile(FileuploadA2, portalUser.UserID);
                    api2vm.FormA2UploadPath = savefile("", FileuploadA2);
                }
                else if (!string.IsNullOrEmpty(HiddenA2.Value.ToString()))
                {
                    api2vm.FormA2UploadPath = HiddenA2.Value.ToString();
                }
                else
                {
                    api2vm.FormA1UploadPath = DBNull.Value.ToString();
                }

                api2vm.CreatedBy = portalUser.UserID.ToString();
                api2vm.ProjectID = hfappno.Value.Trim();
                api2vm.CreatedDate = System.DateTime.Now;
                IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
                api2vm.SystemIP = ip.AddressList[0].ToString();

                AppendixBAL abl = new AppendixBAL();
                bool res = abl.InsertAppendixTwoBAL18ACT(api2vm);
                if (res)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Saved Successfully','success');", true);
                    //clearControlls();
                    Response.Redirect("/APRR/Views/Appendix318ACT.aspx");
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
        //public string SaveFile(FileUpload filetobeUpload, string UserId)
        //{
        //    string fileDbPath = string.Empty;
        //    string fileName = string.Empty;

        //    HttpPostedFile _files1 = filetobeUpload.PostedFile;
        //    if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixII18ACT"].ToString() + "\\" + UserId.Trim()))
        //    {
        //        Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixII18ACT"].ToString() + "\\" + UserId.Trim());
        //    }
        //    string serverpath = ConfigurationManager.AppSettings["APRRRBRAppendixII18ACT"].ToString() + "\\" + UserId.Trim();
        //    if (!Directory.Exists(serverpath))
        //    {
        //        Directory.CreateDirectory(serverpath);
        //        //fileDbPath = serverpath + "/" + _files1.FileName.ToString();
        //        fileName = Path.GetFileNameWithoutExtension(filetobeUpload.FileName);
        //        String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");
        //        fileDbPath = serverpath + "\\" + ret + Path.GetExtension(filetobeUpload.FileName);
        //        filetobeUpload.SaveAs(fileDbPath);
        //    }
        //    else
        //    {

        //        fileName = Path.GetFileNameWithoutExtension(filetobeUpload.FileName);
        //        String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");
        //        fileDbPath = serverpath + "\\" + ret + Path.GetExtension(filetobeUpload.FileName);
        //        //fileDbPath = serverpath + "/" + _files1.FileName.ToString();
        //        filetobeUpload.SaveAs(fileDbPath);
        //    }
        //    return fileDbPath;
        //}
        //public void clearControlls()
        //{
        //    txtPurposeofAcquisition.Text = "";
        //    radionrequisition21.ClearSelection();
        //    radionrequisition21a.ClearSelection();
        //    radionrequisition22ab.ClearSelection();
        //    txtManyFamiliesareaffected.Text = "";
        //    radionrequisitionAct40.ClearSelection();
        //    txtWhatground.Text = "";
        //    radiolandtobeacquiredalready.ClearSelection();
        //    txtWhatDate.Text = "";
        //    txtWhatterms.Text = "";
        //    txtDateofadministrativeapproval.Text = "";
        //    radiorequisitionisfieldafter.ClearSelection();
        //    txtResonsfordelayinfilingrequisition.Text = "";
        //    txtpossessionofthelandisrequried.Text = "";
        //    FileUploadadministrativeapproval.Dispose();
        //    FileAttachofnegotiation.Dispose();
        //    txtRemarksofReqisition21.Text = "";
        //    txtRemarksRequisition21a.Text = "";
        //    txtRemarksRequisition22ab.Text = "";
        //    txtRemarksLandtobeacquiredalready.Text = "";
        //    txtRemarksrequisitionisfieldafter.Text = "";

        //}

        public string savefile(string filetype, FileUpload file)
        {
            string fileDbPath = string.Empty;
            string serverpath = ConfigurationManager.AppSettings["APRRRBRAppendixII18ACT"].ToString() + "\\" + hfuserid.Value.Trim().Trim();
            if (!Directory.Exists(serverpath))
            {
                Directory.CreateDirectory(serverpath);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileNameWithoutExtension(file.FileName);
                String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");
                fileDbPath = serverpath + "\\" + ret + Path.GetExtension(file.FileName);
                file.SaveAs(fileDbPath);
            }
            return fileDbPath;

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
            Response.Redirect("/APRR/Views/Appendix1NonAgriculture18ACT.aspx");
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/Appendix318ACT.aspx");
        }


    }
}