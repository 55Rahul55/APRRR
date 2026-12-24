using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class LegalCaseLAO : System.Web.UI.Page
    {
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
                        divDetails.Visible = false;
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string ProjectID = "", DistID = "";

                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "", MVBy = "", LandParcelSuveyNo = "",
                            LandType = "", PageFrom = "";


                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID;
                        }

                        BindProjects();

                        ddlProjectName.ClearSelection();
                        ddlProjectName.Items.FindByValue(ProjectID.Trim()).Selected = true;
                        ddlProjectName.Enabled = false;

                        BindReqNo();

                        //BindCategory();
                        //BindStage();
                        //BindLegalCaseDetails();
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindProjects()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                //dtDist = objbal.GetProjects(ProjectID); //
                dtDist = objbal.GetProjectsLAO(hfuserid.Value.Trim(), hfrole.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindReqNo()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlReqNo.Items.Clear();


                dtDist = objbal.GetCourtRequisitionNo(ddlProjectName.SelectedValue.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlReqNo.DataSource = dtDist;
                    ddlReqNo.DataTextField = "Registration_ID"; //Registration_ID
                    ddlReqNo.DataValueField = "Registration_ID";
                    ddlReqNo.DataBind();
                }

                ddlReqNo.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindCategory()
        {
            Appendix1Bal objbal = new Appendix1Bal();
            DataTable dtCate = new DataTable();
            ddlCategory.Items.Clear();
            try
            {
                dtCate = objbal.GetCourtCategory();
                if (dtCate.Rows.Count > 0)
                {
                    ddlCategory.DataSource = dtCate;
                    ddlCategory.DataTextField = "Court_Category_Type"; //Court_Category_id, Court_Category_Type	
                    ddlCategory.DataValueField = "Court_Category_id";
                    ddlCategory.DataBind();
                }
                ddlCategory.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        public void BindSubCategory()
        {
            Appendix1Bal objbal = new Appendix1Bal();
            DataTable dtSubCate = new DataTable();
            ddlSubCategory.Items.Clear();
            try
            {
                dtSubCate = objbal.GetCourtSubCategory(ddlCategory.SelectedValue.Trim());
                if (dtSubCate.Rows.Count > 0)
                {
                    ddlSubCategory.DataSource = dtSubCate;
                    ddlSubCategory.DataTextField = "Sub_Court_Category_Type";//Sub_Court_Category_Id,Sub_Court_Category_Type	
                    ddlSubCategory.DataValueField = "Sub_Court_Category_Id";
                    ddlSubCategory.DataBind();
                }
                ddlSubCategory.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }


        public void BindStage()
        {
            Appendix1Bal objbal = new Appendix1Bal();
            DataTable dtStage = new DataTable();
            ddlStage.Items.Clear();
            try
            {
                dtStage = objbal.GetCourtStage();
                if (dtStage.Rows.Count > 0)
                {
                    ddlStage.DataSource = dtStage;
                    ddlStage.DataTextField = "Stage_Name"; //Stage_Id,Stage_Name	
                    ddlStage.DataValueField = "Stage_Id";
                    ddlStage.DataBind();
                }
                ddlStage.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindSubCategory();
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindReqNo();
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlReqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindSuveyNo();

                //BindCategory();
                //BindStage();
                BindLegalCaseDetails();

                //BindLegalCaseDetails(ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim());

            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindSuveyNo()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtSurveyNo = new DataTable();
                ddlSueveyNo.Items.Clear();
                dtSurveyNo = objbal.GetSuveyNoLegal(ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                if (dtSurveyNo.Rows.Count > 0)
                {
                    ddlSueveyNo.DataSource = dtSurveyNo;
                    ddlSueveyNo.DataTextField = "RSR_SubDivision"; //RSR_SubDivision
                    ddlSueveyNo.DataValueField = "RSR_SubDivision";
                    ddlSueveyNo.DataBind();
                }

                ddlSueveyNo.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlSueveyNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                gvAGFinal.Visible = true;
                BindBenDetails(ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim(),
                                            ddlSueveyNo.SelectedValue.Trim());
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindBenDetails(string ProjectID, string ReqNo, string LandType, string SurveyNo)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAGChild = new DataTable();
                dtAGChild = objbal.GetBenDetailsLegal(ProjectID.Trim(), ReqNo, LandType, SurveyNo);
                if (dtAGChild.Rows.Count > 0)
                {

                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();
                }
                else
                {
                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();

                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void gvAGFinal_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvAGFinal.Rows.Count > 0)
                {
                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ddlProjectName.ClearSelection();
                ddlReqNo.Items.Clear();
                ddlSueveyNo.Items.Clear();
                gvAGFinal.Visible = false;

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
                Appendix1Dal appendix1 = new Appendix1Dal();

                appendix1.LandType = rbtnlstAGNonAG.SelectedItem.Value.Trim();
                appendix1.ProjectID = ddlProjectName.SelectedValue.Trim();
                appendix1.ReqNo = ddlReqNo.SelectedValue.Trim();
                appendix1.Category_Type = ddlCategoryType.SelectedItem.Text.Trim();
                appendix1.Name_Of_The_Petitioner = txtPetitionerName.Text.Trim();

                appendix1.Aadhar_PassportNo = txtAadharNo.Text.Trim();
                appendix1.Address = txtAddress.Text.Trim();
                appendix1.SurveyNo = ddlSueveyNo.SelectedItem.Text.Trim();
                appendix1.Status_Of_LandParcel = txtStatusofLandParcel.Text.Trim();
                appendix1.Extent = txtExtent.Text.Trim();
                appendix1.Category_ID = ddlCategory.SelectedValue.Trim();
                appendix1.Sub_Categort_ID = ddlSubCategory.SelectedValue.Trim();
                appendix1.OS_Writ_SLPNo = txtOSSLPNo.Text.Trim();
                appendix1.CaseGist = txtCaseGist.Text.Trim();

                string GPDate = "";
                string[] strary = txtGPDate.Text.Split('/');
                if (strary.Length > 0)
                {
                    GPDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                }
                appendix1.GP_Date = GPDate.Trim();
                if (flGP.HasFile)
                {
                    appendix1.GP_FilePath = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\GP", flGP);
                }
                else if (!string.IsNullOrEmpty(hdnGPFilePath.Value))
                {
                    appendix1.GP_FilePath = hdnGPFilePath.Value;
                }
                string RemarksDate = "";
                string[] straryR = txtRemarksDate.Text.Split('/');
                if (straryR.Length > 0)
                {
                    RemarksDate = straryR[2] + "-" + straryR[1] + "-" + straryR[0];
                }
                appendix1.Para_wise_Remarks_Date = RemarksDate.Trim();
                if (flRemarks.HasFile)
                {
                    appendix1.Remarks_FilePath = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\Remarks", flRemarks);
                }
                else if (!string.IsNullOrEmpty(hdnREFilePath.Value))
                {
                    appendix1.Remarks_FilePath = hdnREFilePath.Value;
                }

                string DraftCounterDate = "";
                string[] straryDraft = txtDraftDate.Text.Split('/');
                if (straryDraft.Length > 0)
                {
                    DraftCounterDate = straryDraft[2] + "-" + straryDraft[1] + "-" + straryDraft[0];
                }
                appendix1.Draft_Counter_Date = DraftCounterDate.Trim();
                if (flDraftCounter.HasFile)
                {
                    appendix1.Draft_Counter_FilePath = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\DraftCounter", flDraftCounter);
                }
                else if (!string.IsNullOrEmpty(hdnDCFilePath.Value))
                {
                    appendix1.Draft_Counter_FilePath = hdnDCFilePath.Value;
                }
                string DueDate = "";
                string[] straryDue = txtDueDate.Text.Split('/');
                if (straryDue.Length > 0)
                {
                    DueDate = straryDue[2] + "-" + straryDue[1] + "-" + straryDue[0];
                }
                appendix1.Due_Date_To_Final_Counter = DueDate.Trim();
                string InterimDate = "";
                string[] straryInterim = txtInterimDate.Text.Split('/');
                if (straryInterim.Length > 0)
                {
                    InterimDate = straryInterim[2] + "-" + straryInterim[1] + "-" + straryInterim[0];
                }
                appendix1.Interim_Order_Passed_Date = InterimDate.Trim();
                if (flInterim.HasFile)
                {
                    appendix1.Interim_Order_Passed_Date_FilePath = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\Interim", flInterim);
                }
                else if (!string.IsNullOrEmpty(hdnINFilePath.Value))
                {
                    appendix1.Interim_Order_Passed_Date_FilePath = hdnINFilePath.Value;
                }

                string FillingDate = "";
                string[] straryFilling = txtAffidavitDate.Text.Split('/');
                if (straryFilling.Length > 0)
                {
                    FillingDate = straryFilling[2] + "-" + straryFilling[1] + "-" + straryFilling[0];
                }
                appendix1.Filling_of_Counter_Affidavit_Date = FillingDate.Trim();
                if (flAffidavit.HasFile)
                {
                    appendix1.Filling_of_Counter_Affidavit_Date_FilePath = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\Affidavit", flAffidavit);
                }
                else if (!string.IsNullOrEmpty(hdnAFFilePath.Value))
                {
                    appendix1.Filling_of_Counter_Affidavit_Date_FilePath = hdnAFFilePath.Value;
                }
                appendix1.Final_Counter = txtDelayFinalCounter.Text.Trim();

                appendix1.StageID = ddlStage.SelectedValue.Trim();


                appendix1.Final_Outcome = txtFinalOutcome.Text.Trim();
                if (flFinalOutcome.HasFile)
                {
                    appendix1.Final_Outcome_FilePath = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\Outcome", flFinalOutcome);
                }
                else if (!string.IsNullOrEmpty(hdnFOFilePath.Value))
                {
                    appendix1.Final_Outcome_FilePath = hdnFOFilePath.Value;
                }
                appendix1.CreatedBy = hfuserid.Value.Trim();

                appendix1.IDK = lblAutoID.Text.Trim();


                #region " Table "

                DataTable dtAGData = new DataTable();
                dtAGData.Columns.AddRange(new DataColumn[7] {
                   new DataColumn("LAO_AutoID"),new DataColumn("RSR_SurveyNo"),new DataColumn("RSR_SubDivision"), new DataColumn("RSR_SubDivisionExtent"),
                   new DataColumn("NameOfLand_Owner"), new DataColumn("Aadhar"), new DataColumn("AreaUnderRequisition")
                });

                foreach (GridViewRow row in gvAGFinal.Rows)
                {
                    CheckBox chkAG = (CheckBox)row.FindControl("chkAG");
                    if (chkAG.Checked == true)
                    {
                        Label lblLAOAutoID = (Label)row.FindControl("lblLAOAutoID");
                        Label lblRSR_SurveyNo = (Label)row.FindControl("lblRSR_SurveyNo");
                        Label lblRSRSubDivision = (Label)row.FindControl("lblRSRSubDivision");
                        Label lblRSRSubDivExtent = (Label)row.FindControl("lblRSRSubDivExtent");
                        Label lblPattadharName = (Label)row.FindControl("lblPattadharName");
                        Label lblAadharNo = (Label)row.FindControl("lblAadharNo");
                        Label lblAreaunderRequisition = (Label)row.FindControl("lblAreaunderRequisition");

                        dtAGData.Rows.Add(
                          lblLAOAutoID.Text, lblRSR_SurveyNo.Text, lblRSRSubDivision.Text, lblRSRSubDivExtent.Text,
                          lblPattadharName.Text, lblAadharNo.Text, lblAreaunderRequisition.Text

                        );
                    }
                }


                #endregion


                appendix1.Legal_Details_Child = dtAGData;
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable result = objbal.SaveLegalCaseDetails(appendix1);
                if (result != null && result.Rows.Count > 0 && result.Rows[0]["ID"].ToString().Trim() == "1")
                {
                    BindLegalCaseDetails();
                    ClearValues();
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Legal Case Details Saved Successfully','success');", true);

                }
                else if (result != null && result.Rows.Count > 0 && result.Rows[0]["ID"].ToString().Trim() == "2")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Legal Case Details Already Exists','error');", true);
                }
                else if (result != null && result.Rows.Count > 0 && result.Rows[0]["ID"].ToString().Trim() == "3")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Details not Saved','error');", true);
                }



            }
            catch (Exception ex)
            {

                throw;
            }
        }

        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["LegalDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + filetype + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileNameWithoutExtension(file.FileName);
                String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret + dt + Path.GetExtension(file.FileName);
                file.SaveAs(pathsave);
            }

            return pathsave;

        }

        private void ClearValues()
        {
            try
            {
                rbtnlstAGNonAG.ClearSelection();
                ddlProjectName.ClearSelection();
                ddlReqNo.Items.Clear();
                ddlCategoryType.ClearSelection();
                txtPetitionerName.Text = "";

                txtAadharNo.Text = "";
                txtAddress.Text = "";
                ddlSueveyNo.Items.Clear();
                txtStatusofLandParcel.Text = "";
                txtExtent.Text = "";
                ddlCategory.ClearSelection();
                ddlSubCategory.Items.Clear();
                txtOSSLPNo.Text = "";
                txtCaseGist.Text = "";
                txtGPDate.Text = "";
                txtRemarksDate.Text = "";
                txtDraftDate.Text = "";
                txtDueDate.Text = "";
                txtInterimDate.Text = "";
                txtAffidavitDate.Text = "";
                txtDelayFinalCounter.Text = "";
                ddlStage.ClearSelection();
                txtFinalOutcome.Text = "";
                gvAGFinal.DataSource = null;
                gvAGFinal.DataBind();

                hlGPDocView.Visible = false;
                hlREDocView.Visible = false;
                hlDCDocView.Visible = false;
                hlINDocView.Visible = false;
                hlAFDocView.Visible = false;
                hlFODocView.Visible = false;


            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindLegalCaseDetails()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DataSet dsLegal = new DataSet();
                DataTable dtAGChild = new DataTable();
                dsLegal = objbal.GetLegalCaseDetailsLAO(ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim());

                if (dsLegal != null && dsLegal.Tables.Count > 0)
                {
                    dtAGChild = dsLegal.Tables[0];
                    //if (dsLegal.Tables.Count > 1)
                    //{
                    //    ViewState["BenDetails"] = dsLegal.Tables[1];
                    //}
                }

                if (dtAGChild.Rows.Count > 0)
                {

                    gvLegal.DataSource = dtAGChild;
                    gvLegal.DataBind();
                }
                else
                {
                    gvLegal.DataSource = dtAGChild;
                    gvLegal.DataBind();

                    gvLegal.UseAccessibleHeader = true;
                    gvLegal.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void gvLegal_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvLegal.Rows.Count > 0)
                {
                    gvLegal.UseAccessibleHeader = true;
                    gvLegal.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvLegal.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            try
            {
                divDetails.Visible = true;

                GridViewRow item = (sender as Button).NamingContainer as GridViewRow;
                Label lblIDK = (Label)item.FindControl("lblIDK");
                Label lblLandType = (Label)item.FindControl("lblLandType");
                Label lblReqNo = (Label)item.FindControl("lblReqNo");
                Label lblProjectID = (Label)item.FindControl("lblProjectID");
                Label lblOS_Writ_SLPNo = (Label)item.FindControl("lblOS_Writ_SLPNo");

                Label lblCategory_Type = (Label)item.FindControl("lblCategory_Type");

                Label lblName_Of_The_Petitioner = (Label)item.FindControl("lblName_Of_The_Petitioner");
                Label lblAadhar_PassportNo = (Label)item.FindControl("lblAadhar_PassportNo");
                Label lblAddress = (Label)item.FindControl("lblAddress");
                Label lblSurveyNo = (Label)item.FindControl("lblSurveyNo");
                Label lblStatus_Of_LandParcel = (Label)item.FindControl("lblStatus_Of_LandParcel");
                Label lblExtent = (Label)item.FindControl("lblExtent");
                Label lblCategory_ID = (Label)item.FindControl("lblCategory_ID");
                Label lblSub_Categort_ID = (Label)item.FindControl("lblSub_Categort_ID");
                Label lblCaseGist = (Label)item.FindControl("lblCaseGist");

                Label lblGP_Date = (Label)item.FindControl("lblGP_Date");
                Label lblGP_FilePath = (Label)item.FindControl("lblGP_FilePath");

                Label lblPara_wise_Remarks_Date = (Label)item.FindControl("lblPara_wise_Remarks_Date");
                Label lblRemarks_FilePath = (Label)item.FindControl("lblRemarks_FilePath");

                Label lblDraft_Counter_Date = (Label)item.FindControl("lblDraft_Counter_Date");
                Label lblDraft_Counter_FilePath = (Label)item.FindControl("lblDraft_Counter_FilePath");

                Label lblDue_Date_To_Final_Counter = (Label)item.FindControl("lblDue_Date_To_Final_Counter");

                Label lblInterim_Order_Passed_Date = (Label)item.FindControl("lblInterim_Order_Passed_Date");
                Label lblInterim_Order_Passed_Date_FilePath = (Label)item.FindControl("lblInterim_Order_Passed_Date_FilePath");

                Label lblFilling_of_Counter_Affidavit_Date = (Label)item.FindControl("lblFilling_of_Counter_Affidavit_Date");
                Label lblFilling_of_Counter_Affidavit_Date_FilePath = (Label)item.FindControl("lblFilling_of_Counter_Affidavit_Date_FilePath");

                Label lblFinal_Counter = (Label)item.FindControl("lblFinal_Counter");
                Label lblStageID = (Label)item.FindControl("lblStageID");
                Label lblFinal_Outcome = (Label)item.FindControl("lblFinal_Outcome");
                Label lblFinal_Outcome_FilePath = (Label)item.FindControl("lblFinal_Outcome_FilePath");

                lblAutoID.Text = lblIDK.Text.Trim();
                rbtnlstAGNonAG.ClearSelection();
                rbtnlstAGNonAG.Items.FindByValue(lblLandType.Text.Trim()).Selected = true;

                ddlProjectName.ClearSelection();
                ddlProjectName.Items.FindByValue(lblProjectID.Text.Trim()).Selected = true;

                BindReqNo();
                ddlReqNo.ClearSelection();
                ddlReqNo.Items.FindByValue(lblReqNo.Text.Trim()).Selected = true;

                ddlCategoryType.ClearSelection();
                ddlCategoryType.Items.FindByText(lblCategory_Type.Text.Trim()).Selected = true;
                txtPetitionerName.Text = lblName_Of_The_Petitioner.Text;
                txtAadharNo.Text = lblAadhar_PassportNo.Text;
                txtAddress.Text = lblAddress.Text;

                BindSuveyNo();
                ddlSueveyNo.ClearSelection();
                ddlSueveyNo.Items.FindByValue(lblSurveyNo.Text.Trim()).Selected = true;
                txtStatusofLandParcel.Text = lblStatus_Of_LandParcel.Text;
                txtExtent.Text = lblExtent.Text;

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtBen = new DataTable();
                //if (ViewState["BenDetails"] != null)
                //{
                //    dtBen = ViewState["BenDetails"] as DataTable; //GetLegalCaseDetailsChild
                //}
                dtBen = objbal.GetLegalCaseDetailsChildLAO(ddlProjectName.SelectedValue.Trim(),ddlReqNo.SelectedValue.Trim(),
                                                            ddlSueveyNo.SelectedValue.Trim());
                gvAGFinal.DataSource = dtBen;
                gvAGFinal.DataBind();
                if (dtBen.Rows.Count > 0)
                {
                    foreach (GridViewRow row in gvAGFinal.Rows)
                    {
                        CheckBox chkAG = (CheckBox)row.FindControl("chkAG");
                        chkAG.Checked = true;
                    }
                }

                BindCategory();
                ddlCategory.ClearSelection();
                ddlCategory.Items.FindByValue(lblCategory_ID.Text.Trim()).Selected = true;

                BindSubCategory();
                ddlSubCategory.ClearSelection();
                ddlSubCategory.Items.FindByValue(lblSub_Categort_ID.Text.Trim()).Selected = true;
                txtOSSLPNo.Text = lblOS_Writ_SLPNo.Text;
                txtCaseGist.Text = lblCaseGist.Text;

                txtGPDate.Text = lblGP_Date.Text;
                if (!string.IsNullOrEmpty(lblGP_FilePath.Text))
                {
                    hlGPDocView.Visible = true;
                    hdnGPFilePath.Value = lblGP_FilePath.Text;
                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblGP_FilePath.Text.Trim());
                    hlGPDocView.NavigateUrl = url;
                }

                txtRemarksDate.Text = lblPara_wise_Remarks_Date.Text;
                if (!string.IsNullOrEmpty(lblRemarks_FilePath.Text))
                {
                    hlREDocView.Visible = true;
                    hdnREFilePath.Value = lblRemarks_FilePath.Text;
                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblRemarks_FilePath.Text.Trim());
                    hlREDocView.NavigateUrl = url;
                }

                txtDraftDate.Text = lblDraft_Counter_Date.Text;
                if (!string.IsNullOrEmpty(lblDraft_Counter_FilePath.Text))
                {
                    hlDCDocView.Visible = true;
                    hdnDCFilePath.Value = lblDraft_Counter_FilePath.Text;
                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblDraft_Counter_FilePath.Text.Trim());
                    hlDCDocView.NavigateUrl = url;
                }

                txtDueDate.Text = lblDue_Date_To_Final_Counter.Text;

                txtInterimDate.Text = lblInterim_Order_Passed_Date.Text;
                if (!string.IsNullOrEmpty(lblInterim_Order_Passed_Date_FilePath.Text))
                {
                    hlINDocView.Visible = true;
                    hdnINFilePath.Value = lblInterim_Order_Passed_Date_FilePath.Text;
                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblInterim_Order_Passed_Date_FilePath.Text.Trim());
                    hlINDocView.NavigateUrl = url;
                }

                txtAffidavitDate.Text = lblFilling_of_Counter_Affidavit_Date.Text;
                if (!string.IsNullOrEmpty(lblFilling_of_Counter_Affidavit_Date_FilePath.Text))
                {
                    hlAFDocView.Visible = true;
                    hdnAFFilePath.Value = lblFilling_of_Counter_Affidavit_Date_FilePath.Text;
                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblFilling_of_Counter_Affidavit_Date_FilePath.Text.Trim());
                    hlAFDocView.NavigateUrl = url;
                }

                txtDelayFinalCounter.Text = lblFinal_Counter.Text;
                BindStage();
                ddlStage.ClearSelection();
                ddlStage.Items.FindByValue(lblStageID.Text.Trim()).Selected = true;

                txtFinalOutcome.Text = lblFinal_Outcome.Text;
                if (!string.IsNullOrEmpty(lblFinal_Outcome_FilePath.Text))
                {
                    hlFODocView.Visible = true;
                    hdnFOFilePath.Value = lblFinal_Outcome_FilePath.Text;
                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblFinal_Outcome_FilePath.Text.Trim());
                    hlFODocView.NavigateUrl = url;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}