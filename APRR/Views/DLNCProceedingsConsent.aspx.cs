using System;
using APRR.Utillities;
using BAL;
using DAL;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class DLNCProceedingsConsent : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                Page.MaintainScrollPositionOnPostBack = true;
                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        hfuserid.Value = portalUser.UserID.ToString();
                        if (portalUser != null)
                        {

                        }
                        BindProject();
                        BindTime();
                        divTable.Attributes.Add("style", "display:none");
                        h1fileDLNCAttendenceFile.Visible = false;
                        h1fileDLNCMinutesFile.Visible = false;
                        h1fileSupprtingDocFile.Visible = false;
                        h1fileFinalProceedings.Visible = false;
                        //divDLNCAttendence.Visible = false;
                        // divDLNCMinutesFile.Visible = false;
                        //divSupprtingDocFile.Visible = false;
                        //divDLNCAttendence divDLNCMinutesFile divDLNCMinutesFile
                    }
                }
            }
            catch (Exception)
            {

            }
        }

        public void BindProject()
        {
            try
            {
                DataTable dtProj = new DataTable();
                ddlProject.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    //  [Project_Name_Get_LAO_PN_FormD]   @did @UserID
                    //ProjectID	Project_Name   (@did @UserID
                    dtProj = objbal.Get_ProjectName_From_DConsent("", hfuserid.Value);
                    if (dtProj.Rows.Count > 0)
                    {
                        ddlProject.DataSource = dtProj;
                        ddlProject.DataTextField = "Project_Name"; // ProjectID	Project_Name 	Project_Name  ProjectID	Project_Name
                        ddlProject.DataValueField = "ProjectID";
                        ddlProject.DataBind();
                    }

                }
                ddlProject.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindReq()
        {
            try
            {
                DataTable dtReq = new DataTable();
                ddlRequisition.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_RegNo_FORME_Consent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), "");
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlRequisition.DataSource = dtReq;
                        ddlRequisition.DataTextField = "Requisition_Number"; // ProjectID	Project_Name
                        ddlRequisition.DataValueField = "Requisition_Number";
                        ddlRequisition.DataBind();
                    }
                }
                ddlRequisition.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }

        public void BindFormc()
        {
            try
            {
                DataTable dtReq = new DataTable();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_PN_FORME_DLNCConsent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString());
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlfromc.DataSource = dtReq;
                        ddlfromc.DataTextField = "Form_C_Number"; // ProjectID	Project_Name
                        ddlfromc.DataValueField = "Form_C_Number";
                        ddlfromc.DataBind();
                    }
                }
                ddlfromc.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }

        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00")
                {
                    BindReq();
                    ddlfromc.Items.Clear();

                }
            }
            catch (Exception)
            {


            }
        }

        protected void ddlRequisition_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00")
                {
                    ddlfromc.Items.Clear();
                    BindFormc();

                }
                else
                {

                }
                //  BindGrid();

            }
            catch (Exception ex)
            {


                throw;
            }
        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            //BindGrid();
            ddlRequisition.Items.Clear();
            ddlfromc.Items.Clear();
            //ddlProject.ClearSelection();
        }

        public void BindTime()
        {
            try
            {
                DataTable dtTimet = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtTimet = objbal.GetTimeType_DLNCConsent();
                    if (dtTimet.Rows.Count > 0)
                    {
                        ddlTime.DataSource = dtTimet;
                        ddlTime.DataTextField = "Time_Type";
                        ddlTime.DataValueField = "Time_Id";
                        ddlTime.DataBind();
                    }
                }
                ddlTime.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                UsersDAL obj = new UsersDAL();

                DLNCProceedingsParams_Consent paramss = new DLNCProceedingsParams_Consent();
                string DLNCAttendenceFilepath = string.Empty;
                string DLNCMinutesFilepath = string.Empty;
                string SupprtingDocFilepath = string.Empty;
                string FinalProceedingsFilepath = string.Empty;

                if (DLNCAttendenceFile.HasFile)
                {
                    string ext = Path.GetExtension(DLNCAttendenceFile.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)DLNCAttendenceFile.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "DLNCProceedings" + "\\" + "DLNCAttendenceFile";
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            DLNCAttendenceFilepath = Path.Combine(Filepath, DLNCAttendenceFile.FileName);
                            DLNCAttendenceFile.SaveAs(DLNCAttendenceFilepath);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Attendence of DLNC Meeting Document  Size Should be With in 1MB!');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Attendence of DLNC Meeting Document in PDF format only.');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Attendence of DLNC Meeting Document.');", true);
                    return;
                }


                if (DLNCMinutesFile.HasFile)
                {
                    string ext = Path.GetExtension(DLNCMinutesFile.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)DLNCMinutesFile.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "DLNCProceedings" + "\\" + "MinutesFile";
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            DLNCMinutesFilepath = Path.Combine(Filepath, DLNCMinutesFile.FileName);
                            DLNCMinutesFile.SaveAs(DLNCMinutesFilepath);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Minutes of DLNC Meeting Document  Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Minutes of DLNC Meeting Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Minutes of DLNC Meeting Document.','error');", true);
                    return;
                }

                if (SupprtingDocFile.HasFile)
                {
                    string ext = Path.GetExtension(SupprtingDocFile.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)SupprtingDocFile.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "DLNCProceedings" + "\\" + "SupportingDocFile"; ;
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            SupprtingDocFilepath = Path.Combine(Filepath, SupprtingDocFile.FileName);
                            SupprtingDocFile.SaveAs(SupprtingDocFilepath);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Minutes of  Supporting Document Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Minutes of  Supporting Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Minutes of  Supporting Document.','error');", true);
                    return;
                }

                if (FinalProceedingsFile.HasFile)
                {
                    string ext = Path.GetExtension(FinalProceedingsFile.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)FinalProceedingsFile.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "FinalProceedingsFile"; ;
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            FinalProceedingsFilepath = Path.Combine(Filepath, FinalProceedingsFile.FileName);
                            FinalProceedingsFile.SaveAs(FinalProceedingsFilepath);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Final Proceedings/Order of the DLNC Document  Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Final Proceedings/Order of the DLNC Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Final Proceedings/Order of the DLNC Document.');", true);
                    return;
                }

                //Attendence_of_Meeting 
                //Minutes_of_Meeting
                //Basic_Value_per_Acre_SqYrd
                //Multiplication_Factor
                //Achieved_Amount
                //Requested_Amount
                //Agreed_Amount
                //Final_proceedings
                //Created_by
                paramss.Project_ID = ddlProject.SelectedValue.Trim();
                paramss.Requisition_ID = ddlRequisition.SelectedValue.Trim();
                paramss.Form_C_ID = ddlfromc.SelectedValue.Trim();
                paramss.Land_Type = rbtnlstAGNonAG.SelectedValue.Trim();

                string ExDate = txtMeetingDate.Text;
                string[] ExtentDate = ExDate.Split('/');
                string ExtDate1 = ExtentDate[2] + "-" + ExtentDate[1] + "-" + ExtentDate[0];
                paramss.Date_of_Meeting = ExtDate1;
                paramss.Time = ddlTime.SelectedItem.Text.Trim();
                paramss.Place_of_Meeting = txtMeetingPlace.Text.Trim();
                paramss.Attendence_of_Meeting = DLNCAttendenceFilepath;
                paramss.Minutes_of_Meeting = DLNCMinutesFilepath;
                paramss.Basic_Value_per_Acre_SqYrd = txtBasicValue.Text.Trim();
                paramss.Supporting_Doc = SupprtingDocFilepath;
                paramss.Multiplication_Factor = ddlMultificationFactor.SelectedValue.Trim();

                paramss.Achieved_Amount = hfCal.Value.Trim();
                paramss.Requested_Amount = txtRequestedAmount.Text.Trim();
                paramss.Agreed_Amount = txtAgreedAmount.Text.Trim();
                paramss.Final_proceedings = FinalProceedingsFilepath;
                paramss.Created_by = hfuserid.Value;
                DataTable result1 = objbal.InsertDLNCDetails_DLNCConsent(paramss);
                if (result1.Rows[0].ItemArray[0].ToString() == "1")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/DLNCProceedingsConsent.aspx';
                        });", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                    return;

                }




            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void ddlfromc_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00")
            {
                pnlform.Visible = true;
                //BindPNID();
                Get_AmountSavedDetails(ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), ddlfromc.SelectedValue.Trim());
            }
            else
            {
                pnlform.Visible = false;
                ClearItems();
            }

        }

        protected void Get_AmountSavedDetails(string ProjectID, string ReqNo, string PNID)
        {
            try
            {
                DataTable dtDLNC = new DataTable();
                UsersBAL objBal = new UsersBAL();
                dtDLNC = objBal.GetDLNC_AmountSavedDetails_DLNCConsent(ProjectID, ReqNo, PNID);
                if (dtDLNC.Rows.Count > 0)
                {
                    btnSubmit.Text = "Submitted";
                    btnSubmit.Enabled = false;
                    //Project_ID,Requisition_ID,Form_C_ID,Land_Type Date_of_Meeting,Time,Place_of_Meeting,
                    //Attendence_of_Meeting,Minutes_of_Meeting Basic_Value_per_Acre_SqYrd,Supporting_Doc,
                    //Multiplication_Factor,Achieved_Amount,Requested_Amount,Agreed_Amount,Final_proceedings
                    txtMeetingDate.Text = dtDLNC.Rows[0]["Date_of_Meeting"].ToString();
                    txtMeetingDate.Enabled = false;
                    ddlTime.ClearSelection();
                    BindTime();
                    if (!string.IsNullOrEmpty(dtDLNC.Rows[0]["Time"].ToString().Trim()))
                    {
                        ddlTime.Items.FindByText(dtDLNC.Rows[0]["Time"].ToString().Trim()).Selected = true;
                        ddlTime.Enabled = false;
                    }
                    txtMeetingPlace.Text = dtDLNC.Rows[0]["Place_of_Meeting"].ToString();
                    txtMeetingPlace.Enabled = false;
                    if (!string.IsNullOrEmpty(dtDLNC.Rows[0]["Attendence_of_Meeting"].ToString()))
                    {
                        //divDLNCAttendence.Visible = true;
                        DLNCAttendenceFile.Visible = false;
                        h1fileDLNCAttendenceFile.Visible = true;
                        txtfileDLNCAttendenceFile.Value = dtDLNC.Rows[0]["Attendence_of_Meeting"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtDLNC.Rows[0]["Attendence_of_Meeting"].ToString().Trim());
                        h1fileDLNCAttendenceFile.NavigateUrl = url;
                    }
                    if (!string.IsNullOrEmpty(dtDLNC.Rows[0]["Minutes_of_Meeting"].ToString()))
                    {
                        //divDLNCMinutesFile.Visible = true;
                        DLNCMinutesFile.Visible = false;
                        h1fileDLNCMinutesFile.Visible = true;
                        txtfileDLNCMinutesFile.Value = dtDLNC.Rows[0]["Minutes_of_Meeting"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtDLNC.Rows[0]["Minutes_of_Meeting"].ToString().Trim());
                        h1fileDLNCMinutesFile.NavigateUrl = url;
                    }
                    txtBasicValue.Text = dtDLNC.Rows[0]["Basic_Value_per_Acre_SqYrd"].ToString();
                    txtBasicValue.Enabled = false;
                    if (!string.IsNullOrEmpty(dtDLNC.Rows[0]["Supporting_Doc"].ToString()))
                    {
                        // divSupprtingDocFile.Visible = true;
                        SupprtingDocFile.Visible = false;
                        h1fileSupprtingDocFile.Visible = true;
                        txtfileSupprtingDocFile.Value = dtDLNC.Rows[0]["Supporting_Doc"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtDLNC.Rows[0]["Supporting_Doc"].ToString().Trim());
                        h1fileSupprtingDocFile.NavigateUrl = url;
                    }
                    ddlMultificationFactor.ClearSelection();
                    //BindTime();
                    if (!string.IsNullOrEmpty(dtDLNC.Rows[0]["Multiplication_Factor"].ToString().Trim()))
                    {
                        ddlMultificationFactor.Items.FindByValue(dtDLNC.Rows[0]["Multiplication_Factor"].ToString().Trim()).Selected = true;
                        ddlMultificationFactor.Enabled = false;

                    }
                    //Achieved_Amount,Requested_Amount,Agreed_Amount,Final_proceedings
                    txtAchivedAmount.Text = dtDLNC.Rows[0]["Achieved_Amount"].ToString();
                    txtAchivedAmount.Enabled = false;
                    txtRequestedAmount.Text = dtDLNC.Rows[0]["Requested_Amount"].ToString();
                    txtRequestedAmount.Enabled = false;
                    txtAgreedAmount.Text = dtDLNC.Rows[0]["Agreed_Amount"].ToString();
                    txtAgreedAmount.Enabled = false;
                    if (!string.IsNullOrEmpty(dtDLNC.Rows[0]["Final_proceedings"].ToString()))
                    {
                        FinalProceedingsFile.Visible = false;
                        h1fileFinalProceedings.Visible = true;
                        txtfileFinalProceedings.Value = dtDLNC.Rows[0]["Final_proceedings"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtDLNC.Rows[0]["Final_proceedings"].ToString().Trim());
                        h1fileFinalProceedings.NavigateUrl = url;
                    }
                    divTable.Attributes.Add("style", "display:block");
                    ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "GetAmountWiseTablesubmitted('" + dtDLNC.Rows[0]["Agreed_Amount"].ToString() + "')", true);

                }
                else
                {
                    divTable.Attributes.Add("style", "display:none");
                    txtMeetingDate.Enabled = true;
                    txtAgreedAmount.Enabled = true;
                    txtRequestedAmount.Enabled = true;
                    txtAchivedAmount.Enabled = true;
                    txtMeetingPlace.Enabled = true;
                    txtBasicValue.Enabled = true;
                    ddlTime.Enabled = true;
                    ddlMultificationFactor.Enabled = true;
                    ClearItems();
                }


            }
            catch (Exception ex)
            {
                throw ex;
            }


        }
        public void ClearItems()
        {
            try
            {
                btnSubmit.Text = "Submit";
                btnSubmit.Enabled = true;
                txtMeetingDate.Text = "";
                ddlTime.SelectedIndex = 0;
                txtMeetingPlace.Text = "";
                txtBasicValue.Text = "";
                ddlMultificationFactor.SelectedIndex = 0;
                txtAchivedAmount.Text = "";
                txtRequestedAmount.Text = "";
                txtAgreedAmount.Text = "";
                // divDLNCAttendence.Visible = false;
                //divDLNCMinutesFile.Visible = false;
                // divSupprtingDocFile.Visible = false;
                txtfileDLNCAttendenceFile.Value = "";
                txtfileDLNCMinutesFile.Value = "";
                txtfileSupprtingDocFile.Value = "";
                txtfileFinalProceedings.Value = "";

                DLNCMinutesFile.Visible = true;
                DLNCAttendenceFile.Visible = true;
                SupprtingDocFile.Visible = true;
                FinalProceedingsFile.Visible = true;

                h1fileDLNCAttendenceFile.Visible = false;
                h1fileDLNCMinutesFile.Visible = false;
                h1fileSupprtingDocFile.Visible = false;
                h1fileFinalProceedings.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }


        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("DLNCProceedingsConsent.aspx");
        }


        [WebMethod]
        //string landtype, string PNID, string InitialAmount, string AgreedAmount
        public static List<DLNCAmountWiseParms> GetDLNCWiseAmountDetails(string LandType, string PNID, string InitialAmount, string AgreedAmount)
        {
            List<DLNCAmountWiseParms> lst = new List<DLNCAmountWiseParms>();
            try
            {
                UsersBAL obj = new UsersBAL();
                DataTable dtAmount = new DataTable();
                dtAmount = obj.GetDLNC_AmountDetails_DLNCConsent(LandType, PNID, InitialAmount, AgreedAmount);

                if (dtAmount.Rows.Count > 0)
                {

                    foreach (DataRow row in dtAmount.Rows)
                    {
                        //SNO SurveyNo PattadharExtent ExtentSelection AreaUnderRequisition AgreedAmount AmountPerTotalExtent ExcessAmountAchieved
                        DLNCAmountWiseParms lstparams = new DLNCAmountWiseParms();
                        //SNO SurveyNo    PattadharExtent ExtentSelection AreaUnderRequisition Agreed_Amount   Amount_per_Total_Extent Excess_Amount_Achieved
                        lstparams.SNO = row["SNO"].ToString();
                        lstparams.SurveyNo = row["SurveyNo"].ToString();
                        lstparams.PattadharExtent = row["PattadharExtent"].ToString();
                        lstparams.ExtentSelection = row["ExtentSelection"].ToString();
                        lstparams.AreaUnderRequisition = row["AreaUnderRequisition"].ToString();
                        lstparams.AgreedAmount = row["Agreed_Amount"].ToString();
                        lstparams.AmountPerTotalExtent = row["Amount_per_Total_Extent"].ToString();
                        lstparams.ExcessAmountAchieved = row["Excess_Amount_Achieved"].ToString();
                        lst.Add(lstparams);
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return lst;
        }
    }
}