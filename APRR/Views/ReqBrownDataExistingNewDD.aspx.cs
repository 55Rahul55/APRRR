using APRR.Utillities;
using BAL;
using DAL;
using DAL.VModels;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Reflection;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace APRR.Views
{
    public partial class ReqBrownDataExistingNewDD : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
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
                        //Session["AppNo"] = "2023515";

                        Session["DistID"] = null;
                        ddlDistrict.Enabled = true;
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string ProjectID = "", DistID = "";
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            DistID = portalUser.District_ID;
                        }
                        BindProjects();
                        BindDistricts();

                        BindLocality();
                        BindNewsPaper1();
                        BindNewsPaper2();

                        ddlDistrict.ClearSelection();
                        //ddlDistrict.Items.FindByValue(DistID).Selected = true;
                        //ddlDistrict.Enabled = false;
                        BindMandal();
                        if (Session["AppNo"] != null)
                        {

                            if (Session["AppNo"].ToString() != "")
                            {
                                ProjectID = Session["AppNo"].ToString().Trim();
                                hfappno.Value = ProjectID;
                                lblAppID.Text = ProjectID;
                                BindSavedDetailsAG(ProjectID);



                                string PNID = "";
                                if (Session["BrownDataPNID"] != null)
                                {
                                    PNID = Session["BrownDataPNID"].ToString();
                                    BindDetails(ProjectID, PNID);
                                    if (!string.IsNullOrEmpty(PNID))
                                    {
                                        Bind_PNPublishedDetails(ddlDistrict.SelectedValue.Trim(), ddlProjectName.SelectedValue.Trim(), hfappno.Value, PNID.Trim());
                                    }
                                }


                            }
                            else
                            {
                                divdetails.Visible = false;
                                hfappno.Value = "";
                            }

                        }
                        else
                        {
                            divdetails.Visible = false;
                            hfappno.Value = "";
                        }



                        #region " Check Submission Flag "
                        Appendix1Bal objbal = new Appendix1Bal();
                        DataTable dtDetails = new DataTable();
                        if (hfappno.Value != "")
                        {
                            dtDetails = objbal.GetAppendixDetailsSubmissionFlag(hfappno.Value);
                            string SubmissionFlag = "";
                            btnDraftSave.Enabled = true;
                            btnAGSave.Enabled = true;
                            if (dtDetails.Rows.Count > 0)
                            {
                                SubmissionFlag = dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                                if (SubmissionFlag == "Y")
                                {
                                    btnDraftSave.Enabled = false;
                                    btnAGSave.Enabled = false;
                                }
                                else //new code
                                {
                                    BindGetReqBrownSavedDetailsAG(ddlProjectName.SelectedValue, ProjectID);
                                }
                            }
                        }

                        #endregion



                    }
                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public void BindLocality()
        {
            try
            {
                DataTable dtLocality = new DataTable();
                UsersBAL objBal = new UsersBAL();
                ddlLocality.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                dtLocality = objBal.GetLocality();
                if (dtLocality.Rows.Count > 0)
                {
                    ddlLocality.DataSource = dtLocality;
                    ddlLocality.DataTextField = "Locality_Name"; // Locality_Id	Locality_Name
                    ddlLocality.DataValueField = "Locality_Id";
                    ddlLocality.DataBind();
                }

                ddlLocality.Items.Insert(0, new ListItem("Select", "0"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindNewsPaper1()
        {
            try
            {
                DataTable dtLocality = new DataTable();
                UsersBAL objBal = new UsersBAL();
                ddlNewsPaper1.Items.Clear();
                dtLocality = objBal.GetNewsPaper();
                if (dtLocality.Rows.Count > 0)
                {
                    ddlNewsPaper1.DataSource = dtLocality;
                    ddlNewsPaper1.DataTextField = "Paper_Name"; //Paper_Id,Paper_Name
                    ddlNewsPaper1.DataValueField = "Paper_Id";
                    ddlNewsPaper1.DataBind();
                }

                ddlNewsPaper1.Items.Insert(0, new ListItem("Select", "0"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindNewsPaper2()
        {
            try
            {
                DataTable dtLocality = new DataTable();
                UsersBAL objBal = new UsersBAL();
                ddlNewsPaper2.Items.Clear();
                dtLocality = objBal.GetNewsPaper();
                if (dtLocality.Rows.Count > 0)
                {
                    ddlNewsPaper2.DataSource = dtLocality;
                    ddlNewsPaper2.DataTextField = "Paper_Name"; // Paper_Id,Paper_Name
                    ddlNewsPaper2.DataValueField = "Paper_Id";
                    ddlNewsPaper2.DataBind();
                }

                ddlNewsPaper2.Items.Insert(0, new ListItem("Select", "0"));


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

                dtDist = objbal.GetProjectsLAOPN("", hfuserid.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID, Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));





                //Appendix1Bal objbal = new Appendix1Bal();

                //DataTable dtDist = new DataTable();
                //ddlProjectName.Items.Clear();

                //dtDist = objbal.GetProjects(hfuserid.Value.Trim());
                //if (dtDist.Rows.Count > 0)
                //{
                //    ddlProjectName.DataSource = dtDist;
                //    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                //    ddlProjectName.DataValueField = "ProjectID";
                //    ddlProjectName.DataBind();
                //}



            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDistricts()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ddlMandal.Items.Clear();
                ddlRSRSurveyNo.Items.Clear();

                ddlVillage.Items.Clear();
                BindMandal();
                ddlDistrict.Enabled = false;
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindMandal()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                ddlMandal.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandal.DataSource = dtMandal;
                    ddlMandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandal.DataValueField = "MandalID";
                    ddlMandal.DataBind();
                }
                ddlMandal.Items.Insert(0, new ListItem("Select", ""));
                // ddlmandal.Items.Insert(0, new ListItem("ALL", "00"));
            }
            catch (Exception ex)
            {


            }

        }

        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ddlRSRSurveyNo.Items.Clear();

                ddlVillage.Items.Clear();
                BindVillages();
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindVillages()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim());
                ddlVillage.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillage.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillage.DataTextField = "VillageName";
                    ddlVillage.DataValueField = "VillageID";
                    ddlVillage.DataBind();
                }
                ddlVillage.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindSavedDetailsAG(string ProjectID)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1SavedDetailsAG(ProjectID.Trim());
                //                ID Project_Id  Project_Name DistrictID  DistName MandalID    MandalName VillageID   VillageName HabitationID    
                //Habitation_Name RSR_SurveyNo RSR_Sub_Division Area_NonAgri_Land   Reason_NonAgri Accurate_Extent_Filepath    DPR_Filepath


                //SNO Apndx_1_NonAgri_AutoID RSR_SurveyNo    RSR_TotalExtent RSR_SubDivision RSR_SubDivisionExtent ClasificationLand   KhataNo AadharNo
                //NameOfPattadhar Father_HusbandName  PattadharExtent ExtentSelection AreaUnderRequisition East    West North   South Structure_Type
                //Structure_Sub_Type Structure_Count Mobile_Number



                hlAppendix1DocView.Visible = false;
                hlAppendix1DPR.Visible = false;
                //hlAppendix1DigitalMap.Visible = false;

                if (dsAG.Tables.Count > 0)
                {
                    dtAG = dsAG.Tables[0];
                }
                if (dsAG.Tables.Count > 1)
                {
                    dtAGChild = dsAG.Tables[1];
                }

                if (dtAG.Rows.Count > 0)
                {

                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    string ProjectIDN = "";
                    if (portalUser != null)
                    {
                        //hfuserid.Value = portalUser.UserID.ToString();
                        //hfrole.Value = portalUser.RoleID.ToString();
                        ProjectIDN = portalUser.ProjectID.ToString();
                        //DistID = portalUser.District_ID;
                    }

                    ddlProjectName.ClearSelection();
                    ddlProjectName.Items.FindByValue(ProjectIDN).Selected = true;
                    ddlProjectName.Enabled = false;
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DistrictID"].ToString()))
                    {
                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(dtAG.Rows[0]["DistrictID"].ToString().Trim()).Selected = true;
                        ddlDistrict.Enabled = false;
                    }
                    BindMandal();
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["MandalID"].ToString()))
                    {
                        ddlMandal.ClearSelection();
                        //ddlMandal.Items.FindByValue(dtAG.Rows[0]["MandalID"].ToString().Trim()).Selected = true;
                        //ddlMandal.Enabled = false;
                    }
                    BindVillages();

                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["VillageID"].ToString()))
                    {
                        ddlVillage.ClearSelection();
                        //ddlVillage.Items.FindByValue(dtAG.Rows[0]["VillageID"].ToString().Trim()).Selected = true;
                        //ddlVillage.Enabled = false;
                    }
                    BindRSRSurvey();
                    //if (!string.IsNullOrEmpty(dtAG.Rows[0]["HabitationID"].ToString()))
                    //{
                    //    ddlHabitation.ClearSelection();
                    //    ddlHabitation.Items.FindByValue(dtAG.Rows[0]["HabitationID"].ToString().Trim()).Selected = true;
                    //    //ddlHabitation.Enabled = false;
                    //}
                    //Area_Agri_Land	Reason_Agri	Accurate_Extent_Filepath	DPR_Filepath
                    //txtAGLandArea.Text = dtAG.Rows[0]["PattadharExtent"].ToString();
                    txtAGReason.Text = dtAG.Rows[0]["Reason_Agri"].ToString();



                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString()))
                    {
                        hlAppendix1DocView.Visible = true;
                        txtCombinedFilepath1.Value = dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString().Trim());
                        hlAppendix1DocView.NavigateUrl = url;
                    }
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DPR_Filepath"].ToString()))
                    {
                        hlAppendix1DPR.Visible = true;
                        txtDPRFilepath1.Value = dtAG.Rows[0]["DPR_Filepath"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtAG.Rows[0]["DPR_Filepath"].ToString().Trim());

                        hlAppendix1DPR.NavigateUrl = url1;
                    }
                    //if (!string.IsNullOrEmpty(dtAG.Rows[0]["DigitalMap_FilePath"].ToString()))
                    //{
                    //    hlAppendix1DigitalMap.Visible = true;
                    //    txtDigitalmapFilepath1.Value = dtAG.Rows[0]["DigitalMap_FilePath"].ToString();
                    //    string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtAG.Rows[0]["DigitalMap_FilePath"].ToString().Trim());

                    //    hlAppendix1DigitalMap.NavigateUrl = url1;
                    //}
                }
                if (dtAGChild.Rows.Count > 0)
                {
                    ViewState["AGbody"] = dtAGChild;
                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();
                }
                else
                {
                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();
                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                    //gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
                }


                txtAGLandArea.Text = TotAreaUnderRequisition.ToString();

                AppendixBAL abl = new AppendixBAL();
                DataTable dt = abl.Get_Appendix3_Details_BAL(hfappno.Value.Trim());
                if (dt.Rows.Count > 0)
                {
                    //txtProjectName.Text = dt.Rows[0]["NameOfProject"].ToString();
                    txtDepartmentletterNo.Text = dt.Rows[0]["DeptLetterNo"].ToString();
                    txtEstimatedcostofProject.Text = dt.Rows[0]["EstimatedCostOfProject"].ToString();

                    txtDate.Text = dt.Rows[0]["Date"].ToString();
                    if (!string.IsNullOrEmpty(dt.Rows[0]["Existing_PN_Path"].ToString()))
                    {
                        h1pn.Visible = true;
                        txtpnfilepath1.Value = dt.Rows[0]["Existing_PN_Path"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Existing_PN_Path"].ToString().Trim());

                        h1pn.NavigateUrl = url1;

                    }
                    if (!string.IsNullOrEmpty(dt.Rows[0]["Existing_DD_Path"].ToString()))
                    {
                        h1dd.Visible = true;
                        txtddfilepath1.Value = dt.Rows[0]["Existing_DD_Path"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Existing_DD_Path"].ToString().Trim());

                        h1dd.NavigateUrl = url1;

                    }
                    //txtProjectName.ReadOnly = true;
                    //txtDepartmentletterNo.ReadOnly = true;
                    //txtEstimatedcostofProject.ReadOnly = true;
                    //txtDate.Enabled = false;
                }




            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        #region "19-oct-2024 sai naveen"

        private void BindGetReqBrownSavedDetailsAG(string ProjectID, string RegistrationID)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dt = objbal.GetReqBrownSavedDetailsAG(ProjectID, RegistrationID);
                if (dt.Rows.Count > 0)
                {
                    txtform6date.Text = dt.Rows[0]["Date"].ToString();
                    txtSummary.Text = dt.Rows[0]["Summary_of_the_SocialImpact_AssessmentReport"].ToString();
                    txtTotalFamilies.Text = dt.Rows[0]["Total_number_of_families_are_likely_tobe_displaced_dueto_land_acquisition"].ToString();
                    txtReasons.Text = dt.Rows[0]["Reasons_for_necessitating_displacement"].ToString();
                    txtSectionsAct.Text = dt.Rows[0]["UnderSection_43_1_Act_JCAppointed_Administrator_vide_Notification_issued_in_GOMs_No"].ToString();
                    txtDate2.Text = dt.Rows[0]["Date_GOMs_No"].ToString();
                    if(dt.Rows[0]["Is_lands_be_acquired_under_the_provisions_of_Section40Act"].ToString() != " ")
                    {
                        radioLand.SelectedValue = dt.Rows[0]["Is_lands_be_acquired_under_the_provisions_of_Section40Act"].ToString();
                        if (radioLand.SelectedValue == "1")
                        {
                            pnlsub.Attributes["style"] = "display:block;";
                            txtSub.Text = dt.Rows[0]["UnderSubSaction_4_Of_40Act_DC_Study_Under_Sact_4ActBeExempted"].ToString();
                        }
                        else
                        {
                            pnlsub.Attributes["style"] = "display:none;";
                        }

                        if (dt.Rows[0]["UnderSubSaction_4_Of_40Act_DC_Study_Under_Sact_4ActBeExempted"].ToString() != "")
                        {
                            checkOne.Checked = true;
                        }
                        else
                        {
                            checkOne.Checked = false;
                        }
                    }
                    else
                    {
                        radioLand.ClearSelection();
                    }
                    if (!string.IsNullOrEmpty(dt.Rows[0]["LAO_InspectionReport"].ToString()))
                    {
                        hyLAO_Inspection.Visible = true;
                        hffile_LAO_Inspection.Value = dt.Rows[0]["LAO_InspectionReport"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["LAO_InspectionReport"].ToString().Trim());
                        hyLAO_Inspection.NavigateUrl = url;
                    }
                    if (!string.IsNullOrEmpty(dt.Rows[0]["Field_VerificationReport"].ToString()))
                    {
                        hyField_Verification.Visible = true;
                        hffile_Field_Verification.Value = dt.Rows[0]["Field_VerificationReport"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Field_VerificationReport"].ToString().Trim());
                        hyField_Verification.NavigateUrl = url;
                    }
                    if (!string.IsNullOrEmpty(dt.Rows[0]["SurveyorsField_VerificationReport"].ToString()))
                    {
                        hySurveyors_Field_Verification.Visible = true;
                        hffile_Surveyors_Field_Verification.Value = dt.Rows[0]["SurveyorsField_VerificationReport"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["SurveyorsField_VerificationReport"].ToString().Trim());
                        hySurveyors_Field_Verification.NavigateUrl = url;
                    }
                    if (!string.IsNullOrEmpty(dt.Rows[0]["Combined_Sketch"].ToString()))
                    {
                        hyCombined_Sketch.Visible = true;
                        hffile_Combined_Sketch.Value = dt.Rows[0]["Combined_Sketch"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Combined_Sketch"].ToString().Trim());
                        hyCombined_Sketch.NavigateUrl = url;
                    }
                    if (!string.IsNullOrEmpty(dt.Rows[0]["RSR_FLR"].ToString()))
                    {
                        hyRSRFLR.Visible = true;
                        hffile_RSRFLR.Value = dt.Rows[0]["RSR_FLR"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["RSR_FLR"].ToString().Trim());
                        hyRSRFLR.NavigateUrl = url;
                    }

                    txtothersupload.Text = dt.Rows[0]["AnyOther_Documents"].ToString();
                    if (!string.IsNullOrEmpty(dt.Rows[0]["AnyOther_DocumentsFile"].ToString()))
                    {
                        hyother.Visible = true;
                        hffile_Others.Value = dt.Rows[0]["AnyOther_DocumentsFile"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["AnyOther_DocumentsFile"].ToString().Trim());
                        hyother.NavigateUrl = url;
                    }

                    txtGazetteNo.Text = dt.Rows[0]["Gazette_No"].ToString();
                    txtPubDate2.Text = dt.Rows[0]["Date_Publication_Gazette"].ToString();
                    if (!string.IsNullOrEmpty(dt.Rows[0]["Upload_SupportingProof_Gazette"].ToString()))
                    {
                        h1fileProof1view.Visible = true;
                        txtfileProof1.Value = dt.Rows[0]["Upload_SupportingProof_Gazette"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Upload_SupportingProof_Gazette"].ToString().Trim());
                        h1fileProof1view.NavigateUrl = url;
                    }

                    if(dt.Rows[0]["Name_of_the_NewsPaper_1"].ToString() != "")
                    {
                        ddlNewsPaper1.SelectedValue = dt.Rows[0]["Name_of_the_NewsPaper_1"].ToString();
                    }
                    else
                    {
                        ddlNewsPaper1.ClearSelection();
                    }

                    txtPubDate3.Text = dt.Rows[0]["Date_Publication_Paper1"].ToString();

                    if (!string.IsNullOrEmpty(dt.Rows[0]["Upload_SupportingProof_Paper1"].ToString()))
                    {
                        h1fileProof2view.Visible = true;
                        txtfileProof2.Value = dt.Rows[0]["Upload_SupportingProof_Paper1"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Upload_SupportingProof_Paper1"].ToString().Trim());
                        h1fileProof2view.NavigateUrl = url;
                    }

                    if (dt.Rows[0]["Name_of_the_NewsPaper_2"].ToString() != "")
                    {
                        ddlNewsPaper2.SelectedValue = dt.Rows[0]["Name_of_the_NewsPaper_2"].ToString();
                    }
                    else
                    {
                        ddlNewsPaper2.ClearSelection();
                    }

                    txtPubDate4.Text = dt.Rows[0]["Date_Publication_Paper2"].ToString();

                    if (!string.IsNullOrEmpty(dt.Rows[0]["Upload_SupportingProof_Paper2"].ToString()))
                    {
                        h1fileProof3view.Visible = true;
                        txtfileProof3.Value = dt.Rows[0]["Upload_SupportingProof_Paper2"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Upload_SupportingProof_Paper2"].ToString().Trim());
                        h1fileProof3view.NavigateUrl = url;
                    }

                    if (dt.Rows[0]["Locality"].ToString() != "")
                    {
                        ddlLocality.SelectedValue = dt.Rows[0]["Locality"].ToString();
                    }
                    else
                    {
                        ddlLocality.ClearSelection();
                    }

                    txtPubDate5.Text = dt.Rows[0]["Date_Publication_Locality"].ToString();

                    if (!string.IsNullOrEmpty(dt.Rows[0]["Upload_SupportingProof_Locality"].ToString()))
                    {
                        h1fileProof4view.Visible = true;
                        txtfileProof4.Value = dt.Rows[0]["Upload_SupportingProof_Locality"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Upload_SupportingProof_Locality"].ToString().Trim());
                        h1fileProof4view.NavigateUrl = url;
                    }

                    if (dt.Rows[0]["Website_Uploaded_Onwesite_Of_Appropriate_Government"].ToString() != " ")
                    {
                        rdWebsite.SelectedValue = dt.Rows[0]["Website_Uploaded_Onwesite_Of_Appropriate_Government"].ToString();
                    }
                    else
                    {
                        rdWebsite.ClearSelection();
                    }

                    txtWebsite.Text = dt.Rows[0]["Name_ofthe_Website"].ToString();
                    txtPubDate6.Text = dt.Rows[0]["Date_Publicatin_site"].ToString();

                    if (!string.IsNullOrEmpty(dt.Rows[0]["Upload_SupportingProof_Website"].ToString()))
                    {
                        h1fileProof5view.Visible = true;
                        txtfileProof5.Value = dt.Rows[0]["Upload_SupportingProof_Website"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Upload_SupportingProof_Website"].ToString().Trim());
                        h1fileProof5view.NavigateUrl = url;
                    }

                    if (dt.Rows[0]["Affected_Areas"].ToString() != " ")
                    {
                        rdAffectedarea.SelectedValue = dt.Rows[0]["Affected_Areas"].ToString();
                    }
                    else
                    {
                        rdAffectedarea.ClearSelection();
                    }

                    txtPubManner.Text = dt.Rows[0]["Published_Manner"].ToString();
                    txtPubDate7.Text = dt.Rows[0]["Date_Publication_Published_Manner"].ToString();

                    if (!string.IsNullOrEmpty(dt.Rows[0]["Upload_SupportingProof_PublishedManner"].ToString()))
                    {
                        h1fileProof6view.Visible = true;
                        txtfileProof6.Value = dt.Rows[0]["Upload_SupportingProof_PublishedManner"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dt.Rows[0]["Upload_SupportingProof_PublishedManner"].ToString().Trim());
                        h1fileProof6view.NavigateUrl = url;
                    }

                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        #endregion

        protected void ddlRSRSurveyNo_SelectedIndexChanged1(object sender, EventArgs e)
        {
            try
            {
                if (ddlDistrict.SelectedValue.ToString() != "" && ddlMandal.SelectedValue.ToString() != "" && ddlVillage.SelectedValue.ToString() != "" && ddlRSRSurveyNo.SelectedValue.ToString() != "00")
                {
                    divdetails.Visible = true;
                    BindAgricultureData();
                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public void BindRSRSurvey()
        {
            SurveyNoDetails snd = new SurveyNoDetails();
            try
            {



                List<ListItem> surveylist = new List<ListItem>();
                if (ddlDistrict.SelectedValue.ToString() != "" && ddlMandal.SelectedValue.ToString() != "" && ddlVillage.SelectedValue.ToString() != "")
                {
                    List<string> lstsurvey = snd.PopulateSurveyNumber(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString());
                    if (lstsurvey != null && lstsurvey.Count > 0)
                    {
                        for (int i = 0; i < lstsurvey.Count; i++)
                        {
                            ListItem li = new ListItem();
                            li.Value = lstsurvey[i].ToString();
                            li.Text = lstsurvey[i].ToString();
                            surveylist.Add(li);

                        }
                        DataTable dt = snd.ToDataTable(surveylist);
                        ddlRSRSurveyNo.Items.Clear();
                        if (dt.Rows.Count > 0)
                        {
                            ddlRSRSurveyNo.DataSource = dt;
                            ddlRSRSurveyNo.DataTextField = "Text";
                            ddlRSRSurveyNo.DataValueField = "Value";
                            ddlRSRSurveyNo.DataBind();
                        }
                    }
                    else
                    {
                        //We are unbale to fetch the details form Webland
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','We are unbale to fetch the details from Webland','error');", true);
                    }
                    ddlRSRSurveyNo.Items.Insert(0, new ListItem("Select", "00"));
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlVillage_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindRSRSurvey();

        }

        protected void ddlRSRSurveyNo_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        #region " Agriculture "

        private void BindAgricultureData()
        {
            try
            {
                SurveyNoDetails snd = new SurveyNoDetails();
                List<APRR.SurveyService.pahani> lstphani = snd.PopulateSurveyDetails(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlRSRSurveyNo.SelectedValue.ToString());

                if (lstphani.Count > 0)
                {
                    //DataTable ssdt=  snd.ToDataTable(lstphani);
                    DataTable dtAG = new DataTable();
                    dtAG.Columns.AddRange(new DataColumn[24] {new DataColumn("SNo"),

                    new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                    new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                    new DataColumn("LandClassificationID"),new DataColumn("ClasificationLand"),
                    new DataColumn("LandTypeID"),new DataColumn("LandType"),
                    new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                    new DataColumn("Mobile_Number"),new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                    new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                    new DataColumn("South"),new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count")
                }); //


                    foreach (APRR.SurveyService.pahani ls in lstphani)
                    {

                        dtAG.Rows.Add(ls.pSerialNo, ls.pBase_Survey_No, ls.pTotal_Extent, ls.pSurvey_no, ls.pAyakat_Extent, ls.pLand_Nature, ls.pLand_Nature,
                            ls.pLand_Classification, ls.pLand_Classification, ls.pKhata_Number, ls.AadharNo, ls.pPattadar_Name, ls.pPattadar_Father_Name, "",
                            ls.pOccupant_Extent, "Full", "", "", "", "", "");
                    }

                    //dtAG.Rows.Add("1", "12-87/A", "1", "Test", "0.5", "1", "Residential", "1", "Dry", "1389", "987456213548", "Test Name", "Test Father", "9874563215", "2", "Full", "1", "East", "West",
                    //    "North", "South"); //
                    //dtAG.Rows.Add("2", "12-87/B2", "2", "Test", "2", "2", "Commercial", "2", "Wet Land", "1520", "655855555555", "Test Name", "Test Father", "8547512586", "2", "Full", "1", "East 1", "West1",
                    //    "North1", "South1");

                    if (dtAG.Rows.Count > 0)
                    {
                        ViewState["AG"] = dtAG;
                        gvAGData.DataSource = dtAG;
                        gvAGData.DataBind();
                    }
                    else
                    {
                        gvAGData.DataSource = dtAG;
                        gvAGData.DataBind();
                        gvAGData.UseAccessibleHeader = true;
                        gvAGData.HeaderRow.TableSection = TableRowSection.TableHeader;
                        gvAGData.FooterRow.TableSection = TableRowSection.TableFooter;
                    }
                }


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnAddF_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as LinkButton).NamingContainer as GridViewRow;

                DataTable dtAGFooter = new DataTable();

                TextBox txtRSRSurveyNo = (TextBox)item.FindControl("txtRSRSurveyNo");
                TextBox txtRSRExtent = (TextBox)item.FindControl("txtRSRExtent");
                TextBox txtRSRSubDivision = (TextBox)item.FindControl("txtRSRSubDivision");
                TextBox txtRSRSubDivExtent = (TextBox)item.FindControl("txtRSRSubDivExtent");
                //TextBox txtLandClassification = (TextBox)item.FindControl("txtLandClassification");
                DropDownList ddlLandClassificationF = (DropDownList)item.FindControl("ddlLandClassificationF");
                DropDownList ddlLandTypeF = (DropDownList)item.FindControl("ddlLandTypeF");

                TextBox txtKhathaNo = (TextBox)item.FindControl("txtKhathaNo");
                TextBox txtAadharNo = (TextBox)item.FindControl("txtAadharNo");
                TextBox txtPattadharName = (TextBox)item.FindControl("txtPattadharName");
                TextBox txtFatherName = (TextBox)item.FindControl("txtFatherName");
                TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                TextBox txtPhoneNo = (TextBox)item.FindControl("txtPhoneNo");
                RadioButton rbtnFullF = (RadioButton)item.FindControl("rbtnFullF");
                RadioButton rbtnPartF = (RadioButton)item.FindControl("rbtnPartF");
                string FullPart = "";
                if (rbtnFullF.Checked)
                {
                    FullPart = "Full";
                }
                else if (true)
                {
                    FullPart = "Part";
                }

                TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                TextBox txtEast = (TextBox)item.FindControl("txtEast");
                TextBox txtWest = (TextBox)item.FindControl("txtWest");
                TextBox txtNorth = (TextBox)item.FindControl("txtNorth");
                TextBox txtSouth = (TextBox)item.FindControl("txtSouth");

                DropDownList ddlMandalF = (DropDownList)item.FindControl("ddlMandalF");
                DropDownList ddlVillageF = (DropDownList)item.FindControl("ddlVillageF");

                //DropDownList ddlTypeF = (DropDownList)item.FindControl("ddlTypeF");
                //DropDownList ddlSubTypeF = (DropDownList)item.FindControl("ddlSubTypeF");
                TextBox txtTreesCount = (TextBox)item.FindControl("txtTreesCount");
                TextBox txtCount = (TextBox)item.FindControl("txtCount");

                if (ViewState["AGbody"] != null)
                {
                    dtAGFooter = ViewState["AGbody"] as DataTable;

                    DataTable dt = (DataTable)ViewState["AGbody"];
                    bool itemExists = false;
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        //for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                        //{

                        //    //if (dt.Rows[intdex]["AadharNo"].ToString().Trim().ToUpper() == txtAadharNo.Text.Trim().ToUpper()
                        //    //   && dt.Rows[intdex]["RSR_SubDivision"].ToString().Trim().ToUpper() == txtRSRSubDivision.Text.Trim().ToUpper()
                        //    //   && dt.Rows[intdex]["VillageID"].ToString().Trim().ToUpper() == ddlVillageF.SelectedValue.Trim().ToUpper()
                        //    //  )
                        //    if (dt.Rows[intdex]["RSR_SubDivision"].ToString().Trim().ToUpper() == txtRSRSubDivision.Text.Trim().ToUpper()
                        //      && dt.Rows[intdex]["VillageID"].ToString().Trim().ToUpper() == ddlVillageF.SelectedValue.Trim().ToUpper()
                        //     )
                        //    {
                        //        itemExists = true;
                        //        break;
                        //    }
                        //}
                    }

                    if (itemExists)
                    {
                        //string script1 = "alert('RSR Survey No, RSR Sub Division, Name of the Pattadhar,Pattadhar Extent(Acres:Cents) Details Already Exists');";
                        string script1 = "alert('Entered Details already added');";
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "ServerControlScript", script1, true);

                        txtRSRSurveyNo.Focus();
                    }
                    else
                    {
                        DataTable edt = new DataTable();
                        edt.Columns.AddRange(new DataColumn[29] {

                            new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                            new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                            new DataColumn("ClasificationLand"),new DataColumn("Description"),
                            new DataColumn("LandTypeID"),new DataColumn("LandType"),
                            new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                            new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                            new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                            new DataColumn("South"),new DataColumn("Mobile_Number"),
                            new DataColumn("DistID"),new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("MandalName"),new DataColumn("VillageName"),
                            new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"), new DataColumn("Structure_Count"),
                            new DataColumn("Webland_Flag")

                            });
                        foreach (DataRow edr in dtAGFooter.Rows)
                        {
                            edt.Rows.Add(edr["RSR_SurveyNo"], edr["RSR_TotalExtent"], edr["RSR_SubDivision"], edr["RSR_SubDivisionExtent"], edr["ClasificationLand"]
                                , edr["Description"], edr["LandTypeID"], edr["LandType"], edr["KhataNo"], edr["AadharNo"], edr["NameOfPattadhar"], edr["Father_HusbandName"]
                                , edr["PattadharExtent"], edr["ExtentSelection"], edr["AreaunderRequisition"], edr["East"], edr["West"], edr["North"], edr["South"]
                                , edr["Mobile_Number"], edr["DistID"], edr["MandalID"], edr["VillageID"], edr["MandalName"], edr["VillageName"],
                                edr["Structure_Type"], edr["Structure_Sub_Type"], edr["Structure_Count"], edr["Webland_Flag"]
                                );
                        }



                        string Type = "", SubType = "";


                        edt.Rows.Add(txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                        ddlLandClassificationF.SelectedItem.Text, ddlLandClassificationF.SelectedItem.Text,
                        ddlLandTypeF.SelectedItem.Text, ddlLandTypeF.SelectedItem.Text,
                        txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                        txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                        txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                        ddlDistrict.SelectedItem.Value, ddlMandalF.SelectedItem.Value,
                        ddlVillageF.SelectedItem.Value, ddlMandalF.SelectedItem.Text, ddlVillageF.SelectedItem.Text,
                        txtTreesCount.Text, SubType, txtCount.Text, "N"
                        );
                        ViewState["AGbody"] = edt;

                        gvAGFinal.DataSource = edt;
                        gvAGFinal.DataBind();
                    }


                }
                else
                {
                    dtAGFooter.Columns.AddRange(new DataColumn[29] {

                    new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                    new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                    new DataColumn("ClasificationLand"),new DataColumn("Description"),
                    new DataColumn("LandTypeID"),new DataColumn("LandType"),
                    new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                    new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                    new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                    new DataColumn("South"),new DataColumn("Mobile_Number"),
                    new DataColumn("DistID"),new DataColumn("MandalID"),new DataColumn("VillageID"),
                    new DataColumn("MandalName"),new DataColumn("VillageName"),
                    new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),
                    new DataColumn("Structure_Count"), new DataColumn("Webland_Flag")
                    }); //
                    string Type = "", SubType = "";


                    dtAGFooter.Rows.Add(txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                    ddlLandClassificationF.SelectedItem.Text, ddlLandClassificationF.SelectedItem.Text,
                    ddlLandTypeF.SelectedItem.Text, ddlLandTypeF.SelectedItem.Text,
                    txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                    txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                    txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                    ddlDistrict.SelectedItem.Value, ddlMandalF.SelectedItem.Value, ddlVillageF.SelectedItem.Value,
                    ddlMandalF.SelectedItem.Text, ddlVillageF.SelectedItem.Text,
                    txtTreesCount.Text, SubType, txtCount.Text, "N"
                    );
                    ViewState["AGbody"] = dtAGFooter;

                    gvAGFinal.DataSource = dtAGFooter;
                    gvAGFinal.DataBind();

                }

                txtRSRSurveyNo.Text = ""; txtRSRExtent.Text = ""; txtRSRSubDivision.Text = ""; txtRSRSubDivExtent.Text = "";
                ddlLandClassificationF.ClearSelection(); txtKhathaNo.Text = ""; txtAadharNo.Text = ""; txtPattadharName.Text = "";
                txtFatherName.Text = ""; txtPhoneNo.Text = ""; txtPattadharExtent.Text = ""; rbtnFullF.Checked = false;
                rbtnPartF.Checked = false; txtAreaunderRequisition.Text = ""; txtEast.Text = ""; txtWest.Text = "";
                txtNorth.Text = ""; txtSouth.Text = "";
                ddlLandTypeF.ClearSelection();
                ddlMandalF.ClearSelection(); ddlVillageF.Items.Clear();
                txtTreesCount.Text = ""; txtCount.Text = "";

                txtAGLandArea.Text = TotAreaUnderRequisition.ToString();
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnAddBody_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as Button).NamingContainer as GridViewRow;

                DataTable dtAGbody = new DataTable();

                TextBox txtRSRSurveyNo = (TextBox)item.FindControl("txtRSRSurveyNo");
                TextBox txtRSRExtent = (TextBox)item.FindControl("txtRSRExtent");
                TextBox txtRSRSubDivision = (TextBox)item.FindControl("txtRSRSubDivision");
                TextBox txtRSRSubDivExtent = (TextBox)item.FindControl("txtRSRSubDivExtent");
                //TextBox txtLandClassification = (TextBox)item.FindControl("txtLandClassification");

                //DropDownList ddlLandClassification = (DropDownList)item.FindControl("ddlLandClassification");
                //DropDownList ddlLandType = (DropDownList)item.FindControl("ddlLandType");

                TextBox ddlLandClassification = (TextBox)item.FindControl("ddlLandClassification");
                TextBox ddlLandType = (TextBox)item.FindControl("ddlLandType");

                TextBox txtKhathaNo = (TextBox)item.FindControl("txtKhathaNo");
                TextBox txtAadharNo = (TextBox)item.FindControl("txtAadharNo");
                TextBox txtPattadharName = (TextBox)item.FindControl("txtPattadharName");
                TextBox txtFatherName = (TextBox)item.FindControl("txtFatherName");
                TextBox txtPhoneNo = (TextBox)item.FindControl("txtPhoneNo");
                TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                //  TextBox txtExtentSelection = (TextBox)item.FindControl("txtExtentSelection");
                RadioButton rbtnFull = (RadioButton)item.FindControl("rbtnFull");
                RadioButton rbtnPart = (RadioButton)item.FindControl("rbtnPart");
                HiddenField hdnAreaunderRequisition = (HiddenField)item.FindControl("hdnAreaunderRequisition");



                TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");

                TextBox txtEast = (TextBox)item.FindControl("txtEast");
                TextBox txtWest = (TextBox)item.FindControl("txtWest");
                TextBox txtNorth = (TextBox)item.FindControl("txtNorth");
                TextBox txtSouth = (TextBox)item.FindControl("txtSouth");

                DropDownList ddlMandalGrd = (DropDownList)item.FindControl("ddlMandalGrd");
                DropDownList ddlVillageGrd = (DropDownList)item.FindControl("ddlVillageGrd");

                //DropDownList ddlType = (DropDownList)item.FindControl("ddlType");
                //DropDownList ddlSubType = (DropDownList)item.FindControl("ddlSubType");
                TextBox txtTreesCount = (TextBox)item.FindControl("txtTreesCount");
                TextBox txtCount = (TextBox)item.FindControl("txtCount");

                string FullPart = "";
                string areaUnderAcquisition = "";
                if (rbtnFull.Checked)
                {
                    FullPart = "Full";
                    areaUnderAcquisition = txtPattadharExtent.Text;
                }
                else if (rbtnPart.Checked)
                {
                    FullPart = "Part";
                    areaUnderAcquisition = txtAreaunderRequisition.Text;//txtAreaunderRequisition.Text;// hdnAreaunderRequisition.Value;
                }

                #region " Validations "
                bool validationflag = false;

                if (ddlDistrict.SelectedIndex == 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select District');", true);
                    ddlDistrict.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlMandalGrd.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Mandal / Municipality / Municipal Corporation');", true);
                    ddlMandalGrd.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlVillageGrd.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Village');", true);
                    ddlVillageGrd.Focus();
                    validationflag = true;
                    return;
                }

                if (string.IsNullOrEmpty(txtRSRSurveyNo.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter RSR Survey No');", true);
                    txtRSRSurveyNo.Focus();
                    validationflag = true;
                    return;
                }
                else if (!string.IsNullOrEmpty(txtRSRSurveyNo.Text.Trim()))
                {
                    char[] SpecialChars = "`~!@#$%^&*()_+-=[{]}".ToCharArray();
                    string txtValue = txtRSRSurveyNo.Text;
                    char[] firstcharofProjectName = txtValue.Substring(0, 1).ToCharArray();
                    int indexof = firstcharofProjectName[0].ToString().IndexOfAny(SpecialChars);
                    if (indexof != -1)
                    {
                        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertCode", "alert('RSR Survey No First Character Should not allow Special Characters')", true);
                        txtRSRSurveyNo.Focus();
                        validationflag = true;
                        return;
                    }
                }
                if (string.IsNullOrEmpty(txtRSRExtent.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter RSR Total Extent in Acres');", true);
                    txtRSRExtent.Focus();
                    validationflag = true;
                    return;
                }

                if (string.IsNullOrEmpty(txtRSRSubDivision.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter RSR Sub Division');", true);
                    txtRSRSubDivision.Focus();
                    validationflag = true;
                    return;
                }

                if (string.IsNullOrEmpty(txtRSRSubDivExtent.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter RSR Sub Division Extent(acres)');", true);
                    txtRSRSubDivExtent.Focus();
                    validationflag = true;
                    return;
                }

                //if (ddlLandClassification.SelectedIndex == 0)
                if (string.IsNullOrEmpty(ddlLandClassification.Text))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Classification of Land');", true);
                    ddlLandClassification.Focus();
                    validationflag = true;
                    return;
                }
                //if (ddlLandType.SelectedIndex == 0)
                if (string.IsNullOrEmpty(ddlLandType.Text))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Land type');", true);
                    ddlLandType.Focus();
                    validationflag = true;
                    return;
                }
                //if (string.IsNullOrEmpty(txtKhathaNo.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Khata No');", true);
                //    txtKhathaNo.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtAadharNo.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Aadhaar No');", true);
                //    txtAadharNo.Focus();
                //    validationflag = true;
                //    return;
                //}
                if (!string.IsNullOrEmpty(txtAadharNo.Text.Trim()))
                {
                    if (txtAadharNo.Text.Length < 12)
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter valid Aadhaar No');", true);
                        txtAadharNo.Focus();
                        validationflag = true;
                        return;
                    }
                    else if (txtAadharNo.Text.Trim() == "000000000000" || txtAadharNo.Text.Trim() == "111111111111" ||
                               txtAadharNo.Text.Trim() == "222222222222" || txtAadharNo.Text.Trim() == "333333333333" ||
                               txtAadharNo.Text.Trim() == "444444444444" || txtAadharNo.Text.Trim() == "555555555555" ||
                               txtAadharNo.Text.Trim() == "666666666666" || txtAadharNo.Text.Trim() == "777777777777" ||
                               txtAadharNo.Text.Trim() == "888888888888" || txtAadharNo.Text.Trim() == "999999999999")
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter valid Aadhaar No');", true);
                        txtAadharNo.Focus();
                        validationflag = true;
                        return;
                    }

                }

                if (string.IsNullOrEmpty(txtPattadharName.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Name of the Land Owner');", true);
                    txtPattadharName.Focus();
                    validationflag = true;
                    return;
                }
                else if (!string.IsNullOrEmpty(txtPattadharName.Text.Trim()))
                {
                    char[] SpecialChars = "`~!@#$%^&*()_+-=[{]}.".ToCharArray();
                    string txtValue = txtPattadharName.Text;
                    char[] firstcharofProjectName = txtValue.Substring(0, 1).ToCharArray();
                    int indexof = firstcharofProjectName[0].ToString().IndexOfAny(SpecialChars);
                    if (indexof != -1)
                    {
                        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertCode", "alert('Name of the Land Owner First Character Should not allow Special Characters')", true);
                        txtPattadharName.Focus();
                        validationflag = true;
                        return;
                    }
                }
                if (string.IsNullOrEmpty(txtFatherName.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Father/Husband Name');", true);
                    txtFatherName.Focus();
                    validationflag = true;
                    return;
                }
                else if (!string.IsNullOrEmpty(txtFatherName.Text.Trim()))
                {
                    char[] SpecialChars = "`~!@#$%^&*()_+-=[{]}.".ToCharArray();
                    string txtValue = txtFatherName.Text;
                    char[] firstcharofProjectName = txtValue.Substring(0, 1).ToCharArray();
                    int indexof = firstcharofProjectName[0].ToString().IndexOfAny(SpecialChars);
                    if (indexof != -1)
                    {
                        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertCode", "alert('Father/Husband Name First Character Should not allow Special Characters')", true);
                        txtFatherName.Focus();
                        validationflag = true;
                        return;
                    }

                    if (firstcharofProjectName[0].ToString().Trim() == "0")
                    {
                        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertCode", "alert('Please enter Father/Husband Name')", true);
                        txtFatherName.Focus();
                        validationflag = true;
                        return;
                    }

                }

                //if (string.IsNullOrEmpty(txtPhoneNo.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Phone No');", true);
                //    txtPhoneNo.Focus();
                //    validationflag = true;
                //    return;
                //}
                if (!string.IsNullOrEmpty(txtPhoneNo.Text.Trim()))
                {
                    if (txtPhoneNo.Text.Length < 10)
                    {
                        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertCode", "alert('Please enter valid Phone No')", true);
                        txtPhoneNo.Focus();
                        validationflag = true;
                        return;
                    }
                    string firstchar = txtPhoneNo.Text.Substring(0, 1);
                    if (!(firstchar.Trim() == "6" || firstchar.Trim() == "7" || firstchar.Trim() == "8" || firstchar.Trim() == "9"))
                    {
                        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertCode", "alert('Phone No should starts with 6 or 7 or 8 or 9 only')", true);
                        txtPhoneNo.Focus();
                        validationflag = true;
                        return;
                    }

                }


                if (string.IsNullOrEmpty(txtPattadharExtent.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Enter Owner Extent in Acres');", true);
                    txtPattadharExtent.Focus();
                    validationflag = true;
                    return;
                }

                if (rbtnFull.Checked == false && rbtnPart.Checked == false)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Select Extent Selection');", true);
                    //txtPattadharExtent.Focus();
                    validationflag = true;
                    return;
                }

                if (string.IsNullOrEmpty(txtAreaunderRequisition.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Enter Area under requisition(in Acres)');", true);
                    txtAreaunderRequisition.Focus();
                    validationflag = true;
                    return;
                }
                else if (!string.IsNullOrEmpty(txtAreaunderRequisition.Text.Trim()))
                {
                    string value = txtAreaunderRequisition.Text.Trim();
                    decimal number;
                    if (Decimal.TryParse(value, out number))
                    {

                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Enter valid Area under requisition(in Acres)');", true);
                        txtAreaunderRequisition.Focus();
                        validationflag = true;
                        return;
                    }
                }
                //Decimal.TryParse(value, out number)

                if (string.IsNullOrEmpty(txtNorth.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter North');", true);
                    txtNorth.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtEast.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter East');", true);
                    txtEast.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtWest.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter West');", true);
                    txtWest.Focus();
                    validationflag = true;
                    return;
                }

                if (string.IsNullOrEmpty(txtSouth.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter South');", true);
                    txtSouth.Focus();
                    validationflag = true;
                    return;
                }

                //if (ddlType.SelectedIndex == 0)
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Type');", true);
                //    ddlType.Focus();
                //    validationflag = true;
                //    return;
                //}

                //if (ddlSubType.SelectedIndex == 0)
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Sub Type');", true);
                //    ddlSubType.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtCount.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Count');", true);
                //    txtCount.Focus();
                //    validationflag = true;
                //    return;
                //}

                #endregion

                if (validationflag == false)
                {
                    bool chkcode = false;

                    if (ViewState["AGbody"] != null)
                    {
                        dtAGbody = ViewState["AGbody"] as DataTable;

                        DataTable dt = (DataTable)ViewState["AGbody"];
                        bool itemExists = false;
                        if (dt != null && dt.Rows.Count > 0)
                        {
                            //for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                            //{

                            //    //if (dt.Rows[intdex]["AadharNo"].ToString().Trim().ToUpper() == txtAadharNo.Text.Trim().ToUpper()
                            //    //       && dt.Rows[intdex]["RSR_SubDivision"].ToString().Trim().ToUpper() == txtRSRSubDivision.Text.Trim().ToUpper()
                            //    //       && dt.Rows[intdex]["VillageID"].ToString().Trim().ToUpper() == ddlVillageGrd.SelectedValue.Trim().ToUpper()
                            //    //   )
                            //    if (dt.Rows[intdex]["RSR_SubDivision"].ToString().Trim().ToUpper() == txtRSRSubDivision.Text.Trim().ToUpper()
                            //       && dt.Rows[intdex]["VillageID"].ToString().Trim().ToUpper() == ddlVillageGrd.SelectedValue.Trim().ToUpper()
                            //   )
                            //    {
                            //        itemExists = true;
                            //        break;
                            //    }
                            //}

                            foreach (DataRow rowitem in dtAGbody.Rows)
                            {
                                  if (!string.IsNullOrEmpty(rowitem["AadharNo"].ToString()) && !string.IsNullOrEmpty(txtAadharNo.Text.Trim()) &&
                                    rowitem["AadharNo"].ToString() == txtAadharNo.Text.Trim() &&
                                    !string.IsNullOrEmpty(rowitem["RSR_SubDivision"].ToString()) && !string.IsNullOrEmpty(txtRSRSubDivision.Text.Trim()) &&
                                    rowitem["RSR_SubDivision"].ToString() == txtRSRSubDivision.Text.Trim() &&
                                    !string.IsNullOrEmpty(rowitem["VillageID"].ToString()) && !string.IsNullOrEmpty(ddlVillageGrd.SelectedValue.Trim()) &&
                                    rowitem["VillageID"].ToString() == ddlVillageGrd.SelectedValue.Trim()
                                    )
                                {
                                    chkcode = false;
                                    break;
                                }
                            }
                        }

                        if (itemExists)
                        {
                            //string script1 = "alert('RSR Survey No, RSR Sub Division, Name of the Pattadhar,Pattadhar Extent(Acres:Cents) Details Already Exists');";
                            string script1 = "alert('Entered Details already added');";
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "ServerControlScript", script1, true);

                            txtRSRSurveyNo.Focus();
                        }
                        else if (chkcode)
                        {

                            ScriptManager.RegisterStartupScript(this, this.GetType(), "Script", "alert('A Record already exists with the given aadhar number');", true);  //aadhar Validation   
                            return;
                        }

                        else
                        {
                            DataTable edt = new DataTable();
                            edt.Columns.AddRange(new DataColumn[29] {

                            new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                            new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                            new DataColumn("ClasificationLand"),new DataColumn("Description"),
                            new DataColumn("LandTypeID"),new DataColumn("LandType"),
                            new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                            new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                            new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                            new DataColumn("South"),new DataColumn("Mobile_Number"),
                            new DataColumn("DistID"),new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("MandalName"),new DataColumn("VillageName"),
                            new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"), new DataColumn("Structure_Count"),
                            new DataColumn("Webland_Flag")

                            });
                            foreach (DataRow edr in dtAGbody.Rows)
                            {
                                edt.Rows.Add(edr["RSR_SurveyNo"], edr["RSR_TotalExtent"], edr["RSR_SubDivision"], edr["RSR_SubDivisionExtent"], edr["ClasificationLand"]
                                    , edr["Description"], edr["LandTypeID"], edr["LandType"], edr["KhataNo"], edr["AadharNo"], edr["NameOfPattadhar"], edr["Father_HusbandName"]
                                    , edr["PattadharExtent"], edr["ExtentSelection"], edr["AreaunderRequisition"], edr["East"], edr["West"], edr["North"], edr["South"]
                                    , edr["Mobile_Number"], edr["DistID"], edr["MandalID"], edr["VillageID"], edr["MandalName"], edr["VillageName"],
                                    edr["Structure_Type"], edr["Structure_Sub_Type"], edr["Structure_Count"], edr["Webland_Flag"]
                                    );
                            }
                            string Type = "", SubType = "";

                            edt.Rows.Add(txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                            //ddlLandClassification.SelectedItem.Text, ddlLandClassification.SelectedItem.Text,
                            //ddlLandType.SelectedItem.Text, ddlLandType.SelectedItem.Text,
                            ddlLandClassification.Text, ddlLandClassification.Text,
                            ddlLandType.Text, ddlLandType.Text,
                            txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                            txtPattadharExtent.Text, FullPart.Trim(), areaUnderAcquisition,
                            txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                            ddlDistrict.SelectedItem.Value, ddlMandalGrd.SelectedItem.Value, ddlVillageGrd.SelectedItem.Value,
                            ddlMandalGrd.SelectedItem.Text, ddlVillageGrd.SelectedItem.Text,
                            txtTreesCount.Text, SubType, txtCount.Text, "Y"

                            );
                            ViewState["AGbody"] = edt;

                            gvAGFinal.DataSource = edt;
                            gvAGFinal.DataBind();
                        }

                    }
                    else
                    {
                        dtAGbody.Columns.AddRange(new DataColumn[29] {

                            new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                            new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                            new DataColumn("ClasificationLand"),new DataColumn("Description"),
                            new DataColumn("LandTypeID"),new DataColumn("LandType"),
                            new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                            new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                            new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                            new DataColumn("South"),new DataColumn("Mobile_Number"),
                            new DataColumn("DistID"),new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("MandalName"),new DataColumn("VillageName"),
                            new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"), new DataColumn("Structure_Count"),
                            new DataColumn("Webland_Flag")
                        }); //


                        string Type = "", SubType = "";


                        dtAGbody.Rows.Add(txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                                   //ddlLandClassification.SelectedItem.Text, ddlLandClassification.SelectedItem.Text,
                                   //ddlLandType.SelectedItem.Text, ddlLandType.SelectedItem.Text,
                                   ddlLandClassification.Text, ddlLandClassification.Text,
                                   ddlLandType.Text, ddlLandType.Text,
                                   txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                                    txtPattadharExtent.Text, FullPart.Trim(), areaUnderAcquisition, txtEast.Text,
                                   txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                                   ddlDistrict.SelectedItem.Value, ddlMandalGrd.SelectedItem.Value, ddlVillageGrd.SelectedItem.Value,
                                   ddlMandalGrd.SelectedItem.Text, ddlVillageGrd.SelectedItem.Text,
                                   txtTreesCount.Text, SubType, txtCount.Text, "Y"
                                   );

                        ViewState["AGbody"] = dtAGbody;
                        gvAGFinal.DataSource = dtAGbody;
                        gvAGFinal.DataBind();


                    }

                }
                txtAGLandArea.Text = TotAreaUnderRequisition.ToString();
                //BindAGFinalData(dtAGbody);
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }





        protected void gvAGData_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();


                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    //RepeaterItem item = e.Item;

                    RadioButton rbtnFull = e.Row.FindControl("rbtnFull") as RadioButton;
                    RadioButton rbtnPart = e.Row.FindControl("rbtnPart") as RadioButton;

                    //DropDownList ddlLandClassification = e.Row.FindControl("ddlLandClassification") as DropDownList;
                    TextBox ddlLandClassification = e.Row.FindControl("ddlLandClassification") as TextBox;
                    Label lblLandClassificationID = e.Row.FindControl("lblLandClassificationID") as Label;

                    //DropDownList ddlLandType = e.Row.FindControl("ddlLandType") as DropDownList;
                    TextBox ddlLandType = e.Row.FindControl("ddlLandType") as TextBox;
                    Label lblLandTypeID = e.Row.FindControl("lblLandTypeID") as Label;
                    HiddenField hdnAreaunderRequisition = e.Row.FindControl("hdnAreaunderRequisition") as HiddenField;

                    Label lblExtentSelection = e.Row.FindControl("lblExtentSelection") as Label;
                    //rlist.ClearSelection();
                    //rlist.SelectedValue = lblExtentSelection.Text.Trim();
                    //TextBox txtRSRSubDivExtent = e.Row.FindControl("txtRSRSubDivExtent") as TextBox;
                    TextBox txtPattadharExtent = e.Row.FindControl("txtPattadharExtent") as TextBox;
                    TextBox txtAreaunderRequisition = e.Row.FindControl("txtAreaunderRequisition") as TextBox;


                    if (lblExtentSelection.Text.Trim().ToUpper() == "FULL")
                    {
                        rbtnFull.Checked = true;
                        txtAreaunderRequisition.Text = txtPattadharExtent.Text;
                        txtAreaunderRequisition.ReadOnly = true;
                    }
                    else if (lblExtentSelection.Text.Trim().ToUpper() == "PART")
                    {
                        rbtnPart.Checked = true;
                        txtAreaunderRequisition.ReadOnly = false;
                        hdnAreaunderRequisition.Value = txtAreaunderRequisition.Text;

                    }


                    DataTable dtLand = new DataTable();


                    #region "Classification Of Land  "

                    ddlLandClassification.Text = lblLandClassificationID.Text.Trim();



                    #endregion

                    #region " Land Type "

                    ddlLandType.Text = lblLandTypeID.Text.Trim();



                    #endregion

                    DataTable dtType = new DataTable();
                    DataTable dtSubType = new DataTable();
                    #region " Type  "


                    #endregion

                    #region " Sub Type "

                    #endregion

                    DropDownList ddlMandalGrd = e.Row.FindControl("ddlMandalGrd") as DropDownList;
                    DropDownList ddlVillageGrd = e.Row.FindControl("ddlVillageGrd") as DropDownList;
                    UsersBAL objUbal = new UsersBAL();

                    DataTable dtMandal = new DataTable();


                    dtMandal.Columns.AddRange(new DataColumn[2] { new DataColumn("MandalID"), new DataColumn("MandalName") }); //
                    dtMandal.Rows.Add(ddlMandal.SelectedItem.Value, ddlMandal.SelectedItem.Text);

                    ddlMandalGrd.DataSource = dtMandal;
                    ddlMandalGrd.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandalGrd.DataValueField = "MandalID";
                    ddlMandalGrd.DataBind();

                    DataTable dtvill = new DataTable();

                    dtvill.Columns.AddRange(new DataColumn[2] { new DataColumn("VillageID"), new DataColumn("VillageName") }); //
                    dtvill.Rows.Add(ddlVillage.SelectedItem.Value, ddlVillage.SelectedItem.Text);

                    ddlVillageGrd.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillageGrd.DataTextField = "VillageName";
                    ddlVillageGrd.DataValueField = "VillageID";
                    ddlVillageGrd.DataBind();




                }
                if (e.Row.RowType == DataControlRowType.Footer)
                {
                    DropDownList ddlLandClassificationF = e.Row.FindControl("ddlLandClassificationF") as DropDownList;
                    DropDownList ddlLandTypeF = e.Row.FindControl("ddlLandTypeF") as DropDownList;

                    DropDownList ddlMandalF = e.Row.FindControl("ddlMandalF") as DropDownList;
                    DropDownList ddlVillageF = e.Row.FindControl("ddlVillageF") as DropDownList;

                    //DropDownList ddlType = e.Row.FindControl("ddlTypeF") as DropDownList;
                    //DropDownList ddlSubType = e.Row.FindControl("ddlSubTypeF") as DropDownList;


                    #region "Classification Of Land  "
                    DataTable dtLand = new DataTable();
                    dtLand = objbal.GetNonAGClassificationOfLand();
                    ddlLandClassificationF.Items.Clear();
                    if (dtLand.Rows.Count > 0)
                    {
                        ddlLandClassificationF.DataSource = dtLand;
                        ddlLandClassificationF.DataTextField = "TeluguDescription"; //ID,Description,TeluguDescription
                        ddlLandClassificationF.DataValueField = "TeluguDescription";
                        ddlLandClassificationF.DataBind();
                    }
                    ddlLandClassificationF.Items.Insert(0, new ListItem("Select", ""));


                    #endregion

                    #region " Land Type "
                    DataTable dtLandType = new DataTable();
                    dtLandType = objbal.GetAGLandType();
                    ddlLandTypeF.Items.Clear();
                    if (dtLandType.Rows.Count > 0)
                    {
                        ddlLandTypeF.DataSource = dtLandType;
                        ddlLandTypeF.DataTextField = "LandTypeNameTelugu"; //LandTypeId,LandTypeName,LandTypeNameTelugu
                        ddlLandTypeF.DataValueField = "LandTypeNameTelugu";
                        ddlLandTypeF.DataBind();
                    }
                    ddlLandTypeF.Items.Insert(0, new ListItem("Select", ""));


                    #endregion

                    UsersBAL objUbal = new UsersBAL();

                    #region " Mandal "
                    DataTable dtMandal = new DataTable();
                    dtMandal = objUbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                    ddlMandalF.Items.Clear();
                    if (dtMandal.Rows.Count > 0)
                    {
                        ddlMandalF.DataSource = dtMandal;
                        ddlMandalF.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                        ddlMandalF.DataValueField = "MandalID";
                        ddlMandalF.DataBind();
                    }
                    ddlMandalF.Items.Insert(0, new ListItem("Select", ""));


                    #endregion







                }

            }
            catch (Exception ex)
            {

                throw ex;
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

        protected void DeleteDetails(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["AGbody"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["AGbody"] = dt;
                gvAGFinal.DataSource = dt;
                gvAGFinal.DataBind();
                //gvAGFinal.Visible = true;
                //if (dt.Rows.Count==0)
                //{
                //    gvAGFinal.Visible = false;
                //}

                //BindAGFinalData();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        decimal TotAreaUnderRequisition = 0;
        protected void gvAGFinal_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblExtentSelection = e.Row.FindControl("lblExtentSelection") as Label;

                    Label lblAreaunderRequisition = e.Row.FindControl("lblAreaunderRequisition") as Label;
                    if (lblExtentSelection.Text.Trim().ToUpper() == "F")
                    {
                        lblExtentSelection.Text = "Full";

                    }
                    else if (lblExtentSelection.Text.Trim().ToUpper() == "P")
                    {
                        lblExtentSelection.Text = "Part";



                    }


                    TotAreaUnderRequisition += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "AreaUnderRequisition"));
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        protected void ddlMandalF_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                DropDownList ddlMandalF = gvAGData.FooterRow.FindControl("ddlMandalF") as DropDownList;
                DropDownList ddlVillageF = gvAGData.FooterRow.FindControl("ddlVillageF") as DropDownList;
                #region " Village  "
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalF.SelectedValue.ToString().Trim());
                ddlVillageF.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillageF.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillageF.DataTextField = "VillageName";
                    ddlVillageF.DataValueField = "VillageID";
                    ddlVillageF.DataBind();
                }
                ddlVillageF.Items.Insert(0, new ListItem("Select", ""));

                #endregion
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlMandalGrd_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                DropDownList ddlMdl = (DropDownList)sender;
                GridViewRow row = (GridViewRow)ddlMdl.Parent.Parent;

                //DropDownList ddlSubType = row.FindControl("ddlSubType") as DropDownList;

                DropDownList ddlMandalGrd = row.FindControl("ddlMandalGrd") as DropDownList;
                DropDownList ddlVillageGrd = row.FindControl("ddlVillageGrd") as DropDownList;
                #region " Village  "
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalGrd.SelectedValue.ToString().Trim());
                ddlVillageGrd.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillageGrd.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillageGrd.DataTextField = "VillageName";
                    ddlVillageGrd.DataValueField = "VillageID";
                    ddlVillageGrd.DataBind();
                }
                ddlVillageGrd.Items.Insert(0, new ListItem("Select", ""));

                #endregion
            }
            catch (Exception)
            {

                throw;
            }
        }





        #endregion

        protected void rbtnFull_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as RadioButton).NamingContainer as GridViewRow;

                RadioButton rbtnFull = (RadioButton)item.FindControl("rbtnFull");
                RadioButton rbtnPart = (RadioButton)item.FindControl("rbtnPart");

                TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                txtAreaunderRequisition.ReadOnly = false;
                if (rbtnFull.Checked == true)
                {
                    txtAreaunderRequisition.Text = txtPattadharExtent.Text;
                    txtAreaunderRequisition.ReadOnly = true;
                }
                else
                {
                    txtAreaunderRequisition.Text = "";
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void rbtnPart_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as RadioButton).NamingContainer as GridViewRow;

                RadioButton rbtnFull = (RadioButton)item.FindControl("rbtnFull");
                RadioButton rbtnPart = (RadioButton)item.FindControl("rbtnPart");

                TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                txtAreaunderRequisition.ReadOnly = false;
                if (rbtnFull.Checked == true)
                {
                    txtAreaunderRequisition.Text = txtPattadharExtent.Text;
                    txtAreaunderRequisition.ReadOnly = true;
                }
                else
                {
                    txtAreaunderRequisition.Text = "";
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void txtAreaunderRequisition_TextChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as TextBox).NamingContainer as GridViewRow;

                RadioButton rbtnFull = (RadioButton)item.FindControl("rbtnFull");
                RadioButton rbtnPart = (RadioButton)item.FindControl("rbtnPart");

                TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                if (rbtnPart.Checked == true)
                {
                    if (!string.IsNullOrEmpty(txtPattadharExtent.Text) && !string.IsNullOrEmpty(txtAreaunderRequisition.Text))
                    {
                        if (Convert.ToDecimal(txtPattadharExtent.Text) < Convert.ToDecimal(txtAreaunderRequisition.Text))
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Area under requisition(in Acres) is less than or equal to Owner Extent in Acres','success');", true);
                            txtAreaunderRequisition.Text = "";
                            txtAreaunderRequisition.Focus();
                        }
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + filetype + "\\";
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

        protected void btnDraftSave_Click(object sender, EventArgs e)
        {
            try
            {
                System.Threading.Thread.Sleep(5000);
                Appendix1Dal appendix1 = new Appendix1Dal();
                if (hfappno.Value == "")
                {
                    appendix1.Project_Id = "";
                    appendix1.Registration_ID = "";
                }
                else
                {
                    appendix1.Project_Id = ddlProjectName.SelectedValue;
                    appendix1.Registration_ID = hfappno.Value;
                }
                appendix1.Project_Name = ddlProjectName.SelectedItem.Text.Trim();
                //hfcreatedby.Value = ddlProjectName.SelectedItem.Text.Trim();
                appendix1.DistrictID = ddlDistrict.SelectedValue.Trim();

                appendix1.HabitationID = "";// ddlHabitation.SelectedValue.Trim();
                appendix1.RSR_SurveyNo = "";
                appendix1.RSR_Sub_Division = "";

                #region " AG "

                appendix1.Area_Agri_Land = txtAGLandArea.Text;
                appendix1.Reason_Agri = txtAGReason.Text;
                if (flFiledMap.HasFile)
                {
                    //string filename = Path.GetFileName(flFiledMap)
                    //string ext = Path.GetExtension(flFiledMap).ToString();
                    appendix1.Accurate_Extent_Filepath = savefile("Agriculture\\PN", flFiledMap);
                }
                else if (!string.IsNullOrEmpty(txtCombinedFilepath1.Value))
                {
                    appendix1.Accurate_Extent_Filepath = txtCombinedFilepath1.Value;
                }
                else
                {
                    appendix1.Accurate_Extent_Filepath = "";
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)');", true);
                    //return;
                }
                if (flProjectReport.HasFile)
                {
                    appendix1.DPR_Filepath = savefile("Agriculture\\PN", flProjectReport);
                }
                else if (!string.IsNullOrEmpty(txtDPRFilepath1.Value))
                {
                    appendix1.DPR_Filepath = txtDPRFilepath1.Value;
                }
                else
                {
                    appendix1.DPR_Filepath = "";
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Detailed Project Report (DRP)');", true);
                    //return;
                }
                appendix1.DigitalMap_FilePath = "";

                if (f1pn.HasFile)
                {
                    appendix1.PN_path = savefile("Agriculture\\PN", f1pn);
                }
                else if (!string.IsNullOrEmpty(txtpnfilepath1.Value))
                {
                    appendix1.PN_path = txtpnfilepath1.Value;
                }
                else
                {
                    appendix1.PN_path = "";
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)');", true);
                    //return;
                }
                if (f1DD.HasFile)
                {
                    appendix1.DD_path = savefile("Agriculture\\PN", f1DD);
                }
                else if (!string.IsNullOrEmpty(txtddfilepath1.Value))
                {
                    appendix1.DD_path = txtddfilepath1.Value;
                }
                else
                {
                    appendix1.DD_path = "";
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)');", true);
                    //return;
                }
                //savefile


                DataTable dtAGData = new DataTable();

                if (ViewState["AGbody"] != null)
                {
                    DataTable dt = ViewState["AGbody"] as DataTable;
                    if (dt.Rows.Count > 0)
                    {
                        dtAGData.Columns.AddRange(new DataColumn[25] { new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                            new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"), new DataColumn("ClasificationLand"),
                            new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"),new DataColumn("Father_HusbandName"),
                            new DataColumn("PattadharExtent"), new DataColumn("ExtentSelection"),new DataColumn("AreaUnderRequisition"),
                            new DataColumn("East"), new DataColumn("West"),new DataColumn("North"),new DataColumn("South"),
                            new DataColumn("Mobile_Number"),new DataColumn("LandTypeID"),new DataColumn("DistID"),
                            new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count"),
                            new DataColumn("Webland_Flag")}); //

                        //Webland_Flag

                        for (int i = 0; i < dt.Rows.Count; i++)
                        {
                            //string[] ary = dt.Rows[i]["Date"].ToString().Split('/');
                            string ExtentSelection = "";
                            if (dt.Rows[i]["ExtentSelection"].ToString().Trim().ToUpper() == "FULL" ||
                                dt.Rows[i]["ExtentSelection"].ToString().Trim().ToUpper() == "F")
                            {
                                ExtentSelection = "F";
                            }
                            else if (dt.Rows[i]["ExtentSelection"].ToString().Trim().ToUpper() == "PART" ||
                                dt.Rows[i]["ExtentSelection"].ToString().Trim().ToUpper() == "P")
                            {
                                ExtentSelection = "P";
                            }

                            dtAGData.Rows.Add(

                              dt.Rows[i]["RSR_SurveyNo"].ToString(), dt.Rows[i]["RSR_TotalExtent"].ToString(),
                              dt.Rows[i]["RSR_SubDivision"].ToString(), dt.Rows[i]["RSR_SubDivisionExtent"].ToString(),
                              dt.Rows[i]["ClasificationLand"].ToString(),
                              dt.Rows[i]["KhataNo"].ToString(), dt.Rows[i]["AadharNo"].ToString(), dt.Rows[i]["NameOfPattadhar"].ToString(),
                              dt.Rows[i]["Father_HusbandName"].ToString(), dt.Rows[i]["PattadharExtent"].ToString(), ExtentSelection,
                              dt.Rows[i]["AreaUnderRequisition"].ToString(), dt.Rows[i]["East"].ToString(), dt.Rows[i]["West"].ToString(),
                              dt.Rows[i]["North"].ToString(), dt.Rows[i]["South"].ToString(),
                              dt.Rows[i]["Mobile_Number"].ToString(), dt.Rows[i]["LandTypeID"].ToString(), dt.Rows[i]["DistID"].ToString(),
                              dt.Rows[i]["MandalID"].ToString(), dt.Rows[i]["VillageID"].ToString(),
                              dt.Rows[i]["Structure_Type"].ToString(), dt.Rows[i]["Structure_Sub_Type"].ToString(),
                              dt.Rows[i]["Structure_Count"].ToString(), dt.Rows[i]["Webland_Flag"].ToString()
                              );


                        }
                    }
                }
                appendix1.Agri_Type = dtAGData;

                #endregion

                #region "17-oct-2024 sai naveen"

                string[] DateSplit = txtform6date.Text.Split('/');
                string Date = "";
                if (DateSplit[0] != "" && DateSplit != null && DateSplit.Length > 0)
                {
                    Date = DateSplit[2] + "-" + DateSplit[1] + "-" + DateSplit[0];
                }
                appendix1.Date = Date;
                appendix1.Summary_of_the_SocialImpact_AssessmentReport = txtSummary.Text.Trim();
                appendix1.Total_number_of_families_are_likely_tobe_displaced_dueto_land_acquisition = txtTotalFamilies.Text.Trim();
                appendix1.Reasons_for_necessitating_displacement = txtReasons.Text.Trim();
                appendix1.UnderSection_43_1_Act_JCAppointed_Administrator_vide_Notification_issued_in_GOMs_No = txtSectionsAct.Text.Trim();
                string[] DateSplit1 = txtDate2.Text.Split('/');
                string Date1 = "";
                if (DateSplit1[0] != "" && DateSplit1 != null && DateSplit1.Length > 0)
                {
                    Date1 = DateSplit1[2] + "-" + DateSplit1[1] + "-" + DateSplit1[0];
                }
                appendix1.Date_GOMs_No = Date1;

                if (radioLand.SelectedValue == "0" || radioLand.SelectedValue == "" || radioLand.SelectedValue == null || radioLand.SelectedValue == "undefined")
                {
                    appendix1.Is_lands_be_acquired_under_the_provisions_of_Section40Act = Convert.ToChar(" ");
                    appendix1.UnderSubSaction_4_Of_40Act_DC_Study_Under_Sact_4ActBeExempted = "";
                }
                else
                {
                    appendix1.Is_lands_be_acquired_under_the_provisions_of_Section40Act = Convert.ToChar(radioLand.SelectedValue);
                    if(radioLand.SelectedValue == "1")
                    {
                        if (checkOne.Checked == false)
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please check the checkbox');", true);
                            return;
                        }
                        else if(txtSub.Text == "")
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please enter text after checkbox');", true);
                            return;
                        }
                        appendix1.UnderSubSaction_4_Of_40Act_DC_Study_Under_Sact_4ActBeExempted = txtSub.Text.Trim();
                    }
                    else
                    {
                        appendix1.UnderSubSaction_4_Of_40Act_DC_Study_Under_Sact_4ActBeExempted = "";
                    }
                }

                if (file_LAO_Inspection.HasFile)
                {
                    appendix1.LAO_InspectionReport = savefile("LAO-FILE", file_LAO_Inspection);
                }
                else if (!string.IsNullOrEmpty(hffile_LAO_Inspection.Value))
                {
                    appendix1.LAO_InspectionReport = hffile_LAO_Inspection.Value;
                }
                else
                {
                    appendix1.LAO_InspectionReport = "";
                }

                if (file_Field_Verification.HasFile)
                {
                    appendix1.Field_VerificationReport = savefile("Field-Verification", file_Field_Verification);
                }
                else if (!string.IsNullOrEmpty(hffile_Field_Verification.Value))
                {
                    appendix1.Field_VerificationReport = hffile_Field_Verification.Value;
                }
                else
                {
                    appendix1.Field_VerificationReport = "";
                }

                if (file_Surveyors_Field_Verification.HasFile)
                {
                    appendix1.SurveyorsField_VerificationReport = savefile("Surveyors", file_Surveyors_Field_Verification);
                }
                else if (!string.IsNullOrEmpty(hffile_Surveyors_Field_Verification.Value))
                {
                    appendix1.SurveyorsField_VerificationReport = hffile_Surveyors_Field_Verification.Value;
                }
                else
                {
                    appendix1.SurveyorsField_VerificationReport = "";
                }

                if (file_Combined_Sketch.HasFile)
                {
                    appendix1.Combined_Sketch = savefile("Combined-Sketch", file_Combined_Sketch);
                }
                else if (!string.IsNullOrEmpty(hffile_Combined_Sketch.Value))
                {
                    appendix1.Combined_Sketch = hffile_Combined_Sketch.Value;
                }
                else
                {
                    appendix1.Combined_Sketch = "";
                }

                if (file_RSRFLR.HasFile)
                {
                    appendix1.RSR_FLR = savefile("RSR-FILE", file_RSRFLR);
                }
                else if (!string.IsNullOrEmpty(hffile_RSRFLR.Value))
                {
                    appendix1.RSR_FLR = hffile_RSRFLR.Value;
                }
                else
                {
                    appendix1.RSR_FLR = "";
                }

                if(txtothersupload.Text != "")
                {
                    appendix1.AnyOther_Documents = txtothersupload.Text.Trim();
                    if (file_Others.HasFile)
                    {
                        appendix1.AnyOther_DocumentsFile = savefile("OTHERS", file_Others);
                    }
                    else if (!string.IsNullOrEmpty(hffile_Others.Value))
                    {
                        appendix1.AnyOther_DocumentsFile = hffile_Others.Value;
                    }
                    else
                    {
                        appendix1.AnyOther_DocumentsFile = "";
                    }

                }
                else
                {
                    appendix1.AnyOther_Documents = "";
                    appendix1.AnyOther_DocumentsFile = "";
                }

                appendix1.Gazette_No = txtGazetteNo.Text.Trim();
                string[] DateSplit2 = txtPubDate2.Text.Split('/');
                string Date2 = "";
                if (DateSplit2[0] != "" && DateSplit2 != null && DateSplit2.Length > 0)
                {
                    Date2 = DateSplit2[2] + "-" + DateSplit2[1] + "-" + DateSplit2[0];
                }
                appendix1.Date_Publication_Gazette = Date2;

                if (fileProof1.HasFile)
                {
                    appendix1.Upload_SupportingProof_Gazette = savefile("Gazette", fileProof1);
                }
                else if (!string.IsNullOrEmpty(txtfileProof1.Value))
                {
                    appendix1.Upload_SupportingProof_Gazette = txtfileProof1.Value;
                }
                else
                {
                    appendix1.Upload_SupportingProof_Gazette = "";
                }

                if(ddlNewsPaper1.SelectedValue == "0" || ddlNewsPaper1.SelectedValue == "" || ddlNewsPaper1.SelectedValue == null || ddlNewsPaper1.SelectedValue == "undefined")
                {
                    appendix1.Name_of_the_NewsPaper_1 = "";
                }
                else
                {
                    appendix1.Name_of_the_NewsPaper_1 = ddlNewsPaper1.SelectedValue;
                }
                string[] DateSplit3 = txtPubDate3.Text.Split('/');
                string Date3 = "";
                if (DateSplit3[0] != "" && DateSplit3 != null && DateSplit3.Length > 0)
                {
                    Date3 = DateSplit3[2] + "-" + DateSplit3[1] + "-" + DateSplit3[0];
                }
                appendix1.Date_Publication_Paper1 = Date3;
                if (fileProof2.HasFile)
                {
                    appendix1.Upload_SupportingProof_Paper1 = savefile("Paper1", fileProof2);
                }
                else if (!string.IsNullOrEmpty(txtfileProof2.Value))
                {
                    appendix1.Upload_SupportingProof_Paper1 = txtfileProof2.Value;
                }
                else
                {
                    appendix1.Upload_SupportingProof_Paper1 = "";
                }

                if (ddlNewsPaper2.SelectedValue == "0" || ddlNewsPaper2.SelectedValue == "" || ddlNewsPaper2.SelectedValue == null || ddlNewsPaper2.SelectedValue == "undefined")
                {
                    appendix1.Name_of_the_NewsPaper_2 = "";
                }
                else
                {
                    appendix1.Name_of_the_NewsPaper_2 = ddlNewsPaper2.SelectedValue;
                }
                string[] DateSplit4 = txtPubDate4.Text.Split('/');
                string Date4 = "";
                if (DateSplit4[0] != "" && DateSplit4 != null && DateSplit4.Length > 0)
                {
                    Date4 = DateSplit4[2] + "-" + DateSplit4[1] + "-" + DateSplit4[0];
                }
                appendix1.Date_Publication_Paper2 = Date4;
                if (fileProof3.HasFile)
                {
                    appendix1.Upload_SupportingProof_Paper2 = savefile("Paper2", fileProof3);
                }
                else if (!string.IsNullOrEmpty(txtfileProof3.Value))
                {
                    appendix1.Upload_SupportingProof_Paper2 = txtfileProof3.Value;
                }
                else
                {
                    appendix1.Upload_SupportingProof_Paper2 = "";
                }

                if (ddlLocality.SelectedValue == "0" || ddlLocality.SelectedValue == "" || ddlLocality.SelectedValue == null || ddlLocality.SelectedValue == "undefined")
                {
                    appendix1.Locality = "";
                }
                else
                {
                    appendix1.Locality = ddlLocality.SelectedValue;
                }
                string[] DateSplit5 = txtPubDate5.Text.Split('/');
                string Date5 = "";
                if (DateSplit5[0] != "" && DateSplit5 != null && DateSplit5.Length > 0)
                {
                    Date5 = DateSplit5[2] + "-" + DateSplit5[1] + "-" + DateSplit5[0];
                }
                appendix1.Date_Publication_Locality = Date5;
                if (fileProof4.HasFile)
                {
                    appendix1.Upload_SupportingProof_Locality = savefile("Locality", fileProof4);
                }
                else if (!string.IsNullOrEmpty(txtfileProof4.Value))
                {
                    appendix1.Upload_SupportingProof_Locality = txtfileProof4.Value;
                }
                else
                {
                    appendix1.Upload_SupportingProof_Locality = "";
                }

                if (rdWebsite.SelectedValue == "0" || rdWebsite.SelectedValue == "" || rdWebsite.SelectedValue == null || rdWebsite.SelectedValue == "undefined")
                {
                    appendix1.Website_Uploaded_Onwesite_Of_Appropriate_Government = Convert.ToChar(" ");
                    appendix1.Name_ofthe_Website = "";
                    appendix1.Date_Publicatin_site = "";
                    appendix1.Upload_SupportingProof_Website = "";
                }
                else
                {
                    appendix1.Website_Uploaded_Onwesite_Of_Appropriate_Government = Convert.ToChar(rdWebsite.SelectedValue);
                    if (rdWebsite.SelectedValue == "Y")
                    {
                        appendix1.Name_ofthe_Website = txtWebsite.Text.Trim();
                        string[] DateSplit6 = txtPubDate6.Text.Split('/');
                        string Date6 = "";
                        if (DateSplit6[0] != "" && DateSplit6 != null && DateSplit6.Length > 0)
                        {
                            Date6 = DateSplit6[2] + "-" + DateSplit6[1] + "-" + DateSplit6[0];
                        }
                        appendix1.Date_Publicatin_site = Date6;
                        if (fileProof5.HasFile)
                        {
                            appendix1.Upload_SupportingProof_Website = savefile("WebSite", fileProof5);
                        }
                        else if (!string.IsNullOrEmpty(txtfileProof5.Value))
                        {
                            appendix1.Upload_SupportingProof_Website = txtfileProof5.Value;
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Website Supporting Proof');", true);
                            return;
                        }
                    }
                    else
                    {
                        appendix1.Name_ofthe_Website = "";
                        appendix1.Date_Publicatin_site = "";
                        appendix1.Upload_SupportingProof_Website = "";
                    }
                }


                if (rdAffectedarea.SelectedValue == "0" || rdAffectedarea.SelectedValue == "" || rdAffectedarea.SelectedValue == null || rdAffectedarea.SelectedValue == "undefined")
                {
                    appendix1.Affected_Areas = Convert.ToChar(" ");
                    appendix1.Published_Manner = "";
                    appendix1.Date_Publication_Published_Manner = "";
                    appendix1.Upload_SupportingProof_PublishedManner = "";
                }
                else
                {
                    appendix1.Affected_Areas = Convert.ToChar(rdAffectedarea.SelectedValue);
                    if (rdAffectedarea.SelectedValue == "Y")
                    {
                        appendix1.Published_Manner = txtPubManner.Text.Trim();
                        string[] DateSplit7 = txtPubDate7.Text.Split('/');
                        string Date7 = "";
                        if (DateSplit7[0] != "" && DateSplit7 != null && DateSplit7.Length > 0)
                        {
                            Date7 = DateSplit7[2] + "-" + DateSplit7[1] + "-" + DateSplit7[0];
                        }
                        appendix1.Date_Publication_Published_Manner = Date7;
                        if (fileProof6.HasFile)
                        {
                            appendix1.Upload_SupportingProof_PublishedManner = savefile("PublishManner", fileProof6);
                        }
                        else if (!string.IsNullOrEmpty(txtfileProof6.Value))
                        {
                            appendix1.Upload_SupportingProof_PublishedManner = txtfileProof6.Value;
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Published Manner Supporting Proof');", true);
                            return;
                        }
                    }
                    else
                    {
                        appendix1.Published_Manner = "";
                        appendix1.Date_Publication_Published_Manner = "";
                        appendix1.Upload_SupportingProof_PublishedManner = "";
                    }
                }
                #endregion


                appendix1.MandalID = dtAGData.Rows[0]["MandalID"].ToString();
                appendix1.VillageID = dtAGData.Rows[0]["VillageID"].ToString();

                appendix1.Create_By = ddlProjectName.SelectedValue.ToString();

                RequestsBAL rbal = new RequestsBAL();

                DataSet sds = rbal.GetSplcollectorDetails(ddlProjectName.SelectedValue.ToString(), "");
                if (sds.Tables[0].Rows.Count > 0)
                {
                    appendix1.SPLFLag = "Y";
                    appendix1.SPLUserID = sds.Tables[0].Rows[0]["SPL_Col_UserID"].ToString();
                }
                else
                {
                    appendix1.SPLFLag = "N";
                    appendix1.SPLUserID = "";
                }
                appendix1.UserID = hfuserid.Value.Trim();

                appendix1.BrownData_Existing_ModuleName = "DD";

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable result = objbal.SaveAppendix1AGDetails_BrownDataNew(appendix1);
              
                if (result.Rows.Count > 0)
                {
                    IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
                    string AppNo = "";
                    Session["Apptype"] = "O";
                    Session["AppNo"] = result.Rows[0][0].ToString();
                    AppNo = result.Rows[0][0].ToString().Trim();
                    hfappno.Value = AppNo;
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                    #region " Appendix II "

                    //IDK ProjectID   NameOfProject  NameOfDept  PurposeOfAcquisition RequisitionOfActByGov 2 - 1   RequisitionOfActByGov 2 - 1 Remarks RequistionOfAct 2 - 1 - A To 2 - F    RequistionOfAct 2 - 1 - A To 2 - F Remarks RequistionOfAct 2 - 2 - A Or B  RequistionOfAct 2 - 2 - A Or B Remarks FamiliesAffectedOfAct 3 - C - I To VI   RequistionOfAct 40  RequistionOfAct 40 - OnGround RequistionOfAct 40 Remarks LandToBeAcquired    LandToBeAcquired - OnDate LandToBeAcquired Remarks    Terms - Negotiation   Negotiation - FilePath    DateOfIssue - ForProject  Project - FilePath    RequisitionOfField - After - 6WeeksFromTheDateOfProject RequisitionOfField-After - 6WeeksFromTheDateOfProject Remarks ReasonsForDelay RequiredLandTime    Requisition_Sign CreatedBy   CreatedDate SystemIP    Sec_Flag Sec_Documnet    Sec_Remarks Sec_Update_By   Sec_Update_Date
                    //4   2023003     Polavaram Irrigation Project WATER RESOURCES DEPARTMENT  submergence Y   government purpose  Y government purpose N   does not arise  151 N does not arise  does not arise N   NULL does not arise      NULL    2005 - 06 - 27 00:00:00.000 \\10.96.52.66\elarrm - data\APRRDOCS\AppendixDocs\AppendixII\CRR00002 / G.O.No.111.pdf  N Because Huge extent is required     After completion of LA process Executive engineer CRR00002    2023 - 06 - 23 15:36:10.270 fe80::9112:bbbd: 64e6:6f27   Y   \\10.96.52.66\elarrm - data\APRRDOCS\AppendixDocs\AppendixII\CRR00002 / G.O.No.111.pdf  NULL NULL    NULL


                    AppendixBAL abl = new AppendixBAL();
                    Appendix2VM api2vm = new Appendix2VM();
                    api2vm.NameOfProject = ddlProjectName.SelectedItem.Text;// txtProjectName.Text;
                    api2vm.NameOfDept = "WATER RESOURCES DEPARTMENT";//txtDeptName.Text;
                    api2vm.PurposeOfAcquisition = "Purpose of Irrigation sources and Drinking water and power generation";//txtPurposeofAcquisition.Text;
                    api2vm.RequisitionSign = "SE";//txtRequisitionSign.Text;
                    api2vm.RequisitionOfActByGov2_1 = "Y";//radionrequisition21.SelectedValue.ToString();
                    api2vm.RequisitionOfActByGov2_1Remarks = "For Government own purpose";//txtRemarksofReqisition21.Text;

                    api2vm.RequistionOfAct2_1_ATo2_F = "Y";//radionrequisition21a.SelectedValue.ToString();
                    api2vm.RequistionOfAct2_1_ATo2_FRemarks = "For Government own purpose";//txtRemarksRequisition21a.Text;

                    api2vm.RequistionOfAct2_2_AOrB = "N";//radionrequisition22ab.SelectedValue.ToString();
                    api2vm.RequistionOfAct2_2_AOrBRemarks = "does not arise";//txtRemarksRequisition22ab.Text;

                    api2vm.FamiliesAffectedOfAct3_C_IToVI = "0";//txtManyFamiliesareaffected.Text;

                    api2vm.RequistionOfAct40 = "N";//radionrequisitionAct40.SelectedValue.ToString();

                    api2vm.RequistionOfAct40_OnGround = "does not arise";//txtWhatground.Text;
                    api2vm.RequistionOfAct40Remarks = "does not arise";//txtWhatground.Text;

                    api2vm.LandToBeAcquired = "N";//radiolandtobeacquiredalready.SelectedValue.ToString();
                    api2vm.LandToBeAcquiredRemarks = "does not arise";//txtRemarksLandtobeacquiredalready.Text;

                    api2vm.LandToBeAcquired_OnDate = "";


                    api2vm.Terms_Negotiation = "";//txtWhatterms.Text;
                    api2vm.Negotiation_FilePath = "";


                    string Dateofadministrative = "2005-06-27";


                    api2vm.DateOfIssue_ForProject = Dateofadministrative;

                    api2vm.RequisitionOfField_After_6WeeksFromTheDateOfProject = "N";//radiorequisitionisfieldafter.SelectedValue;
                    api2vm.RequisitionOfField_After_6WeeksRemarks = "Because Huge extent is required";//txtRemarksrequisitionisfieldafter.Text;

                    api2vm.ReasonsForDelay = "";//txtResonsfordelayinfilingrequisition.Text;

                    api2vm.RequiredLandTim = "After completion of LA process";//txtpossessionofthelandisrequried.Text;
                    string filepathofAdministrion = string.Empty;
                    string filepathnnegotiation = string.Empty;
                    api2vm.Project_FilePath = "";


                    api2vm.CreatedBy = AppNo;// hfappno.Value.Trim();
                    api2vm.ProjectID = portalUser.UserID.ToString();
                    api2vm.CreatedDate = System.DateTime.Now;

                    api2vm.SystemIP = ip.AddressList[0].ToString();

                    api2vm.SecFlagForGo = "Y";//RadioButtonListSecFlag.SelectedValue;
                    api2vm.SecFileUploadPath = "";


                    bool resAppendix2 = abl.InsertAppendixTwoBAL(api2vm);


                    #endregion

                    #region " Appendix III "


                    string projectName = ddlProjectName.SelectedItem.Text;
                    string deptletter = txtDepartmentletterNo.Text;
                    decimal estcost = 0;
                    if (!string.IsNullOrEmpty(txtEstimatedcostofProject.Text))
                    {
                        estcost = Convert.ToDecimal(txtEstimatedcostofProject.Text);
                    }
                    DateTime? date = null;
                    if (!string.IsNullOrEmpty(txtDate.Text))
                    {
                        date = DateTime.ParseExact(txtDate.Text, "dd/MM/yyyy", null);
                    }

                    string sysip = ip.AddressList[0].ToString();
                    bool res = abl.InsertAppendix3BAL(projectName, deptletter, date, estcost, portalUser.UserID.ToString().Trim(),
                        System.DateTime.Now, sysip, AppNo);
                    rbal.UpdateBrownDataPNDDPaths(AppNo, appendix1.PN_path, appendix1.DD_path, "DD");
                    //string path = GeneratePdfs(hfappno.Value);
                    //DataTable dt = abl.UpdateAppendix3FinalSubBAL(hfappno.Value, path);



                    #endregion


                    rbal.UpdateBrownDataFlag(AppNo, hfuserid.Value.Trim(), "Y", "Y");

                    appendix1.Registration_ID = AppNo;
                    appendix1.Project_Id = ddlProjectName.SelectedValue.ToString();
                    objbal.SaveReqBrownDataNewDD(appendix1);

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Saved!',
                            text: 'Saved Successfully',
                            icon: 'success'
            
                        }).then((value) => {
                            window.location ='/APRR/Views/ReqBrownDataExistingNewDD.aspx';
                        });", true);


                    //hfappno.Value = ProjectID;
                    lblAppID.Text = AppNo;
                    BindSavedDetailsAG(AppNo.Trim());

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Saved Un-Successfully');", true);
                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public string GeneratePdfs(string id)
        {
            RequestsBAL rbal = new RequestsBAL();
            DataSet ds = rbal.GetRequestsByCOLid(id);
            string pid = ddlProjectName.SelectedValue.ToString();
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

        protected void btnAGSave_Click(object sender, EventArgs e)
        {
            try
            {
                System.Threading.Thread.Sleep(5000);
                Appendix1Dal appendix1 = new Appendix1Dal();
                if (hfappno.Value == "")
                {
                    appendix1.Project_Id = "";
                }
                else
                {
                    appendix1.Project_Id = hfappno.Value;
                    appendix1.Registration_ID = hfappno.Value;
                }

                hfcreatedby.Value = ddlProjectName.SelectedItem.Text.Trim();

                appendix1.Project_Name = ddlProjectName.SelectedItem.Text.Trim();
                //hfcreatedby.Value = ddlProjectName.SelectedItem.Text.Trim();
                appendix1.DistrictID = ddlDistrict.SelectedValue.Trim();

                appendix1.HabitationID = "";// ddlHabitation.SelectedValue.Trim();
                appendix1.RSR_SurveyNo = "";
                appendix1.RSR_Sub_Division = "";

                #region " AG "

                appendix1.Area_Agri_Land = txtAGLandArea.Text;
                appendix1.Reason_Agri = txtAGReason.Text;
                if (flFiledMap.HasFile)
                {
                    appendix1.Accurate_Extent_Filepath = savefile("Agriculture", flFiledMap);
                }
                else if (!string.IsNullOrEmpty(txtCombinedFilepath1.Value))
                {
                    appendix1.Accurate_Extent_Filepath = txtCombinedFilepath1.Value;
                }
                else
                {
                    appendix1.Accurate_Extent_Filepath = "";
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)');", true);
                    //return;
                }
                if (flProjectReport.HasFile)
                {
                    appendix1.DPR_Filepath = savefile("Agriculture", flProjectReport);
                }
                else if (!string.IsNullOrEmpty(txtDPRFilepath1.Value))
                {
                    appendix1.DPR_Filepath = txtDPRFilepath1.Value;
                }
                else
                {
                    appendix1.DPR_Filepath = "";
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Detailed Project Report (DRP)');", true);
                    //return;
                }
                appendix1.DigitalMap_FilePath = "";
                if (f1pn.HasFile)
                {
                    appendix1.PN_path = savefile("Agriculture\\PN", f1pn);
                }
                else if (!string.IsNullOrEmpty(txtpnfilepath1.Value))
                {
                    appendix1.PN_path = txtpnfilepath1.Value;
                }
                else
                {
                    appendix1.PN_path = "";
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)');", true);
                    //return;
                }
                if (f1DD.HasFile)
                {
                    appendix1.DD_path = savefile("Agriculture\\PN", f1DD);
                }
                else if (!string.IsNullOrEmpty(txtddfilepath1.Value))
                {
                    appendix1.DD_path = txtddfilepath1.Value;
                }
                else
                {
                    appendix1.DD_path = "";
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)');", true);
                    //return;
                }
                //savefile


                DataTable dtAGData = new DataTable();

                if (ViewState["AGbody"] != null)
                {
                    DataTable dt = ViewState["AGbody"] as DataTable;
                    if (dt.Rows.Count > 0)
                    {
                        dtAGData.Columns.AddRange(new DataColumn[25] { new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                            new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"), new DataColumn("ClasificationLand"),
                            new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"),new DataColumn("Father_HusbandName"),
                            new DataColumn("PattadharExtent"), new DataColumn("ExtentSelection"),new DataColumn("AreaUnderRequisition"),
                            new DataColumn("East"), new DataColumn("West"),new DataColumn("North"),new DataColumn("South"),
                            new DataColumn("Mobile_Number"),new DataColumn("LandTypeID"),new DataColumn("DistID"),
                            new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count"),
                            new DataColumn("Webland_Flag")}); //

                        //Webland_Flag

                        for (int i = 0; i < dt.Rows.Count; i++)
                        {
                            //string[] ary = dt.Rows[i]["Date"].ToString().Split('/');
                            string ExtentSelection = "";
                            if (dt.Rows[i]["ExtentSelection"].ToString().Trim().ToUpper() == "FULL" ||
                                dt.Rows[i]["ExtentSelection"].ToString().Trim().ToUpper() == "F")
                            {
                                ExtentSelection = "F";
                            }
                            else if (dt.Rows[i]["ExtentSelection"].ToString().Trim().ToUpper() == "PART" ||
                                dt.Rows[i]["ExtentSelection"].ToString().Trim().ToUpper() == "P")
                            {
                                ExtentSelection = "P";
                            }

                            dtAGData.Rows.Add(

                              dt.Rows[i]["RSR_SurveyNo"].ToString(), dt.Rows[i]["RSR_TotalExtent"].ToString(),
                              dt.Rows[i]["RSR_SubDivision"].ToString(), dt.Rows[i]["RSR_SubDivisionExtent"].ToString(),
                              dt.Rows[i]["ClasificationLand"].ToString(),
                              dt.Rows[i]["KhataNo"].ToString(), dt.Rows[i]["AadharNo"].ToString(), dt.Rows[i]["NameOfPattadhar"].ToString(),
                              dt.Rows[i]["Father_HusbandName"].ToString(), dt.Rows[i]["PattadharExtent"].ToString(), ExtentSelection,
                              dt.Rows[i]["AreaUnderRequisition"].ToString(), dt.Rows[i]["East"].ToString(), dt.Rows[i]["West"].ToString(),
                              dt.Rows[i]["North"].ToString(), dt.Rows[i]["South"].ToString(),
                              dt.Rows[i]["Mobile_Number"].ToString(), dt.Rows[i]["LandTypeID"].ToString(), dt.Rows[i]["DistID"].ToString(),
                              dt.Rows[i]["MandalID"].ToString(), dt.Rows[i]["VillageID"].ToString(),
                              dt.Rows[i]["Structure_Type"].ToString(), dt.Rows[i]["Structure_Sub_Type"].ToString(),
                              dt.Rows[i]["Structure_Count"].ToString(), dt.Rows[i]["Webland_Flag"].ToString()
                              );


                        }
                    }
                }
                appendix1.Agri_Type = dtAGData;

                #endregion



                appendix1.MandalID = dtAGData.Rows[0]["MandalID"].ToString();
                appendix1.VillageID = dtAGData.Rows[0]["VillageID"].ToString();

                appendix1.Create_By = ddlProjectName.SelectedValue.ToString();



                DataSet sds = rbal.GetSplcollectorDetails(ddlProjectName.SelectedValue.ToString(), "");
                if (sds.Tables[0].Rows.Count > 0)
                {
                    appendix1.SPLFLag = "Y";
                    appendix1.SPLUserID = sds.Tables[0].Rows[0]["SPL_Col_UserID"].ToString();
                }
                else
                {
                    appendix1.SPLFLag = "N";
                    appendix1.SPLUserID = "";
                }
                appendix1.UserID = hfuserid.Value.Trim();

                appendix1.BrownData_Existing_ModuleName = "DD";

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable result = objbal.SaveAppendix1AGDetails_BrownDataNew(appendix1);
                if (result.Rows.Count > 0)
                {
                    IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
                    string AppNo = "";
                    Session["Apptype"] = "O";
                    Session["AppNo"] = result.Rows[0][0].ToString();
                    AppNo = result.Rows[0][0].ToString().Trim();
                    hfappno.Value = AppNo;
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                    #region " Appendix II "

                    //IDK ProjectID   NameOfProject  NameOfDept  PurposeOfAcquisition RequisitionOfActByGov 2 - 1   RequisitionOfActByGov 2 - 1 Remarks RequistionOfAct 2 - 1 - A To 2 - F    RequistionOfAct 2 - 1 - A To 2 - F Remarks RequistionOfAct 2 - 2 - A Or B  RequistionOfAct 2 - 2 - A Or B Remarks FamiliesAffectedOfAct 3 - C - I To VI   RequistionOfAct 40  RequistionOfAct 40 - OnGround RequistionOfAct 40 Remarks LandToBeAcquired    LandToBeAcquired - OnDate LandToBeAcquired Remarks    Terms - Negotiation   Negotiation - FilePath    DateOfIssue - ForProject  Project - FilePath    RequisitionOfField - After - 6WeeksFromTheDateOfProject RequisitionOfField-After - 6WeeksFromTheDateOfProject Remarks ReasonsForDelay RequiredLandTime    Requisition_Sign CreatedBy   CreatedDate SystemIP    Sec_Flag Sec_Documnet    Sec_Remarks Sec_Update_By   Sec_Update_Date
                    //4   2023003     Polavaram Irrigation Project WATER RESOURCES DEPARTMENT  submergence Y   government purpose  Y government purpose N   does not arise  151 N does not arise  does not arise N   NULL does not arise      NULL    2005 - 06 - 27 00:00:00.000 \\10.96.52.66\elarrm - data\APRRDOCS\AppendixDocs\AppendixII\CRR00002 / G.O.No.111.pdf  N Because Huge extent is required     After completion of LA process Executive engineer CRR00002    2023 - 06 - 23 15:36:10.270 fe80::9112:bbbd: 64e6:6f27   Y   \\10.96.52.66\elarrm - data\APRRDOCS\AppendixDocs\AppendixII\CRR00002 / G.O.No.111.pdf  NULL NULL    NULL


                    AppendixBAL abl = new AppendixBAL();
                    Appendix2VM api2vm = new Appendix2VM();
                    api2vm.NameOfProject = ddlProjectName.SelectedItem.Text;// txtProjectName.Text;
                    api2vm.NameOfDept = "WATER RESOURCES DEPARTMENT";//txtDeptName.Text;
                    api2vm.PurposeOfAcquisition = "Purpose of Irrigation sources and Drinking water and power generation";//txtPurposeofAcquisition.Text;
                    api2vm.RequisitionSign = "SE";//txtRequisitionSign.Text;
                    api2vm.RequisitionOfActByGov2_1 = "Y";//radionrequisition21.SelectedValue.ToString();
                    api2vm.RequisitionOfActByGov2_1Remarks = "For Government own purpose";//txtRemarksofReqisition21.Text;

                    api2vm.RequistionOfAct2_1_ATo2_F = "Y";//radionrequisition21a.SelectedValue.ToString();
                    api2vm.RequistionOfAct2_1_ATo2_FRemarks = "For Government own purpose";//txtRemarksRequisition21a.Text;

                    api2vm.RequistionOfAct2_2_AOrB = "N";//radionrequisition22ab.SelectedValue.ToString();
                    api2vm.RequistionOfAct2_2_AOrBRemarks = "does not arise";//txtRemarksRequisition22ab.Text;

                    api2vm.FamiliesAffectedOfAct3_C_IToVI = "0";//txtManyFamiliesareaffected.Text;

                    api2vm.RequistionOfAct40 = "N";//radionrequisitionAct40.SelectedValue.ToString();

                    api2vm.RequistionOfAct40_OnGround = "does not arise";//txtWhatground.Text;
                    api2vm.RequistionOfAct40Remarks = "does not arise";//txtWhatground.Text;

                    api2vm.LandToBeAcquired = "N";//radiolandtobeacquiredalready.SelectedValue.ToString();
                    api2vm.LandToBeAcquiredRemarks = "does not arise";//txtRemarksLandtobeacquiredalready.Text;

                    api2vm.LandToBeAcquired_OnDate = "";


                    api2vm.Terms_Negotiation = "";//txtWhatterms.Text;
                    api2vm.Negotiation_FilePath = "";


                    string Dateofadministrative = "2005-06-27";


                    api2vm.DateOfIssue_ForProject = Dateofadministrative;

                    api2vm.RequisitionOfField_After_6WeeksFromTheDateOfProject = "N";//radiorequisitionisfieldafter.SelectedValue;
                    api2vm.RequisitionOfField_After_6WeeksRemarks = "Because Huge extent is required";//txtRemarksrequisitionisfieldafter.Text;

                    api2vm.ReasonsForDelay = "";//txtResonsfordelayinfilingrequisition.Text;

                    api2vm.RequiredLandTim = "After completion of LA process";//txtpossessionofthelandisrequried.Text;
                    string filepathofAdministrion = string.Empty;
                    string filepathnnegotiation = string.Empty;
                    api2vm.Project_FilePath = "";


                    api2vm.CreatedBy = AppNo;// hfappno.Value.Trim();
                    api2vm.ProjectID = portalUser.UserID.ToString();
                    api2vm.CreatedDate = System.DateTime.Now;

                    api2vm.SystemIP = ip.AddressList[0].ToString();

                    api2vm.SecFlagForGo = "Y";//RadioButtonListSecFlag.SelectedValue;
                    api2vm.SecFileUploadPath = "";


                    bool resAppendix2 = abl.InsertAppendixTwoBAL(api2vm);


                    #endregion

                    #region " Appendix III "


                    string projectName = ddlProjectName.SelectedItem.Text;
                    string deptletter = txtDepartmentletterNo.Text;
                    decimal estcost = 0;
                    if (!string.IsNullOrEmpty(txtEstimatedcostofProject.Text))
                    {
                        estcost = Convert.ToDecimal(txtEstimatedcostofProject.Text);
                    }
                    DateTime? date = null;
                    if (!string.IsNullOrEmpty(txtDate.Text))
                    {
                        date = DateTime.ParseExact(txtDate.Text, "dd/MM/yyyy", null);
                    }

                    string sysip = ip.AddressList[0].ToString();
                    bool res = abl.InsertAppendix3BAL(projectName, deptletter, date, estcost, portalUser.UserID.ToString().Trim(),
                        System.DateTime.Now, sysip, AppNo);

                    string path = GeneratePdfs(hfappno.Value);
                    DataTable dt = abl.UpdateAppendix3FinalSubBAL(hfappno.Value, path);
                    rbal.UpdateBrownDataPNDDPaths(AppNo, appendix1.PN_path, appendix1.DD_path, "DD");


                    #endregion

                    CollApproval(hfappno.Value, path);

                    LAOForwardFlow(ddlProjectName.SelectedValue.ToString(), hfappno.Value, ddlDistrict.SelectedValue.ToString());

                    #region " LAO Return Flow "

                    #region " DEO "
                    BindAppendix1ALAO(AppNo);
                    SaveLAOReturnFlowDEO();
                    #endregion

                    #region " LS "

                    gvAGFinalNew.DataSource = null;
                    gvAGFinalNew.DataBind();

                    BindAppendix1ADetails(AppNo);
                    SaveLAOReturnFlowLS();
                    SaveForm6ADD(AppNo);
                    #endregion




                    #endregion



                    rbal.UpdateBrownDataFlag(AppNo, hfuserid.Value.Trim(), "Y", "Y");


                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Saved!',
                            text: 'Submited Successfully',
                            icon: 'success'
            
                        }).then((value) => {
                            window.location ='/APRR/Views/ReqBrownDataDDDashboard.aspx';
                        });", true);

                    divdetails.Visible = false;

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Saved Un-Successfully');", true);
                }
            }
            catch (Exception)
            {


                throw;
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Redirect("/APRR/Views/ReqBrownDataDDDashboard.aspx");
            }
            catch (Exception)
            {

                throw;
            }
        }

        #region Requisions Approvel Flow Methods
        public void CollApproval(string reqid, string Col_FilePath)
        {
            UsersBAL ubal = new UsersBAL();
            //COL to JC-Forward
            COLUpdatestatus(reqid, "3", "Forward to JC By Super Admin", "1", Col_FilePath);
            //JC to DRO-Forward
            JCUpdatestatus(reqid, "5", "Forward to DRO By Super Admin", "");
            //DRO to AO-Forward
            DROUpdatestatus(reqid, "8", "Forward to AO By Super Admin", "");
            //AO to SA -FOrward
            AOUpdatestatus(reqid, "11", "Forward to SA By Super Admin", "");
            //SA to AO -Forward
            SAUpdatestatus(reqid, "15", "Returned to LA Superintendent By Super Admin", "");
            //AO to DRO -FOrward
            AOUpdatestatus(reqid, "12", "Returned to DRO By Super Admin", "");

            //DRO to JC-Forward
            DROUpdatestatus(reqid, "9", "Returned to JC By Super Admin", "");
            //JC to COL-Retun
            JCUpdatestatus(reqid, "6", "Returned to Collector By Super Admin", "");
            //Approval-Retun
            COLUpdatestatus(reqid, "14", "Approved By Super Admin", "", Col_FilePath);
            DataSet eds = new DataSet();
            eds = rbal.GetExcemptiondetails(ddlProjectName.SelectedValue.ToString(), "SIA");
            if (eds.Tables[0].Rows.Count > 0)
            {
                SIAExemption_Params objparams = new SIAExemption_Params();
                objparams.ProjectId = ddlProjectName.SelectedValue.ToString();
                objparams.ApplicationNumber = reqid;
                objparams.UploadLetterForSIAExemption = eds.Tables[0].Rows[0]["UploadLetterForSIAExemption"].ToString();
                objparams.Remarks = eds.Tables[0].Rows[0]["Remarks"].ToString();
                objparams.SystemIP = GetIP();
                objparams.CreatedBy = hfuserid.Value;
                objparams.UpdatedBY = "";
                objparams.UpdatedDate = "";
                int resultsia = ubal.SaveSIAExemption(objparams);
            }
            rbal.UpdateCOLTOLAOApproverejectstatus("16", reqid, "LAO Appointed By Super Admin", hfuserid.Value, "", "", "");

        }


        public void COLUpdatestatus(string regid, string status, string remarks, string fstatus, string Col_FilePath)
        {

            string newfile = "", jcpath = "";
            string user = hfuserid.Value;
            string path = "";
            if (status == "14")
            {
                path = Col_FilePath;
            }
            else
            {
                path = "";
            }
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            bool res = rbal.UpdateCOLApproverejectstatus(status, regid, remarks, user, fstatus, path);
            if (res)
            {
                if (status == "3")
                {
                    // ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to JC Successfully','success');", true);

                }
                if (status == "14")
                {
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Approved Successfully','success');", true);

                }


            }



        }

        public void JCUpdatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "", jcpath = "";
            string user = hfuserid.Value;

            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            // string filename = Path.GetFileNameWithoutExtension(path);
            bool res = rbal.UpdateJCApproverejectstatus(status, regid, remarks, user, fstatus, jcpath);
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            if (res)
            {
                if (status == "5")
                {
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to DRO Successfully','success');", true);
                    ////sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    //BindJCRequestReport("");
                    //pnlgrid.Visible = true;
                    //pnlform.Visible = false;
                }
                if (status == "6")
                {
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to Collector Successfully','success');", true);
                    ////sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    //BindJCRequestReport("");
                    //pnlgrid.Visible = true;
                    //pnlform.Visible = false;
                }



            }




        }


        public void DROUpdatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "";
            string user = hfuserid.Value;

            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");

            bool res = rbal.UpdateDROApproverejectstatus(status, regid, remarks, user, fstatus, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            if (res)
            {
                if (status == "8")
                {

                }

                if (status == "9")
                {

                }

            }


        }

        public void AOUpdatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "";
            string user = hfuserid.Value;

            bool res = rbal.UpdateAOApproverejectstatus(status, regid, remarks, user, fstatus, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            if (res)
            {
                if (status == "11")
                {

                }

                if (status == "12")
                {

                }

            }

        }

        public void SAUpdatestatus(string regid, string status, string remarks, string fstatus)
        {
            string user = hfuserid.Value;

            bool res = rbal.UpdateSECAsstApproverejectstatus(status, regid, remarks, user, fstatus, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            if (res)
            {
                if (status == "14")
                {

                }

                if (status == "15")
                {

                }

            }


        }
        #endregion

        #region Appointments
        public void AppointmentDTAH(string pid, string regid, string did)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            UsersBAL obj = new UsersBAL();
            DataTable dt = new DataTable();
            dt.Columns.Add("ProjectID");
            dt.Columns.Add("RequisitionNumber");
            dt.Columns.Add("DistrictID");
            dt.Columns.Add("NameOfTheTahsildar");
            dt.Columns.Add("PresentWorkingDesignation");
            dt.Columns.Add("PhoneNo");
            dt.Columns.Add("ConfirmPhoneNO");
            dt.Columns.Add("Email");
            dt.Columns.Add("ConfirmEmail");
            dt.Columns.Add("CreatedBy");
            dt.Columns.Add("SystemIP");
            DataRow dr = dt.NewRow();
            dr["ProjectID"] = pid;
            dr["RequisitionNumber"] = "";
            dr["DistrictID"] = did;
            dr["NameOfTheTahsildar"] = "NA";
            dr["PresentWorkingDesignation"] = "NA";
            dr["PhoneNo"] = "NA";
            dr["ConfirmPhoneNO"] = "NA";
            dr["Email"] = "NA";
            dr["ConfirmEmail"] = "NA";
            dr["CreatedBy"] = portalUser.UserID.ToString().Trim();
            dr["SystemIP"] = GetIP();
            dt.Rows.Add(dr);
            AppointmentTahsildar_Params objparams = new AppointmentTahsildar_Params();
            objparams.ProjectID = pid;
            objparams.RequisitionNumber = "";
            //objparams.DistrictID = txtDistrictName.Text.ToString().Trim();
            objparams.DistrictID = did;
            objparams.NameofTahsildar = "NA";
            objparams.PresentWorkDesignation = "NA";
            objparams.PhoneNo = "NA";
            objparams.ConfirmPhoneNo = "NA";
            objparams.EMail = "NA";
            objparams.ConfirmEMail = "NA";
            objparams.CreatedBy = portalUser.UserID.ToString().Trim();
            objparams.SystemIP = GetIP();
            objparams.dt = dt;
            DataTable result = obj.Save_AppointmentTahsildarDetails(objparams);
            bool lres = rbal.UPdateLAOAppointment(pid, regid, portalUser.UserID.ToString(), hfuserid.Value);

            bool ares = rbal.UPdateDTAHAppointment(pid, regid, result.Rows[0]["UserID"].ToString(), hfuserid.Value);

        }


        public void AppointmentofRI(string pid, string regid, string did)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            UsersBAL obj = new UsersBAL();
            DataTable dt = new DataTable();
            dt.Columns.Add("ProjectID");
            dt.Columns.Add("RequisitionNumber");
            dt.Columns.Add("DistrictID");
            dt.Columns.Add("NameOfTheRI");
            dt.Columns.Add("PresentWorkingDesignation");
            dt.Columns.Add("PhoneNo");
            dt.Columns.Add("ConfirmPhoneNO");
            dt.Columns.Add("Email");
            dt.Columns.Add("ConfirmEmail");
            dt.Columns.Add("CreatedBy");
            dt.Columns.Add("SystemIP");
            string Reqid = "";
            DataRow dr = dt.NewRow();
            dr["ProjectID"] = pid;
            dr["RequisitionNumber"] = "";
            dr["DistrictID"] = did;
            dr["NameOfTheRI"] = "NA";
            dr["PresentWorkingDesignation"] = "NA";
            dr["PhoneNo"] = "NA";
            dr["ConfirmPhoneNO"] = "NA";
            dr["Email"] = "NA";
            dr["ConfirmEmail"] = "NA";
            dr["CreatedBy"] = portalUser.UserID.ToString().Trim();
            dr["SystemIP"] = GetIP();
            dt.Rows.Add(dr);

            AppointmentSpecialRI_Params robjparams = new AppointmentSpecialRI_Params();
            robjparams.ProjectID = pid;
            robjparams.RequisitionNumber = "";

            robjparams.DistrictID = did;
            robjparams.NameOfRI = "NA";
            robjparams.PresentWorkDesignation = "NA";
            robjparams.PhoneNo = "NA";
            robjparams.ConfirmPhoneNo = "NA";
            robjparams.EMail = "NA";
            robjparams.ConfirmEMail = "NA";
            robjparams.CreatedBy = portalUser.UserID.ToString().Trim();
            robjparams.SystemIP = GetIP();
            robjparams.dt = dt;
            DataTable result = obj.Save_AppointmentSpecialRIDetails(robjparams);
            bool ares = rbal.UPdateRIAppointment(pid, regid, result.Rows[0]["UserID"].ToString(), hfuserid.Value);

        }

        public void AppointmentofDIOS(string pid, string regid, string did)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            DataTable dtDist = new DataTable();

            Sendmail sm = new Sendmail();
            UsersBAL obj = new UsersBAL();
            DataTable dt = new DataTable();
            dt.Columns.Add("ProjectID");
            dt.Columns.Add("RequisitionNumber");
            dt.Columns.Add("DistrictID");
            dt.Columns.Add("NameOfTheDI");
            dt.Columns.Add("PresentWorkingDesignation");
            dt.Columns.Add("PhoneNo");
            dt.Columns.Add("ConfirmPhoneNO");
            dt.Columns.Add("Email");
            dt.Columns.Add("ConfirmEmail");
            dt.Columns.Add("CreatedBy");
            dt.Columns.Add("SystemIP");
            string Reqid = "";
            DataRow dr = dt.NewRow();
            dr["ProjectID"] = pid;
            dr["RequisitionNumber"] = "";
            dr["DistrictID"] = did;
            dr["NameOfTheDI"] = "NA";
            dr["PresentWorkingDesignation"] = "NA";
            dr["PhoneNo"] = "NA";
            dr["ConfirmPhoneNO"] = "NA";
            dr["Email"] = "NA";
            dr["ConfirmEmail"] = "NA";
            dr["CreatedBy"] = portalUser.UserID.ToString().Trim();
            dr["SystemIP"] = GetIP();
            dt.Rows.Add(dr);

            AppointmentDeputyInspectorSurvey_Params objparams = new AppointmentDeputyInspectorSurvey_Params();
            objparams.ProjectID = pid;
            objparams.RequisitionNumber = "";
            //objparams.DistrictID = txtDistrictName.Text.ToString().Trim();
            objparams.DistrictID = did;
            objparams.NameOfDeputyInspector = "NA";
            objparams.PresentWorkDesignation = "NA";
            objparams.PhoneNo = "NA";
            objparams.ConfirmPhoneNo = "NA";
            objparams.EMail = "NA";
            objparams.ConfirmEMail = "NA";
            objparams.CreatedBy = portalUser.UserID.ToString().Trim();
            objparams.SystemIP = GetIP();
            objparams.dt = dt;
            DataTable result = obj.Save_AppointmentDeputyInspectorDetailsDI(objparams);
            bool ares = rbal.UPdateDIOSAppointment(pid, regid, result.Rows[0]["UserID"].ToString(), hfuserid.Value);

        }

        public void AppointmentofSurveyor(string pid, string regid, string did)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            DataTable dtDist = new DataTable();

            Sendmail sm = new Sendmail();
            UsersBAL obj = new UsersBAL();
            DataTable dt = new DataTable();
            dt.Columns.Add("ProjectID");
            dt.Columns.Add("RequisitionNumber");
            dt.Columns.Add("DistrictID");
            dt.Columns.Add("NameOfTheDeputyTahsildar");
            dt.Columns.Add("PresentWorkingDesignation");
            dt.Columns.Add("PhoneNo");
            dt.Columns.Add("ConfirmPhoneNO");
            dt.Columns.Add("Email");
            dt.Columns.Add("ConfirmEmail");
            dt.Columns.Add("CreatedBy");
            dt.Columns.Add("SystemIP");
            string Reqid = "";
            DataRow dr = dt.NewRow();
            dr["ProjectID"] = pid;
            dr["RequisitionNumber"] = "";
            dr["DistrictID"] = did;
            dr["NameOfTheDeputyTahsildar"] = "NA";
            dr["PresentWorkingDesignation"] = "NA";
            dr["PhoneNo"] = "NA";
            dr["ConfirmPhoneNO"] = "NA";
            dr["Email"] = "NA";
            dr["ConfirmEmail"] = "NA";
            dr["CreatedBy"] = portalUser.UserID.ToString().Trim();
            dr["SystemIP"] = GetIP();
            dt.Rows.Add(dr);

            AppointmentDeputyTahsildar_Params objparams = new AppointmentDeputyTahsildar_Params();
            objparams.ProjectID = pid;
            objparams.RequisitionNumber = "";
            //objparams.DistrictID = txtDistrictName.Text.ToString().Trim();
            objparams.DistrictID = did;
            objparams.NameofDeputyTahsildar = "NA";
            objparams.PresentWorkDesignation = "NA";
            objparams.PhoneNo = "NA";
            objparams.ConfirmPhoneNo = "NA";
            objparams.EMail = "NA";
            objparams.ConfirmEMail = "NA";
            objparams.CreatedBy = portalUser.UserID.ToString().Trim();
            objparams.SystemIP = GetIP();
            objparams.dt = dt;
            DataTable result = obj.Save_AppointmentDeputyTahsildarDetails(objparams);
            bool ares = rbal.UPdateSURVEYORAppointment(pid, regid, result.Rows[0]["UserID"].ToString(), hfuserid.Value);

        }

        public void AppointmentofDEO(string pid, string regid, string did)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            DataTable dtDist = new DataTable();

            Sendmail sm = new Sendmail();
            UsersBAL obj = new UsersBAL();
            Appointment_CO_Params objparams = new Appointment_CO_Params();
            DataTable dt = new DataTable();
            dt.Columns.Add("ProjectID");
            dt.Columns.Add("RequisitionNumber");
            dt.Columns.Add("DistrictID");
            dt.Columns.Add("NameoftheComputerOperator");
            dt.Columns.Add("PresentWorkingDesignation");
            dt.Columns.Add("PhoneNo");
            dt.Columns.Add("ConfirmPhoneNO");
            dt.Columns.Add("Email");
            dt.Columns.Add("ConfirmEmail");
            dt.Columns.Add("CreatedBy");
            dt.Columns.Add("SystemIP");

            DataRow dr = dt.NewRow();
            dr["ProjectID"] = pid;
            dr["RequisitionNumber"] = "";
            dr["DistrictID"] = did;
            dr["NameoftheComputerOperator"] = "NA";
            dr["PresentWorkingDesignation"] = "NA";
            dr["PhoneNo"] = "NA";
            dr["ConfirmPhoneNO"] = "NA";
            dr["Email"] = "NA";
            dr["ConfirmEmail"] = "NA";
            dr["CreatedBy"] = portalUser.UserID.ToString().Trim();
            dr["SystemIP"] = GetIP();
            dt.Rows.Add(dr);

            objparams.ProjectID = pid;

            objparams.DistrictID = did;
            objparams.NameoftheComputerOperator = "NA";

            objparams.CreatedBy = portalUser.UserID.ToString().Trim();
            objparams.dt = dt;

            DataTable result = obj.Save_Appointment_CO(objparams);

            bool ares = rbal.UPdateDEOAppointment(pid, regid, result.Rows[0]["UserID"].ToString(), hfuserid.Value);

        }
        #endregion

        #region Reguisions Approval LAO FLow
        public void LAOForwardFlow(string pid, string regid, string did)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string user = hfuserid.Value;
            DataSet result = new DataSet();
            result = rbal.GetusersBrowndata(pid, user);
            string Dtahuser = result.Tables[0].Rows[0]["Tah_UserID"].ToString();
            string riuser = result.Tables[0].Rows[0]["RI_UserID"].ToString();
            string diosuser = result.Tables[0].Rows[0]["DI_UserID"].ToString();
            string lsuser = result.Tables[0].Rows[0]["DTah_UserID"].ToString();
            string deouser = result.Tables[0].Rows[0]["CO_UserID"].ToString();
            if (Dtahuser != "")
            {
                rbal.UPdateLAOAppointment(pid, regid, portalUser.UserID.ToString(), hfuserid.Value);
                rbal.UPdateDTAHAppointment(pid, regid, Dtahuser, hfuserid.Value);
            }
            else
            {
                AppointmentDTAH(pid, regid, did);
                //AppointmentofRI(pid, regid, did);
                //
                //
                //
            }
            if (riuser != "")
            {
                rbal.UPdateRIAppointment(pid, regid, riuser, Dtahuser);
            }
            else
            {
                AppointmentofRI(pid, regid, did);
            }
            if (diosuser != "")
            {
                rbal.UPdateDIOSAppointment(pid, regid, diosuser, riuser);
            }
            else
            {
                AppointmentofDIOS(pid, regid, did);
            }
            if (lsuser != "")
            {
                rbal.UPdateSURVEYORAppointment(pid, regid, lsuser, diosuser);
            }
            else
            {
                AppointmentofSurveyor(pid, regid, did);

            }
            if (deouser != "")
            {
                rbal.UPdateDEOAppointment(pid, regid, deouser, lsuser);
            }
            else
            {
                AppointmentofDEO(pid, regid, did);
            }

            rbal.UpdateLAOApproverejectstatus("17", regid, "Forward to DTAH", user, "", "");
            rbal.UpdateTAHApproverejectstatus("30", regid, "Forward to RI", user, "", "");
            rbal.UpdateRIApproverejectstatus("27", regid, "Forward to DIOS", user, "", "");
            rbal.UpdateDIOSApproverejectstatus("26", regid, "Forward to Surveyor", user, "", "");
            rbal.UpdateDepTAHApproverejectstatus("22", regid, "Forward to DEO", user, "", "");

        }
        #endregion

        public string GetIP()
        {
            try
            {
                string ipaddress = string.Empty;
                ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
                if (ipaddress == "" || ipaddress == null)
                    ipaddress = Request.ServerVariables["REMOTE_ADDR"];

                return ipaddress;
            }
            catch (Exception)
            {

                throw;
            }

        }

        #region " LAO Return Flow "

        private void BindAppendix1ALAO(string AppNo)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1ADetailsComp(AppNo.Trim());

                if (dsAG.Tables.Count > 0)
                {
                    dtAG = dsAG.Tables[0];
                }
                if (dsAG.Tables.Count > 1)
                {
                    dtAGChild = dsAG.Tables[1];
                }

                if (dtAG.Rows.Count > 0)
                {
                    lblAutoID.Text = dtAG.Rows[0]["App1_AgriID"].ToString(); // ID,
                    lblApp1_LAO_ID.Text = dtAG.Rows[0]["App1_LAO_ID"].ToString();
                }
                gvAGFinalNew.DataSource = dtAGChild;
                gvAGFinalNew.DataBind();
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindAppendix1ADetails(string ProjectID)
        {
            try
            {



                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1ADetailsDTah(ProjectID.Trim());


                //hlAppendix1DocView.Visible = false;
                //hlAppendix1DPR.Visible = false;
                //hlAppendix1DigitalMap.Visible = false;

                if (dsAG.Tables.Count > 0)
                {
                    dtAG = dsAG.Tables[0];
                }
                if (dsAG.Tables.Count > 1)
                {
                    dtAGChild = dsAG.Tables[1];
                }

                if (dtAG.Rows.Count > 0)
                {
                    lblAutoID.Text = dtAG.Rows[0]["App1_AgriID"].ToString(); // ID,
                    lblApp1_LAO_ID.Text = dtAG.Rows[0]["App1_LAO_ID"].ToString();

                }
                if (dtAGChild.Rows.Count > 0)
                {
                    ViewState["AGbody"] = dtAGChild;

                    gvAGFinalNew.DataSource = dtAGChild;
                    gvAGFinalNew.DataBind();
                }
                else
                {
                    gvAGFinalNew.DataSource = dtAGChild;
                    gvAGFinalNew.DataBind();

                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void SaveLAOReturnFlowDEO()
        {
            try
            {
                RequestsBAL rbal = new RequestsBAL();
                Appendix1Dal appendix1 = new Appendix1Dal();
                appendix1.App1_AgriID = lblAutoID.Text.Trim();
                appendix1.Project_Id = hfappno.Value;
                appendix1.Project_Name = ddlProjectName.SelectedItem.Text.Trim();
                appendix1.DistrictID = ddlDistrict.SelectedValue.Trim();
                appendix1.MandalID = "";
                appendix1.VillageID = "";
                appendix1.HabitationID = "";
                appendix1.RSR_SurveyNo = "";
                appendix1.RSR_Sub_Division = "";

                #region " AG "

                DataTable dtAGData = new DataTable();

                dtAGData.Columns.AddRange(new DataColumn[47] {new DataColumn("App1_AgriChildID"), new DataColumn("RSR_SurveyNo"),
                            new DataColumn("RSR_TotalExtent"),new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                            new DataColumn("ClasificationLand"),new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"),
                            new DataColumn("Father_HusbandName"),
                            new DataColumn("PattadharExtent"), new DataColumn("ExtentSelection"),new DataColumn("AreaUnderRequisition"),
                            new DataColumn("East"), new DataColumn("West"),new DataColumn("North"),new DataColumn("South"),
                            new DataColumn("Mobile_Number"),new DataColumn("LandTypeID"),new DataColumn("DistID"),
                            new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("SupportingDocument_FilePath"),new DataColumn("LAO_Proceedings_FilePath"),new DataColumn("Survey_Map_FilePath"),
                            new DataColumn("Edit_Flag"),
                            new DataColumn("PattadarPassBookID"),new DataColumn("PattadarPassBook_FilePath"),
                            new DataColumn("OneBID"),new DataColumn("OneB_FilePath"),
                            new DataColumn("AdangalID"),new DataColumn("Adangal_FilePath"),
                            new DataColumn("DFormPattaID"),new DataColumn("DFormPatta_FilePath"),
                            new DataColumn("ECID"),new DataColumn("EC_FilePath"),
                            new DataColumn("RegistrationDocumentID"),new DataColumn("RegistrationDocument_FilePath"),
                            new DataColumn("LinkDocumentID"),new DataColumn("LinkDocument_FilePath"),
                            new DataColumn("WillID"),new DataColumn("Will_FilePath"),
                            new DataColumn("FamilyMemberCertificateID"),new DataColumn("FamilyMemberCertificate_FilePath"),
                            new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count")

                        }); //

                appendix1.Area_Agri_Land = txtAGLandArea.Text;
                appendix1.Reason_Agri = "";//txtAGReason.Text;

                appendix1.Accurate_Extent_Filepath = "";// txtCombinedFilepath.Text;
                appendix1.DPR_Filepath = "";//txtDPRFilepath.Text;
                appendix1.DigitalMap_FilePath = "";// txtDigitalmapFilepath.Text;

                #region " Main "


                if (gvAGFinalNew.Rows.Count > 0)
                {
                    foreach (GridViewRow row in gvAGFinalNew.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            Label lblMandalID = row.FindControl("lblMandalID") as Label;
                            Label lblVillageID = row.FindControl("lblVillageID") as Label;
                            Label lblRSRSurveyNo = row.FindControl("lblRSRSurveyNo") as Label;
                            Label lblRSRExtent = row.FindControl("lblRSRExtent") as Label;
                            Label lblRSRSubDivision = row.FindControl("lblRSRSubDivision") as Label;
                            Label lblRSRSubDivExtent = row.FindControl("lblRSRSubDivExtent") as Label;
                            Label lblLandClassification = row.FindControl("lblLandClassification") as Label;
                            Label lblLandType = row.FindControl("lblLandType") as Label;
                            Label lblKhathaNo = row.FindControl("lblKhathaNo") as Label;
                            Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                            Label lblPattadharName = row.FindControl("lblPattadharName") as Label;
                            Label lblFatherName = row.FindControl("lblFatherName") as Label;
                            Label lblPhoneNo = row.FindControl("lblPhoneNo") as Label;
                            Label lblPattadharExtent = row.FindControl("lblPattadharExtent") as Label;
                            Label lblExtentSelection = row.FindControl("lblExtentSelection") as Label;
                            Label lblAreaunderRequisition = row.FindControl("lblAreaunderRequisition") as Label;
                            Label lblEast = row.FindControl("lblEast") as Label;
                            Label lblWest = row.FindControl("lblWest") as Label;
                            Label lblNorth = row.FindControl("lblNorth") as Label;
                            Label lblSouth = row.FindControl("lblSouth") as Label;
                            Label lblType = row.FindControl("lblType") as Label;

                            Label lblCount = row.FindControl("lblCount") as Label;

                            Label lblChildAutoID = (Label)row.FindControl("lblChildAutoID");
                            Label lblApp1_Agri_Child_LAO_ID = (Label)row.FindControl("lblApp1_Agri_Child_LAO_ID");

                            lblChildAutoIDEdit.Text = lblChildAutoID.Text;

                            lblApp1_Agri_Child_LAO_IDEdit.Text = lblApp1_Agri_Child_LAO_ID.Text;



                            string ExtentSelection = lblExtentSelection.Text.Trim();
                            string EditFalg = "N";

                            string SupportingDocFilpath = "", LAOProceedingsFilpath = "", SurveyMapFilpath = "";

                            string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "", AdangalID = "", Adangal_FilePath = "",
                                DFormPattaID = "", DFormPatta_FilePath = "", ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                                LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                                FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";


                            PattadarPassBookID = "";// lblPattadarPassBookID.Text;
                            PattadarPassBook_FilePath = "";//lblPattadarPassBook_FilePath.Text;

                            OneBID = "";//lblOneBID.Text;
                            OneB_FilePath = "";//lblOneB_FilePath.Text;

                            AdangalID = "";//lblAdangalID.Text;
                            Adangal_FilePath = "";//lblAdangal_FilePath.Text;

                            DFormPattaID = "";//lblDFormPattaID.Text;
                            DFormPatta_FilePath = "";//lblDFormPatta_FilePath.Text;

                            ECID = "";//lblECID.Text;
                            EC_FilePath = "";//lblEC_FilePath.Text;

                            RegistrationDocumentID = "";//lblRegistrationDocumentID.Text;
                            RegistrationDocument_FilePath = "";//lblRegistrationDocument_FilePath.Text;

                            LinkDocumentID = "";//lblLinkDocumentID.Text;
                            LinkDocument_FilePath = "";//lblLinkDocument_FilePath.Text;

                            WillID = "";//lblWillID.Text;
                            Will_FilePath = "";//lblWill_FilePath.Text;

                            FamilyMemberCertificateID = "";//lblFamilyMemberCertificateID.Text;
                            FamilyMemberCertificate_FilePath = "";//lblFamilyMemberCertificate_FilePath.Text;



                            dtAGData.Rows.Add(lblChildAutoIDEdit.Text.Trim(),
                                lblRSRSurveyNo.Text.Trim(), lblRSRExtent.Text.Trim(), lblRSRSubDivision.Text.Trim(),
                                lblRSRSubDivExtent.Text.Trim(), lblLandClassification.Text.Trim(), lblKhathaNo.Text.Trim(),
                                lblAadharNo.Text.Trim(), lblPattadharName.Text.Trim(), lblFatherName.Text.Trim(),
                                lblPattadharExtent.Text.Trim(), ExtentSelection, lblAreaunderRequisition.Text.Trim(),
                                lblEast.Text.Trim(), lblWest.Text.Trim(), lblNorth.Text.Trim(), lblSouth.Text.Trim(),
                                lblPhoneNo.Text.Trim(),
                                lblLandType.Text.Trim(),
                                ddlDistrict.SelectedValue.Trim(),
                                lblMandalID.Text.Trim(), lblVillageID.Text.Trim(),
                                SupportingDocFilpath, LAOProceedingsFilpath, SurveyMapFilpath, EditFalg,
                                PattadarPassBookID, PattadarPassBook_FilePath,
                                OneBID, OneB_FilePath, AdangalID, Adangal_FilePath,
                                DFormPattaID, DFormPatta_FilePath, ECID, EC_FilePath, RegistrationDocumentID, RegistrationDocument_FilePath,
                                LinkDocumentID, LinkDocument_FilePath, WillID, Will_FilePath,
                                FamilyMemberCertificateID, FamilyMemberCertificate_FilePath,
                                lblType.Text.Trim(), "", lblCount.Text.Trim()
                                ); //

                        }
                        //}
                    }
                }
                #endregion



                appendix1.Agri_LAO_Type = dtAGData;

                #endregion

                appendix1.Create_By = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();

                int result = objbal.SaveAppendix1AGComp(appendix1);



            }
            catch (Exception)
            {

                throw;
            }
        }



        private void SaveLAOReturnFlowLS()
        {
            try
            {
                Appendix1Dal appendix1 = new Appendix1Dal();

                #region " Main "

                if (gvAGFinalNew.Rows.Count > 0)
                {
                    foreach (GridViewRow row in gvAGFinalNew.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            Label lblPattadarPassBookID = row.FindControl("lblPattadarPassBookID") as Label;
                            Label lblPattadarPassBook_FilePath = row.FindControl("lblPattadarPassBook_FilePath") as Label;

                            Label lblOneBID = row.FindControl("lblOneBID") as Label;
                            Label lblOneB_FilePath = row.FindControl("lblOneB_FilePath") as Label;

                            Label lblAdangalID = row.FindControl("lblAdangalID") as Label;
                            Label lblAdangal_FilePath = row.FindControl("lblAdangal_FilePath") as Label;

                            Label lblDFormPattaID = row.FindControl("lblDFormPattaID") as Label;
                            Label lblDFormPatta_FilePath = row.FindControl("lblDFormPatta_FilePath") as Label;

                            Label lblECID = row.FindControl("lblECID") as Label;
                            Label lblEC_FilePath = row.FindControl("lblEC_FilePath") as Label;

                            Label lblRegistrationDocumentID = row.FindControl("lblRegistrationDocumentID") as Label;
                            Label lblRegistrationDocument_FilePath = row.FindControl("lblRegistrationDocument_FilePath") as Label;

                            Label lblLinkDocumentID = row.FindControl("lblLinkDocumentID") as Label;
                            Label lblLinkDocument_FilePath = row.FindControl("lblLinkDocument_FilePath") as Label;

                            Label lblWillID = row.FindControl("lblWillID") as Label;
                            Label lblWill_FilePath = row.FindControl("lblWill_FilePath") as Label;

                            Label lblFamilyMemberCertificateID = row.FindControl("lblFamilyMemberCertificateID") as Label;
                            Label lblFamilyMemberCertificate_FilePath = row.FindControl("lblFamilyMemberCertificate_FilePath") as Label;

                            Label lblMandalID = row.FindControl("lblMandalID") as Label;
                            Label lblVillageID = row.FindControl("lblVillageID") as Label;
                            Label lblRSRSurveyNo = row.FindControl("lblRSRSurveyNo") as Label;
                            Label lblRSRExtent = row.FindControl("lblRSRExtent") as Label;
                            Label lblRSRSubDivision = row.FindControl("lblRSRSubDivision") as Label;
                            Label lblRSRSubDivExtent = row.FindControl("lblRSRSubDivExtent") as Label;
                            Label lblLandClassification = row.FindControl("lblLandClassification") as Label;
                            Label lblLandType = row.FindControl("lblLandType") as Label;
                            Label lblKhathaNo = row.FindControl("lblKhathaNo") as Label;
                            Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                            Label lblPattadharName = row.FindControl("lblPattadharName") as Label;
                            Label lblFatherName = row.FindControl("lblFatherName") as Label;
                            Label lblPhoneNo = row.FindControl("lblPhoneNo") as Label;
                            Label lblPattadharExtent = row.FindControl("lblPattadharExtent") as Label;
                            Label lblExtentSelection = row.FindControl("lblExtentSelection") as Label;
                            Label lblAreaunderRequisition = row.FindControl("lblAreaunderRequisition") as Label;
                            Label lblEast = row.FindControl("lblEast") as Label;
                            Label lblWest = row.FindControl("lblWest") as Label;
                            Label lblNorth = row.FindControl("lblNorth") as Label;
                            Label lblSouth = row.FindControl("lblSouth") as Label;
                            Label lblType = row.FindControl("lblType") as Label;

                            Label lblCount = row.FindControl("lblCount") as Label;

                            Label lblChildAutoID = (Label)row.FindControl("lblChildAutoID");
                            Label lblApp1_Agri_Child_LAO_ID = (Label)row.FindControl("lblApp1_Agri_Child_LAO_ID");

                            string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "",
                                AdangalID = "", Adangal_FilePath = "", DFormPattaID = "", DFormPatta_FilePath = "",
                                ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                                LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                                FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";

                            PattadarPassBookID = lblPattadarPassBookID.Text;
                            PattadarPassBook_FilePath = lblPattadarPassBook_FilePath.Text;

                            OneBID = lblOneBID.Text;
                            OneB_FilePath = lblOneB_FilePath.Text;

                            AdangalID = lblAdangalID.Text;
                            Adangal_FilePath = lblAdangal_FilePath.Text;

                            DFormPattaID = lblDFormPattaID.Text;
                            DFormPatta_FilePath = lblDFormPatta_FilePath.Text;

                            ECID = lblECID.Text;
                            EC_FilePath = lblEC_FilePath.Text;

                            RegistrationDocumentID = lblRegistrationDocumentID.Text;
                            RegistrationDocument_FilePath = lblRegistrationDocument_FilePath.Text;

                            LinkDocumentID = lblLinkDocumentID.Text;
                            LinkDocument_FilePath = lblLinkDocument_FilePath.Text;

                            WillID = lblWillID.Text;
                            Will_FilePath = lblWill_FilePath.Text;

                            FamilyMemberCertificateID = lblFamilyMemberCertificateID.Text;
                            FamilyMemberCertificate_FilePath = lblFamilyMemberCertificate_FilePath.Text;


                            appendix1.IDK = lblApp1_Agri_Child_LAO_ID.Text.Trim();
                            appendix1.PattadarPassBookID = PattadarPassBookID.Trim();
                            appendix1.PattadarPassBook_FilePath = PattadarPassBook_FilePath.Trim();
                            appendix1.OneBID = OneBID.Trim();
                            appendix1.OneB_FilePath = OneB_FilePath.Trim();
                            appendix1.AdangalID = AdangalID.Trim();
                            appendix1.Adangal_FilePath = Adangal_FilePath.Trim();
                            appendix1.DFormPattaID = DFormPattaID.Trim();
                            appendix1.DFormPatta_FilePath = DFormPatta_FilePath;
                            appendix1.ECID = ECID.Trim();
                            appendix1.EC_FilePath = EC_FilePath;
                            appendix1.RegistrationDocumentID = RegistrationDocumentID.Trim();
                            appendix1.RegistrationDocument_FilePath = RegistrationDocument_FilePath;
                            appendix1.LinkDocumentID = LinkDocumentID.Trim();
                            appendix1.LinkDocument_FilePath = LinkDocument_FilePath;
                            appendix1.WillID = WillID.Trim();
                            appendix1.Will_FilePath = Will_FilePath;
                            appendix1.FamilyMemberCertificateID = FamilyMemberCertificateID.Trim();
                            appendix1.FamilyMemberCertificate_FilePath = FamilyMemberCertificate_FilePath;
                            string ExtentSelection = "";
                            if (lblExtentSelection.Text.Trim().ToUpper() == "FULL" || lblExtentSelection.Text.Trim().ToUpper() == "F")
                            {
                                ExtentSelection = "F";
                            }
                            else if (lblExtentSelection.Text.Trim().ToUpper() == "PART" || lblExtentSelection.Text.Trim().ToUpper() == "P")
                            {
                                ExtentSelection = "P";
                            }
                            appendix1.PattadharExtent = lblPattadharExtent.Text.Trim();
                            appendix1.ExtentSelection = ExtentSelection;
                            appendix1.AreaUnderRequisition = lblAreaunderRequisition.Text;
                            appendix1.Create_By = hfuserid.Value.Trim();
                            appendix1.East = lblEast.Text;
                            appendix1.West = lblWest.Text;
                            appendix1.North = lblNorth.Text;
                            appendix1.South = lblSouth.Text;
                            string Type = "", SubType = "";
                            if (!string.IsNullOrEmpty(lblType.Text))
                            {
                                Type = lblType.Text.Trim();
                            }
                            appendix1.Structure_Type = Type.Trim();
                            appendix1.Structure_Sub_Type = SubType.Trim();
                            appendix1.Structure_Count = lblCount.Text;
                            Appendix1Bal objbal = new Appendix1Bal();

                            int result = objbal.UpdateAppendix1ADTah(appendix1);
                            objbal.UpdateAppendix1ADIOS(appendix1);
                            objbal.UpdateAppendix1ARI(appendix1);
                            objbal.UpdateAppendix1ATah(appendix1);
                            objbal.UpdateAppendix1ALAO(appendix1);

                        }
                    }

                }
                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }


        private void SaveLAOReturnFlowDIOS()
        {
            try
            {
                Appendix1Dal appendix1 = new Appendix1Dal();

                #region " Main "


                if (gvAGFinalNew.Rows.Count > 0)
                {
                    int rescount = 0, checkedcount = 0;
                    foreach (GridViewRow row in gvAGFinalNew.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {

                            checkedcount = checkedcount + 1;

                            Label lblPattadarPassBookID = row.FindControl("lblPattadarPassBookID") as Label;
                            Label lblPattadarPassBook_FilePath = row.FindControl("lblPattadarPassBook_FilePath") as Label;

                            Label lblOneBID = row.FindControl("lblOneBID") as Label;
                            Label lblOneB_FilePath = row.FindControl("lblOneB_FilePath") as Label;

                            Label lblAdangalID = row.FindControl("lblAdangalID") as Label;
                            Label lblAdangal_FilePath = row.FindControl("lblAdangal_FilePath") as Label;

                            Label lblDFormPattaID = row.FindControl("lblDFormPattaID") as Label;
                            Label lblDFormPatta_FilePath = row.FindControl("lblDFormPatta_FilePath") as Label;

                            Label lblECID = row.FindControl("lblECID") as Label;
                            Label lblEC_FilePath = row.FindControl("lblEC_FilePath") as Label;

                            Label lblRegistrationDocumentID = row.FindControl("lblRegistrationDocumentID") as Label;
                            Label lblRegistrationDocument_FilePath = row.FindControl("lblRegistrationDocument_FilePath") as Label;

                            Label lblLinkDocumentID = row.FindControl("lblLinkDocumentID") as Label;
                            Label lblLinkDocument_FilePath = row.FindControl("lblLinkDocument_FilePath") as Label;

                            Label lblWillID = row.FindControl("lblWillID") as Label;
                            Label lblWill_FilePath = row.FindControl("lblWill_FilePath") as Label;

                            Label lblFamilyMemberCertificateID = row.FindControl("lblFamilyMemberCertificateID") as Label;
                            Label lblFamilyMemberCertificate_FilePath = row.FindControl("lblFamilyMemberCertificate_FilePath") as Label;

                            Label lblMandalID = row.FindControl("lblMandalID") as Label;
                            Label lblVillageID = row.FindControl("lblVillageID") as Label;
                            Label lblRSRSurveyNo = row.FindControl("lblRSRSurveyNo") as Label;
                            Label lblRSRExtent = row.FindControl("lblRSRExtent") as Label;
                            Label lblRSRSubDivision = row.FindControl("lblRSRSubDivision") as Label;
                            Label lblRSRSubDivExtent = row.FindControl("lblRSRSubDivExtent") as Label;
                            Label lblLandClassification = row.FindControl("lblLandClassification") as Label;
                            Label lblLandType = row.FindControl("lblLandType") as Label;
                            Label lblKhathaNo = row.FindControl("lblKhathaNo") as Label;
                            Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                            Label lblPattadharName = row.FindControl("lblPattadharName") as Label;
                            Label lblFatherName = row.FindControl("lblFatherName") as Label;
                            Label lblPhoneNo = row.FindControl("lblPhoneNo") as Label;
                            Label lblPattadharExtent = row.FindControl("lblPattadharExtent") as Label;
                            Label lblExtentSelection = row.FindControl("lblExtentSelection") as Label;
                            Label lblAreaunderRequisition = row.FindControl("lblAreaunderRequisition") as Label;
                            Label lblEast = row.FindControl("lblEast") as Label;
                            Label lblWest = row.FindControl("lblWest") as Label;
                            Label lblNorth = row.FindControl("lblNorth") as Label;
                            Label lblSouth = row.FindControl("lblSouth") as Label;
                            Label lblType = row.FindControl("lblType") as Label;
                            //Label lblSubType = row.FindControl("lblSubType") as Label;
                            Label lblCount = row.FindControl("lblCount") as Label;

                            Label lblChildAutoID = (Label)row.FindControl("lblChildAutoID");
                            Label lblApp1_Agri_Child_LAO_ID = (Label)row.FindControl("lblApp1_Agri_Child_LAO_ID");

                            string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "",
                                AdangalID = "", Adangal_FilePath = "", DFormPattaID = "", DFormPatta_FilePath = "",
                                ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                                LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                                FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";

                            PattadarPassBookID = lblPattadarPassBookID.Text;
                            PattadarPassBook_FilePath = lblPattadarPassBook_FilePath.Text;

                            OneBID = lblOneBID.Text;
                            OneB_FilePath = lblOneB_FilePath.Text;

                            AdangalID = lblAdangalID.Text;
                            Adangal_FilePath = lblAdangal_FilePath.Text;

                            DFormPattaID = lblDFormPattaID.Text;
                            DFormPatta_FilePath = lblDFormPatta_FilePath.Text;

                            ECID = lblECID.Text;
                            EC_FilePath = lblEC_FilePath.Text;

                            RegistrationDocumentID = lblRegistrationDocumentID.Text;
                            RegistrationDocument_FilePath = lblRegistrationDocument_FilePath.Text;

                            LinkDocumentID = lblLinkDocumentID.Text;
                            LinkDocument_FilePath = lblLinkDocument_FilePath.Text;

                            WillID = lblWillID.Text;
                            Will_FilePath = lblWill_FilePath.Text;

                            FamilyMemberCertificateID = lblFamilyMemberCertificateID.Text;
                            FamilyMemberCertificate_FilePath = lblFamilyMemberCertificate_FilePath.Text;


                            appendix1.IDK = lblApp1_Agri_Child_LAO_ID.Text.Trim();
                            appendix1.PattadarPassBookID = PattadarPassBookID.Trim();
                            appendix1.PattadarPassBook_FilePath = PattadarPassBook_FilePath.Trim();
                            appendix1.OneBID = OneBID.Trim();
                            appendix1.OneB_FilePath = OneB_FilePath.Trim();
                            appendix1.AdangalID = AdangalID.Trim();
                            appendix1.Adangal_FilePath = Adangal_FilePath.Trim();
                            appendix1.DFormPattaID = DFormPattaID.Trim();
                            appendix1.DFormPatta_FilePath = DFormPatta_FilePath;
                            appendix1.ECID = ECID.Trim();
                            appendix1.EC_FilePath = EC_FilePath;
                            appendix1.RegistrationDocumentID = RegistrationDocumentID.Trim();
                            appendix1.RegistrationDocument_FilePath = RegistrationDocument_FilePath;
                            appendix1.LinkDocumentID = LinkDocumentID.Trim();
                            appendix1.LinkDocument_FilePath = LinkDocument_FilePath;
                            appendix1.WillID = WillID.Trim();
                            appendix1.Will_FilePath = Will_FilePath;
                            appendix1.FamilyMemberCertificateID = FamilyMemberCertificateID.Trim();
                            appendix1.FamilyMemberCertificate_FilePath = FamilyMemberCertificate_FilePath;

                            appendix1.Create_By = hfuserid.Value.Trim();

                            Appendix1Bal objbal = new Appendix1Bal();

                            int result = objbal.UpdateAppendix1ADIOS(appendix1);

                            if (result > 0)
                            {
                                rescount = rescount + 1;
                            }

                        }
                    }




                }
                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }

        private void SaveLAOReturnFlowRI()
        {
            try
            {
                Appendix1Dal appendix1 = new Appendix1Dal();

                #region " Main "


                if (gvAGFinalNew.Rows.Count > 0)
                {
                    int rescount = 0, checkedcount = 0;
                    foreach (GridViewRow row in gvAGFinalNew.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {

                            checkedcount = checkedcount + 1;

                            Label lblPattadarPassBookID = row.FindControl("lblPattadarPassBookID") as Label;
                            Label lblPattadarPassBook_FilePath = row.FindControl("lblPattadarPassBook_FilePath") as Label;

                            Label lblOneBID = row.FindControl("lblOneBID") as Label;
                            Label lblOneB_FilePath = row.FindControl("lblOneB_FilePath") as Label;

                            Label lblAdangalID = row.FindControl("lblAdangalID") as Label;
                            Label lblAdangal_FilePath = row.FindControl("lblAdangal_FilePath") as Label;

                            Label lblDFormPattaID = row.FindControl("lblDFormPattaID") as Label;
                            Label lblDFormPatta_FilePath = row.FindControl("lblDFormPatta_FilePath") as Label;

                            Label lblECID = row.FindControl("lblECID") as Label;
                            Label lblEC_FilePath = row.FindControl("lblEC_FilePath") as Label;

                            Label lblRegistrationDocumentID = row.FindControl("lblRegistrationDocumentID") as Label;
                            Label lblRegistrationDocument_FilePath = row.FindControl("lblRegistrationDocument_FilePath") as Label;

                            Label lblLinkDocumentID = row.FindControl("lblLinkDocumentID") as Label;
                            Label lblLinkDocument_FilePath = row.FindControl("lblLinkDocument_FilePath") as Label;

                            Label lblWillID = row.FindControl("lblWillID") as Label;
                            Label lblWill_FilePath = row.FindControl("lblWill_FilePath") as Label;

                            Label lblFamilyMemberCertificateID = row.FindControl("lblFamilyMemberCertificateID") as Label;
                            Label lblFamilyMemberCertificate_FilePath = row.FindControl("lblFamilyMemberCertificate_FilePath") as Label;

                            Label lblMandalID = row.FindControl("lblMandalID") as Label;
                            Label lblVillageID = row.FindControl("lblVillageID") as Label;
                            Label lblRSRSurveyNo = row.FindControl("lblRSRSurveyNo") as Label;
                            Label lblRSRExtent = row.FindControl("lblRSRExtent") as Label;
                            Label lblRSRSubDivision = row.FindControl("lblRSRSubDivision") as Label;
                            Label lblRSRSubDivExtent = row.FindControl("lblRSRSubDivExtent") as Label;
                            Label lblLandClassification = row.FindControl("lblLandClassification") as Label;
                            Label lblLandType = row.FindControl("lblLandType") as Label;
                            Label lblKhathaNo = row.FindControl("lblKhathaNo") as Label;
                            Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                            Label lblPattadharName = row.FindControl("lblPattadharName") as Label;
                            Label lblFatherName = row.FindControl("lblFatherName") as Label;
                            Label lblPhoneNo = row.FindControl("lblPhoneNo") as Label;
                            Label lblPattadharExtent = row.FindControl("lblPattadharExtent") as Label;
                            Label lblExtentSelection = row.FindControl("lblExtentSelection") as Label;
                            Label lblAreaunderRequisition = row.FindControl("lblAreaunderRequisition") as Label;
                            Label lblEast = row.FindControl("lblEast") as Label;
                            Label lblWest = row.FindControl("lblWest") as Label;
                            Label lblNorth = row.FindControl("lblNorth") as Label;
                            Label lblSouth = row.FindControl("lblSouth") as Label;
                            Label lblType = row.FindControl("lblType") as Label;
                            //Label lblSubType = row.FindControl("lblSubType") as Label;
                            Label lblCount = row.FindControl("lblCount") as Label;

                            Label lblChildAutoID = (Label)row.FindControl("lblChildAutoID");
                            Label lblApp1_Agri_Child_LAO_ID = (Label)row.FindControl("lblApp1_Agri_Child_LAO_ID");

                            string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "",
                                AdangalID = "", Adangal_FilePath = "", DFormPattaID = "", DFormPatta_FilePath = "",
                                ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                                LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                                FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";

                            PattadarPassBookID = lblPattadarPassBookID.Text;
                            PattadarPassBook_FilePath = lblPattadarPassBook_FilePath.Text;

                            OneBID = lblOneBID.Text;
                            OneB_FilePath = lblOneB_FilePath.Text;

                            AdangalID = lblAdangalID.Text;
                            Adangal_FilePath = lblAdangal_FilePath.Text;

                            DFormPattaID = lblDFormPattaID.Text;
                            DFormPatta_FilePath = lblDFormPatta_FilePath.Text;

                            ECID = lblECID.Text;
                            EC_FilePath = lblEC_FilePath.Text;

                            RegistrationDocumentID = lblRegistrationDocumentID.Text;
                            RegistrationDocument_FilePath = lblRegistrationDocument_FilePath.Text;

                            LinkDocumentID = lblLinkDocumentID.Text;
                            LinkDocument_FilePath = lblLinkDocument_FilePath.Text;

                            WillID = lblWillID.Text;
                            Will_FilePath = lblWill_FilePath.Text;

                            FamilyMemberCertificateID = lblFamilyMemberCertificateID.Text;
                            FamilyMemberCertificate_FilePath = lblFamilyMemberCertificate_FilePath.Text;


                            appendix1.IDK = lblApp1_Agri_Child_LAO_ID.Text.Trim();
                            appendix1.PattadarPassBookID = PattadarPassBookID.Trim();
                            appendix1.PattadarPassBook_FilePath = PattadarPassBook_FilePath.Trim();
                            appendix1.OneBID = OneBID.Trim();
                            appendix1.OneB_FilePath = OneB_FilePath.Trim();
                            appendix1.AdangalID = AdangalID.Trim();
                            appendix1.Adangal_FilePath = Adangal_FilePath.Trim();
                            appendix1.DFormPattaID = DFormPattaID.Trim();
                            appendix1.DFormPatta_FilePath = DFormPatta_FilePath;
                            appendix1.ECID = ECID.Trim();
                            appendix1.EC_FilePath = EC_FilePath;
                            appendix1.RegistrationDocumentID = RegistrationDocumentID.Trim();
                            appendix1.RegistrationDocument_FilePath = RegistrationDocument_FilePath;
                            appendix1.LinkDocumentID = LinkDocumentID.Trim();
                            appendix1.LinkDocument_FilePath = LinkDocument_FilePath;
                            appendix1.WillID = WillID.Trim();
                            appendix1.Will_FilePath = Will_FilePath;
                            appendix1.FamilyMemberCertificateID = FamilyMemberCertificateID.Trim();
                            appendix1.FamilyMemberCertificate_FilePath = FamilyMemberCertificate_FilePath;
                            appendix1.PattadharExtent = lblPattadharExtent.Text.Trim();
                            appendix1.Create_By = hfuserid.Value.Trim();

                            Appendix1Bal objbal = new Appendix1Bal();

                            int result = objbal.UpdateAppendix1ARI(appendix1);

                            if (result > 0)
                            {
                                rescount = rescount + 1;
                            }

                        }
                    }




                }
                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }

        private void SaveLAOReturnFlowDTah()
        {
            try
            {
                Appendix1Dal appendix1 = new Appendix1Dal();

                #region " Main "


                if (gvAGFinalNew.Rows.Count > 0)
                {
                    int rescount = 0, checkedcount = 0;
                    foreach (GridViewRow row in gvAGFinalNew.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {

                            checkedcount = checkedcount + 1;

                            Label lblPattadarPassBookID = row.FindControl("lblPattadarPassBookID") as Label;
                            Label lblPattadarPassBook_FilePath = row.FindControl("lblPattadarPassBook_FilePath") as Label;

                            Label lblOneBID = row.FindControl("lblOneBID") as Label;
                            Label lblOneB_FilePath = row.FindControl("lblOneB_FilePath") as Label;

                            Label lblAdangalID = row.FindControl("lblAdangalID") as Label;
                            Label lblAdangal_FilePath = row.FindControl("lblAdangal_FilePath") as Label;

                            Label lblDFormPattaID = row.FindControl("lblDFormPattaID") as Label;
                            Label lblDFormPatta_FilePath = row.FindControl("lblDFormPatta_FilePath") as Label;

                            Label lblECID = row.FindControl("lblECID") as Label;
                            Label lblEC_FilePath = row.FindControl("lblEC_FilePath") as Label;

                            Label lblRegistrationDocumentID = row.FindControl("lblRegistrationDocumentID") as Label;
                            Label lblRegistrationDocument_FilePath = row.FindControl("lblRegistrationDocument_FilePath") as Label;

                            Label lblLinkDocumentID = row.FindControl("lblLinkDocumentID") as Label;
                            Label lblLinkDocument_FilePath = row.FindControl("lblLinkDocument_FilePath") as Label;

                            Label lblWillID = row.FindControl("lblWillID") as Label;
                            Label lblWill_FilePath = row.FindControl("lblWill_FilePath") as Label;

                            Label lblFamilyMemberCertificateID = row.FindControl("lblFamilyMemberCertificateID") as Label;
                            Label lblFamilyMemberCertificate_FilePath = row.FindControl("lblFamilyMemberCertificate_FilePath") as Label;

                            Label lblMandalID = row.FindControl("lblMandalID") as Label;
                            Label lblVillageID = row.FindControl("lblVillageID") as Label;
                            Label lblRSRSurveyNo = row.FindControl("lblRSRSurveyNo") as Label;
                            Label lblRSRExtent = row.FindControl("lblRSRExtent") as Label;
                            Label lblRSRSubDivision = row.FindControl("lblRSRSubDivision") as Label;
                            Label lblRSRSubDivExtent = row.FindControl("lblRSRSubDivExtent") as Label;
                            Label lblLandClassification = row.FindControl("lblLandClassification") as Label;
                            Label lblLandType = row.FindControl("lblLandType") as Label;
                            Label lblKhathaNo = row.FindControl("lblKhathaNo") as Label;
                            Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                            Label lblPattadharName = row.FindControl("lblPattadharName") as Label;
                            Label lblFatherName = row.FindControl("lblFatherName") as Label;
                            Label lblPhoneNo = row.FindControl("lblPhoneNo") as Label;
                            Label lblPattadharExtent = row.FindControl("lblPattadharExtent") as Label;
                            Label lblExtentSelection = row.FindControl("lblExtentSelection") as Label;
                            Label lblAreaunderRequisition = row.FindControl("lblAreaunderRequisition") as Label;
                            Label lblEast = row.FindControl("lblEast") as Label;
                            Label lblWest = row.FindControl("lblWest") as Label;
                            Label lblNorth = row.FindControl("lblNorth") as Label;
                            Label lblSouth = row.FindControl("lblSouth") as Label;
                            Label lblType = row.FindControl("lblType") as Label;
                            //Label lblSubType = row.FindControl("lblSubType") as Label;
                            Label lblCount = row.FindControl("lblCount") as Label;

                            Label lblChildAutoID = (Label)row.FindControl("lblChildAutoID");
                            Label lblApp1_Agri_Child_LAO_ID = (Label)row.FindControl("lblApp1_Agri_Child_LAO_ID");

                            string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "",
                                AdangalID = "", Adangal_FilePath = "", DFormPattaID = "", DFormPatta_FilePath = "",
                                ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                                LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                                FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";

                            PattadarPassBookID = lblPattadarPassBookID.Text;
                            PattadarPassBook_FilePath = lblPattadarPassBook_FilePath.Text;

                            OneBID = lblOneBID.Text;
                            OneB_FilePath = lblOneB_FilePath.Text;

                            AdangalID = lblAdangalID.Text;
                            Adangal_FilePath = lblAdangal_FilePath.Text;

                            DFormPattaID = lblDFormPattaID.Text;
                            DFormPatta_FilePath = lblDFormPatta_FilePath.Text;

                            ECID = lblECID.Text;
                            EC_FilePath = lblEC_FilePath.Text;

                            RegistrationDocumentID = lblRegistrationDocumentID.Text;
                            RegistrationDocument_FilePath = lblRegistrationDocument_FilePath.Text;

                            LinkDocumentID = lblLinkDocumentID.Text;
                            LinkDocument_FilePath = lblLinkDocument_FilePath.Text;

                            WillID = lblWillID.Text;
                            Will_FilePath = lblWill_FilePath.Text;

                            FamilyMemberCertificateID = lblFamilyMemberCertificateID.Text;
                            FamilyMemberCertificate_FilePath = lblFamilyMemberCertificate_FilePath.Text;


                            appendix1.IDK = lblApp1_Agri_Child_LAO_ID.Text.Trim();
                            appendix1.PattadarPassBookID = PattadarPassBookID.Trim();
                            appendix1.PattadarPassBook_FilePath = PattadarPassBook_FilePath.Trim();
                            appendix1.OneBID = OneBID.Trim();
                            appendix1.OneB_FilePath = OneB_FilePath.Trim();
                            appendix1.AdangalID = AdangalID.Trim();
                            appendix1.Adangal_FilePath = Adangal_FilePath.Trim();
                            appendix1.DFormPattaID = DFormPattaID.Trim();
                            appendix1.DFormPatta_FilePath = DFormPatta_FilePath;
                            appendix1.ECID = ECID.Trim();
                            appendix1.EC_FilePath = EC_FilePath;
                            appendix1.RegistrationDocumentID = RegistrationDocumentID.Trim();
                            appendix1.RegistrationDocument_FilePath = RegistrationDocument_FilePath;
                            appendix1.LinkDocumentID = LinkDocumentID.Trim();
                            appendix1.LinkDocument_FilePath = LinkDocument_FilePath;
                            appendix1.WillID = WillID.Trim();
                            appendix1.Will_FilePath = Will_FilePath;
                            appendix1.FamilyMemberCertificateID = FamilyMemberCertificateID.Trim();
                            appendix1.FamilyMemberCertificate_FilePath = FamilyMemberCertificate_FilePath;

                            appendix1.Create_By = hfuserid.Value.Trim();

                            Appendix1Bal objbal = new Appendix1Bal();

                            int result = objbal.UpdateAppendix1ATah(appendix1);

                            if (result > 0)
                            {
                                rescount = rescount + 1;
                            }

                        }
                    }




                }
                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }

        private void SaveLAOReturnFlowLAO()
        {
            try
            {
                Appendix1Dal appendix1 = new Appendix1Dal();

                #region " Main "


                if (gvAGFinalNew.Rows.Count > 0)
                {
                    int rescount = 0, checkedcount = 0;
                    foreach (GridViewRow row in gvAGFinalNew.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {

                            checkedcount = checkedcount + 1;

                            Label lblPattadarPassBookID = row.FindControl("lblPattadarPassBookID") as Label;
                            Label lblPattadarPassBook_FilePath = row.FindControl("lblPattadarPassBook_FilePath") as Label;

                            Label lblOneBID = row.FindControl("lblOneBID") as Label;
                            Label lblOneB_FilePath = row.FindControl("lblOneB_FilePath") as Label;

                            Label lblAdangalID = row.FindControl("lblAdangalID") as Label;
                            Label lblAdangal_FilePath = row.FindControl("lblAdangal_FilePath") as Label;

                            Label lblDFormPattaID = row.FindControl("lblDFormPattaID") as Label;
                            Label lblDFormPatta_FilePath = row.FindControl("lblDFormPatta_FilePath") as Label;

                            Label lblECID = row.FindControl("lblECID") as Label;
                            Label lblEC_FilePath = row.FindControl("lblEC_FilePath") as Label;

                            Label lblRegistrationDocumentID = row.FindControl("lblRegistrationDocumentID") as Label;
                            Label lblRegistrationDocument_FilePath = row.FindControl("lblRegistrationDocument_FilePath") as Label;

                            Label lblLinkDocumentID = row.FindControl("lblLinkDocumentID") as Label;
                            Label lblLinkDocument_FilePath = row.FindControl("lblLinkDocument_FilePath") as Label;

                            Label lblWillID = row.FindControl("lblWillID") as Label;
                            Label lblWill_FilePath = row.FindControl("lblWill_FilePath") as Label;

                            Label lblFamilyMemberCertificateID = row.FindControl("lblFamilyMemberCertificateID") as Label;
                            Label lblFamilyMemberCertificate_FilePath = row.FindControl("lblFamilyMemberCertificate_FilePath") as Label;

                            Label lblMandalID = row.FindControl("lblMandalID") as Label;
                            Label lblVillageID = row.FindControl("lblVillageID") as Label;
                            Label lblRSRSurveyNo = row.FindControl("lblRSRSurveyNo") as Label;
                            Label lblRSRExtent = row.FindControl("lblRSRExtent") as Label;
                            Label lblRSRSubDivision = row.FindControl("lblRSRSubDivision") as Label;
                            Label lblRSRSubDivExtent = row.FindControl("lblRSRSubDivExtent") as Label;
                            Label lblLandClassification = row.FindControl("lblLandClassification") as Label;
                            Label lblLandType = row.FindControl("lblLandType") as Label;
                            Label lblKhathaNo = row.FindControl("lblKhathaNo") as Label;
                            Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                            Label lblPattadharName = row.FindControl("lblPattadharName") as Label;
                            Label lblFatherName = row.FindControl("lblFatherName") as Label;
                            Label lblPhoneNo = row.FindControl("lblPhoneNo") as Label;
                            Label lblPattadharExtent = row.FindControl("lblPattadharExtent") as Label;
                            Label lblExtentSelection = row.FindControl("lblExtentSelection") as Label;
                            Label lblAreaunderRequisition = row.FindControl("lblAreaunderRequisition") as Label;
                            Label lblEast = row.FindControl("lblEast") as Label;
                            Label lblWest = row.FindControl("lblWest") as Label;
                            Label lblNorth = row.FindControl("lblNorth") as Label;
                            Label lblSouth = row.FindControl("lblSouth") as Label;
                            Label lblType = row.FindControl("lblType") as Label;
                            //Label lblSubType = row.FindControl("lblSubType") as Label;
                            Label lblCount = row.FindControl("lblCount") as Label;

                            Label lblChildAutoID = (Label)row.FindControl("lblChildAutoID");
                            Label lblApp1_Agri_Child_LAO_ID = (Label)row.FindControl("lblApp1_Agri_Child_LAO_ID");

                            string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "",
                                AdangalID = "", Adangal_FilePath = "", DFormPattaID = "", DFormPatta_FilePath = "",
                                ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                                LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                                FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";

                            PattadarPassBookID = lblPattadarPassBookID.Text;
                            PattadarPassBook_FilePath = lblPattadarPassBook_FilePath.Text;

                            OneBID = lblOneBID.Text;
                            OneB_FilePath = lblOneB_FilePath.Text;

                            AdangalID = lblAdangalID.Text;
                            Adangal_FilePath = lblAdangal_FilePath.Text;

                            DFormPattaID = lblDFormPattaID.Text;
                            DFormPatta_FilePath = lblDFormPatta_FilePath.Text;

                            ECID = lblECID.Text;
                            EC_FilePath = lblEC_FilePath.Text;

                            RegistrationDocumentID = lblRegistrationDocumentID.Text;
                            RegistrationDocument_FilePath = lblRegistrationDocument_FilePath.Text;

                            LinkDocumentID = lblLinkDocumentID.Text;
                            LinkDocument_FilePath = lblLinkDocument_FilePath.Text;

                            WillID = lblWillID.Text;
                            Will_FilePath = lblWill_FilePath.Text;

                            FamilyMemberCertificateID = lblFamilyMemberCertificateID.Text;
                            FamilyMemberCertificate_FilePath = lblFamilyMemberCertificate_FilePath.Text;


                            appendix1.IDK = lblApp1_Agri_Child_LAO_ID.Text.Trim();
                            appendix1.PattadarPassBookID = PattadarPassBookID.Trim();
                            appendix1.PattadarPassBook_FilePath = PattadarPassBook_FilePath.Trim();
                            appendix1.OneBID = OneBID.Trim();
                            appendix1.OneB_FilePath = OneB_FilePath.Trim();
                            appendix1.AdangalID = AdangalID.Trim();
                            appendix1.Adangal_FilePath = Adangal_FilePath.Trim();
                            appendix1.DFormPattaID = DFormPattaID.Trim();
                            appendix1.DFormPatta_FilePath = DFormPatta_FilePath;
                            appendix1.ECID = ECID.Trim();
                            appendix1.EC_FilePath = EC_FilePath;
                            appendix1.RegistrationDocumentID = RegistrationDocumentID.Trim();
                            appendix1.RegistrationDocument_FilePath = RegistrationDocument_FilePath;
                            appendix1.LinkDocumentID = LinkDocumentID.Trim();
                            appendix1.LinkDocument_FilePath = LinkDocument_FilePath;
                            appendix1.WillID = WillID.Trim();
                            appendix1.Will_FilePath = Will_FilePath;
                            appendix1.FamilyMemberCertificateID = FamilyMemberCertificateID.Trim();
                            appendix1.FamilyMemberCertificate_FilePath = FamilyMemberCertificate_FilePath;

                            appendix1.Create_By = hfuserid.Value.Trim();

                            Appendix1Bal objbal = new Appendix1Bal();

                            int result = objbal.UpdateAppendix1ALAO(appendix1);

                            if (result > 0)
                            {
                                rescount = rescount + 1;
                            }

                        }
                    }




                }
                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }

        #endregion
        
        private void SaveLAOReturnFlowDEODD()
        {
            try
            {
                RequestsBAL rbal = new RequestsBAL();
                Appendix1Dal appendix1 = new Appendix1Dal();
                appendix1.App1_AgriID = lblAutoID.Text.Trim();
                appendix1.Project_Id = hfappno.Value;
                appendix1.Project_Name = ddlProjectName.SelectedItem.Text.Trim();
                appendix1.DistrictID = ddlDistrict.SelectedValue.Trim();
                appendix1.MandalID = "";
                appendix1.VillageID = "";
                appendix1.HabitationID = "";
                appendix1.RSR_SurveyNo = "";
                appendix1.RSR_Sub_Division = "";

                #region " AG "

                DataTable dtAGData = new DataTable();

                dtAGData.Columns.AddRange(new DataColumn[47] {new DataColumn("App1_AgriChildID"), new DataColumn("RSR_SurveyNo"),
                            new DataColumn("RSR_TotalExtent"),new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                            new DataColumn("ClasificationLand"),new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"),
                            new DataColumn("Father_HusbandName"),
                            new DataColumn("PattadharExtent"), new DataColumn("ExtentSelection"),new DataColumn("AreaUnderRequisition"),
                            new DataColumn("East"), new DataColumn("West"),new DataColumn("North"),new DataColumn("South"),
                            new DataColumn("Mobile_Number"),new DataColumn("LandTypeID"),new DataColumn("DistID"),
                            new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("SupportingDocument_FilePath"),new DataColumn("LAO_Proceedings_FilePath"),new DataColumn("Survey_Map_FilePath"),
                            new DataColumn("Edit_Flag"),
                            new DataColumn("PattadarPassBookID"),new DataColumn("PattadarPassBook_FilePath"),
                            new DataColumn("OneBID"),new DataColumn("OneB_FilePath"),
                            new DataColumn("AdangalID"),new DataColumn("Adangal_FilePath"),
                            new DataColumn("DFormPattaID"),new DataColumn("DFormPatta_FilePath"),
                            new DataColumn("ECID"),new DataColumn("EC_FilePath"),
                            new DataColumn("RegistrationDocumentID"),new DataColumn("RegistrationDocument_FilePath"),
                            new DataColumn("LinkDocumentID"),new DataColumn("LinkDocument_FilePath"),
                            new DataColumn("WillID"),new DataColumn("Will_FilePath"),
                            new DataColumn("FamilyMemberCertificateID"),new DataColumn("FamilyMemberCertificate_FilePath"),
                            new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count")

                        }); //

                appendix1.Area_Agri_Land = txtAGLandArea.Text;
                appendix1.Reason_Agri = "";//txtAGReason.Text;

                appendix1.Accurate_Extent_Filepath = "";// txtCombinedFilepath.Text;
                appendix1.DPR_Filepath = "";//txtDPRFilepath.Text;
                appendix1.DigitalMap_FilePath = "";// txtDigitalmapFilepath.Text;

                #region " Main "


                if (gvAGFinalNew.Rows.Count > 0)
                {
                    foreach (GridViewRow row in gvAGFinalNew.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            Label lblMandalID = row.FindControl("lblMandalID") as Label;
                            Label lblVillageID = row.FindControl("lblVillageID") as Label;
                            Label lblRSRSurveyNo = row.FindControl("lblRSRSurveyNo") as Label;
                            Label lblRSRExtent = row.FindControl("lblRSRExtent") as Label;
                            Label lblRSRSubDivision = row.FindControl("lblRSRSubDivision") as Label;
                            Label lblRSRSubDivExtent = row.FindControl("lblRSRSubDivExtent") as Label;
                            Label lblLandClassification = row.FindControl("lblLandClassification") as Label;
                            Label lblLandType = row.FindControl("lblLandType") as Label;
                            Label lblKhathaNo = row.FindControl("lblKhathaNo") as Label;
                            Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                            Label lblPattadharName = row.FindControl("lblPattadharName") as Label;
                            Label lblFatherName = row.FindControl("lblFatherName") as Label;
                            Label lblPhoneNo = row.FindControl("lblPhoneNo") as Label;
                            Label lblPattadharExtent = row.FindControl("lblPattadharExtent") as Label;
                            Label lblExtentSelection = row.FindControl("lblExtentSelection") as Label;
                            Label lblAreaunderRequisition = row.FindControl("lblAreaunderRequisition") as Label;
                            Label lblEast = row.FindControl("lblEast") as Label;
                            Label lblWest = row.FindControl("lblWest") as Label;
                            Label lblNorth = row.FindControl("lblNorth") as Label;
                            Label lblSouth = row.FindControl("lblSouth") as Label;
                            Label lblType = row.FindControl("lblType") as Label;

                            Label lblCount = row.FindControl("lblCount") as Label;

                            Label lblChildAutoID = (Label)row.FindControl("lblChildAutoID");
                            Label lblApp1_Agri_Child_LAO_ID = (Label)row.FindControl("lblApp1_Agri_Child_LAO_ID");

                            lblChildAutoIDEdit.Text = lblChildAutoID.Text;

                            lblApp1_Agri_Child_LAO_IDEdit.Text = lblApp1_Agri_Child_LAO_ID.Text;



                            string ExtentSelection = lblExtentSelection.Text.Trim();
                            string EditFalg = "N";

                            string SupportingDocFilpath = "", LAOProceedingsFilpath = "", SurveyMapFilpath = "";

                            string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "", AdangalID = "", Adangal_FilePath = "",
                                DFormPattaID = "", DFormPatta_FilePath = "", ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                                LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                                FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";


                            PattadarPassBookID = "";// lblPattadarPassBookID.Text;
                            PattadarPassBook_FilePath = "";//lblPattadarPassBook_FilePath.Text;

                            OneBID = "";//lblOneBID.Text;
                            OneB_FilePath = "";//lblOneB_FilePath.Text;

                            AdangalID = "";//lblAdangalID.Text;
                            Adangal_FilePath = "";//lblAdangal_FilePath.Text;

                            DFormPattaID = "";//lblDFormPattaID.Text;
                            DFormPatta_FilePath = "";//lblDFormPatta_FilePath.Text;

                            ECID = "";//lblECID.Text;
                            EC_FilePath = "";//lblEC_FilePath.Text;

                            RegistrationDocumentID = "";//lblRegistrationDocumentID.Text;
                            RegistrationDocument_FilePath = "";//lblRegistrationDocument_FilePath.Text;

                            LinkDocumentID = "";//lblLinkDocumentID.Text;
                            LinkDocument_FilePath = "";//lblLinkDocument_FilePath.Text;

                            WillID = "";//lblWillID.Text;
                            Will_FilePath = "";//lblWill_FilePath.Text;

                            FamilyMemberCertificateID = "";//lblFamilyMemberCertificateID.Text;
                            FamilyMemberCertificate_FilePath = "";//lblFamilyMemberCertificate_FilePath.Text;



                            dtAGData.Rows.Add(lblChildAutoIDEdit.Text.Trim(),
                                lblRSRSurveyNo.Text.Trim(), lblRSRExtent.Text.Trim(), lblRSRSubDivision.Text.Trim(),
                                lblRSRSubDivExtent.Text.Trim(), lblLandClassification.Text.Trim(), lblKhathaNo.Text.Trim(),
                                lblAadharNo.Text.Trim(), lblPattadharName.Text.Trim(), lblFatherName.Text.Trim(),
                                lblPattadharExtent.Text.Trim(), ExtentSelection, lblAreaunderRequisition.Text.Trim(),
                                lblEast.Text.Trim(), lblWest.Text.Trim(), lblNorth.Text.Trim(), lblSouth.Text.Trim(),
                                lblPhoneNo.Text.Trim(),
                                lblLandType.Text.Trim(),
                                ddlDistrict.SelectedValue.Trim(),
                                lblMandalID.Text.Trim(), lblVillageID.Text.Trim(),
                                SupportingDocFilpath, LAOProceedingsFilpath, SurveyMapFilpath, EditFalg,
                                PattadarPassBookID, PattadarPassBook_FilePath,
                                OneBID, OneB_FilePath, AdangalID, Adangal_FilePath,
                                DFormPattaID, DFormPatta_FilePath, ECID, EC_FilePath, RegistrationDocumentID, RegistrationDocument_FilePath,
                                LinkDocumentID, LinkDocument_FilePath, WillID, Will_FilePath,
                                FamilyMemberCertificateID, FamilyMemberCertificate_FilePath,
                                lblType.Text.Trim(), "", lblCount.Text.Trim()
                                ); //

                        }
                        //}
                    }
                }
                #endregion



                appendix1.Agri_LAO_Type = dtAGData;

                #endregion

                appendix1.Create_By = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();

                int result = objbal.SaveAppendix1AGComp(appendix1);



            }
            catch (Exception)
            {

                throw;
            }
        }

        public void SaveForm6ADD(string appno)
        {
            RequestsBAL rbal = new RequestsBAL();
            UsersBAL obj = new UsersBAL();
            Form6A_Params objparams = new Form6A_Params();
            objparams.ProjectID = ddlProjectName.SelectedValue.ToString().Trim();
            objparams.ApplicationNo = appno;
            objparams.RC_No = "";

            objparams.Date = txtform6date.Text.Trim();

            objparams.SummaryOfSocialImpactAssessmentRTP = txtSummary.Text.Trim();
            objparams.NoOFLandAcquisition = txtTotalFamilies.Text.Trim();
            objparams.ReasonsForDisplacement = txtReasons.Text.Trim();
            objparams.Saction_43_1ActJCAdminstratorIssused = txtSectionsAct.Text.Trim();
            // objparams.Saction_43_1ActJCAdminstratorIssused_Date = DateTime.ParseExact(txtDate2.Text, "dd/MM/yyyy", null).ToString();
            objparams.Saction_43_1ActJCAdminstratorIssused_Date = txtDate2.Text.Trim();
            objparams.IsLandAcquiredProvisionsSaction_40Act = radioLand.SelectedValue.ToString().Trim();
            if (radioLand.SelectedValue.ToString().Trim() == "1")
            {
                objparams.UnderSubSaction_4OF40Act_DC = txtSub.Text.Trim();
            }
            else
            {
                objparams.UnderSubSaction_4OF40Act_DC = "";
            }
            objparams.SystemIp = GetIP();
            objparams.CreatedBy = hfuserid.Value;

            DataTable result = obj.Save_Form6A(objparams);
            if (result.Rows.Count > 0)
            {
                string idk = result.Rows[0]["IDK"].ToString();
                DataSet dt = obj.Get_Form6A_PN_BrawnData(ddlProjectName.SelectedValue.ToString(), appno);
                DataTable adt = new DataTable();
                adt.Columns.Add("Agri_Child_ID");

                DataTable nadt = new DataTable();
                nadt.Columns.Add("NonAgri_Child_ID");
                foreach (DataRow item in dt.Tables[0].Rows)
                {
                    DataRow dr = adt.NewRow();
                    dr["Agri_Child_ID"] = item["Agri_Child_ID_LAO"].ToString();
                    adt.Rows.Add(dr);
                }

                foreach (DataRow item in dt.Tables[1].Rows)
                {
                    DataRow dr = nadt.NewRow();
                    dr["NonAgri_Child_ID"] = item["NonAgri_Child_ID_LAO"].ToString();
                    nadt.Rows.Add(dr);
                }
                DataTable res = obj.Save_GenPN(adt, nadt);
                if (res.Rows.Count > 0)
                {
                    string LAO_Inspection;
                    string Field_Verification;
                    string Surveyors_Field_Verification;
                    string Combined_Sketch;
                    string RSRFLR;
                    string othername;
                    string otherpath;
                    string pnid = res.Rows[0]["PNID"].ToString();
                    Session["BrownDataPNID"] = pnid.Trim();
                    // string path = GeneratePdfs(appid, pid);
                    string n = GeneratePdfsPNFinal(appno, pnid);
                    string tpath = GeneratePdfsFinalTelugu(appno, pnid);
                    int x = obj.Save_PNPAth(appno, pnid, n, n, hfuserid.Value, idk, tpath);
                    if (x > 0)
                    {

                        string newfile = "", jcpath = "";
                        string user = hfuserid.Value;
                        string path = "";
                        // newfile = ddlappno.SelectedValue.ToString() + "_" + hfpnid.Value + "_" + dt + "_LAOTOCOLPNNotes.pdf";
                        //  path = hdnfilepath.Value;
                        //string n = Path.GetDirectoryName(path) + "\\" + newfile;
                        //path = AddDataToNewPageForward(path, n);
                        //LAO_Inspection = savePNfile(file_LAO_Inspection, appno, pnid);
                        if (file_LAO_Inspection.HasFile)
                        {
                            LAO_Inspection = savePNfile(file_LAO_Inspection, appno, pnid);
                        }
                        else if (!string.IsNullOrEmpty(hffile_LAO_Inspection.Value))
                        {
                            string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                            string srcfilepath = hffile_LAO_Inspection.Value;
                            string type = Path.GetExtension(srcfilepath);
                            string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                            if (!Directory.Exists(dstnfilepath))
                            {
                                Directory.CreateDirectory(dstnfilepath);
                            }
                            string finalpath = dstnfilepath + "\\" + "LAO-FILE-" + date + type;

                            File.Copy(srcfilepath, finalpath, true);
                            LAO_Inspection = finalpath;
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload LAO Inspection Report');", true);
                            return;
                        }

                        //Field_Verification = savePNfile(file_Field_Verification, appno, pnid);
                        if (file_Field_Verification.HasFile)
                        {
                            Field_Verification = savePNfile(file_Field_Verification, appno, pnid);
                        }
                        else if (!string.IsNullOrEmpty(hffile_Field_Verification.Value))
                        {
                            string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                            string srcfilepath = hffile_Field_Verification.Value;
                            string type = Path.GetExtension(srcfilepath);
                            string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                            if (!Directory.Exists(dstnfilepath))
                            {
                                Directory.CreateDirectory(dstnfilepath);
                            }
                            string finalpath = dstnfilepath + "\\" + "Field-Verification-" + date + type;

                            File.Copy(srcfilepath, finalpath, true);
                            Field_Verification = finalpath;
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Field Verification Report');", true);
                            return;
                        }

                        //Surveyors_Field_Verification = savePNfile(file_Surveyors_Field_Verification, appno, pnid);
                        if (file_Surveyors_Field_Verification.HasFile)
                        {
                            Surveyors_Field_Verification = savePNfile(file_Surveyors_Field_Verification, appno, pnid);
                        }
                        else if (!string.IsNullOrEmpty(hffile_Surveyors_Field_Verification.Value))
                        {
                            string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                            string srcfilepath = hffile_Surveyors_Field_Verification.Value;
                            string type = Path.GetExtension(srcfilepath);
                            string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                            if (!Directory.Exists(dstnfilepath))
                            {
                                Directory.CreateDirectory(dstnfilepath);
                            }
                            string finalpath = dstnfilepath + "\\" + "Surveyors-Field-Verification-" + date + type;

                            File.Copy(srcfilepath, finalpath, true);
                            Surveyors_Field_Verification = finalpath;
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Surveyors Field Verification Report');", true);
                            return;
                        }

                        //Combined_Sketch = savePNfile(file_Combined_Sketch, appno, pnid);
                        if (file_Combined_Sketch.HasFile)
                        {
                            Combined_Sketch = savePNfile(file_Combined_Sketch, appno, pnid);
                        }
                        else if (!string.IsNullOrEmpty(hffile_Combined_Sketch.Value))
                        {
                            string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                            string srcfilepath = hffile_Combined_Sketch.Value;
                            string type = Path.GetExtension(srcfilepath);
                            string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                            if (!Directory.Exists(dstnfilepath))
                            {
                                Directory.CreateDirectory(dstnfilepath);
                            }
                            string finalpath = dstnfilepath + "\\" + "Combined_Sketch-" + date + type;

                            File.Copy(srcfilepath, finalpath, true);
                            Combined_Sketch = finalpath;
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Combined Sketch Report');", true);
                            return;
                        }

                        //RSRFLR = savePNfile(file_RSRFLR, appno, pnid);
                        if (file_RSRFLR.HasFile)
                        {
                            RSRFLR = savePNfile(file_RSRFLR, appno, pnid);
                        }
                        else if (!string.IsNullOrEmpty(hffile_RSRFLR.Value))
                        {
                            string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                            string srcfilepath = hffile_RSRFLR.Value;
                            string type = Path.GetExtension(srcfilepath);
                            string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                            if (!Directory.Exists(dstnfilepath))
                            {
                                Directory.CreateDirectory(dstnfilepath);
                            }
                            string finalpath = dstnfilepath + "\\" + "RSR-FLR-" + date + type;

                            File.Copy(srcfilepath, finalpath, true);
                            RSRFLR = finalpath;
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload RSR Report');", true);
                            return;
                        }
                        
                        
                        if (txtothersupload.Text != "")
                        {
                            othername = txtothersupload.Text;
                            //otherpath = savePNfile(file_Others, appno, pnid);
                            if (file_Others.HasFile)
                            {
                                otherpath = savePNfile(file_Others, appno, pnid);
                            }
                            else if (!string.IsNullOrEmpty(hffile_Others.Value))
                            {
                                string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                                string srcfilepath = hffile_Others.Value;
                                string type = Path.GetExtension(srcfilepath);
                                string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                                if (!Directory.Exists(dstnfilepath))
                                {
                                    Directory.CreateDirectory(dstnfilepath);
                                }
                                string finalpath = dstnfilepath + "\\" + "OTHERS-" + date + type;

                                File.Copy(srcfilepath, finalpath, true);
                                otherpath = finalpath;
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Others File');", true);
                                return;
                            }
                        }
                        else
                        {
                            othername = "";
                            otherpath = "";
                        }
                        rbal.UpdateLAOTOCOlPNstatus(appno, "Forwarded By SuperAdmin", hfuserid.Value, path, pnid, LAO_Inspection, Field_Verification, Surveyors_Field_Verification, Combined_Sketch, RSRFLR, othername, otherpath);
                        if (dt.Tables[2].Rows[0]["SPLFLAG"].ToString() == "Y")
                        {
                            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                            LAO_Params LAOparams = new LAO_Params();
                            DataTable sdt = new DataTable();
                            sdt.Columns.Add("ProjectID");
                            sdt.Columns.Add("DistID");
                            sdt.Columns.Add("MandID");
                            sdt.Columns.Add("VillID");
                            sdt.Columns.Add("NameOfLAO");
                            sdt.Columns.Add("PresentWorkDesig");
                            sdt.Columns.Add("PhoneNo");
                            sdt.Columns.Add("ConfPhoneNo");
                            sdt.Columns.Add("EMail");
                            sdt.Columns.Add("ConfEMail");
                            sdt.Columns.Add("CreatedBy");
                            sdt.Columns.Add("SystemIP");
                            sdt.Columns.Add("RequisitionNo");
                            sdt.Columns.Add("Role_ID");
                            sdt.Columns.Add("LAO_UserOD");
                            string Reqid = "";
                            DataRow dr = sdt.NewRow();
                            dr["ProjectID"] = ddlProjectName.SelectedValue.Trim();
                            dr["RequisitionNo"] = "";
                            dr["DistID"] = portalUser.District_ID.ToString();
                            dr["MandID"] = "";
                            dr["VillID"] = "";
                            dr["NameOfLAO"] = "NA";
                            dr["PresentWorkDesig"] = "NA";
                            dr["PhoneNo"] = "999999999";
                            dr["ConfPhoneNo"] = "999999999";
                            dr["EMail"] = "NA";
                            dr["ConfEMail"] = "NA";
                            dr["CreatedBy"] = hfuserid.Value;
                            dr["Role_ID"] = "NA";
                            dr["LAO_UserOD"] = "";
                            sdt.Rows.Add(dr);
                            LAOparams.ProjectID = ddlProjectName.SelectedValue.Trim();
                            LAOparams.DistrictID = portalUser.District_ID;
                            LAOparams.NameOFLAO = "NA";
                            LAOparams.PresentWorkDesignation = "NA";
                            LAOparams.CreatedBy = portalUser.UserID.ToString().Trim();
                            obj.Save_AppointmentSPLCBrawndata(sdt, LAOparams);
                            obj.UpdateSPLC_COLApproverejectPNstatus("2", appno, "PN Forwarded to PA By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_PAApproverejectPNstatus("6", appno, "PN Forwarded to Deputy Tahsildhar By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_DTAHApproverejectPNstatus("9", appno, "PN Forwarded to SA By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_SAApproverejectPNstatus("12", appno, "PN Forwarded to IOS By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_IOSApproverejectPNstatus("15", appno, "PN Forwarded to DEO By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_DEOApproverejectPNstatus("16", appno, "PN Forwarded to IOS By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_IOSApproverejectPNstatus("14", appno, "PN Returned to SA By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_SAApproverejectPNstatus("11", appno, "PN Returned to DTAH By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_DTAHApproverejectPNstatus("8", appno, "PN Returned to PA By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_PAApproverejectPNstatus("5", appno, "PN Returned to Collector By Super Admin", user, "", path, pnid, "");
                            obj.UpdateSPLC_COLApproverejectPNstatus("4", appno, "PN Approved at Special Collector By Super Admin", user, "", n, pnid, n);

                        }
                        else
                        {
                            Appendix1Bal ubal = new Appendix1Bal();
                            ubal.UpdateCOLApproverejectPNstatus("3", appno, "PN Forwarded to JC BY SuperAdmin", user, "", path, pnid, "");
                            ubal.UpdateJCApproverejectPNstatus("5", appno, "PN Forwarded to DRO By SuperAdmin", user, "", jcpath, pnid);
                            ubal.UpdateDROApproverejectPNstatus("8", appno, "PN Forwarded to LA Superintendent By SuperAdmin", user, "", "", pnid);
                            ubal.UpdateAOApproverejectPNstatus("11", appno, "PN Forwarded to Section Asst. By SuperAdmin", user, "", "", pnid);
                            ubal.UpdateSAApproverejectPNstatus("15", appno, "PN Returned to LA Superintendent By SuperAdmin", user, "", "", pnid);
                            ubal.UpdateAOApproverejectPNstatus("12", appno, "PN Returned to DRO By SuperAdmin", user, "", "", pnid);
                            ubal.UpdateDROApproverejectPNstatus("9", appno, "PN Returned to JC By SuperAdmin", user, "", "", pnid);
                            ubal.UpdateJCApproverejectPNstatus("6", appno, "PN Returned to Collector By SuperAdmin", user, "", jcpath, pnid);
                            ubal.UpdateCOLApproverejectPNstatus("14", appno, "PN Approved BY SuperAdmin", user, "", n, pnid, "");
                        }
                        SavePUBdetailsPN(appno, pnid);
                        rbal.UpdateLAOApproverejectstatusEdit_PNID("17", pnid, "PN Forwarded to Deputy Tahsildar  BY SuperAdmin", user, "", path);
                        rbal.UpdateTAHApproverejectstatusEdit_PNID("30", pnid, "Request Forwarded to RI BY SuperAdmin", user, "", jcpath);
                        rbal.UpdateRIApproverejectstatusEdit_PNID("27", pnid, "Request Forwarded to DIOS BY SuperAdmin", user, "", jcpath);
                        rbal.UpdateDIOSApproverejectstatusEdit_PNID("26", pnid, "Request Forwarded to Surveyor BY SuperAdmin", user, "", jcpath);
                        rbal.UpdateDepTAHApproverejectstatusEditPNID("22", pnid, "Request Forwarded to DEO BY SuperAdmin", user, "", "");
                        //PN Return flow methods

                        #region " DD Return Flow  "

                        BindAppendix1ADetailsDD(appno, pnid);


                        #endregion

                    }


                }

            }
        }

        public void SavePUBdetailsPN(string appno, string pnid)
        {
            UsersBAL ubal = new UsersBAL();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            PNPublishedDetailsParams objparams1 = new PNPublishedDetailsParams();
            objparams1.DistID = ddlDistrict.SelectedValue.ToString();
            objparams1.ProjectID = ddlProjectName.SelectedValue.Trim();
            objparams1.RequisitionNo = appno;
            objparams1.PNID = pnid;

            objparams1.OfficialGazette = "Yes";

            objparams1.GazetteNo = txtGazetteNo.Text.Trim();
            string[] PubDate2Split = txtPubDate2.Text.Split('/');
            string PubDate2 = "";
            if (PubDate2Split != null && PubDate2Split.Length > 0)
            {
                PubDate2 = PubDate2Split[2] + "-" + PubDate2Split[1] + "-" + PubDate2Split[0];
            }
            objparams1.OfficialGazetteDateOfPublication = PubDate2;
            //objparams1.OfficialUploadSupportingProof = savefile("", fileProof1);

            if (fileProof1.HasFile)
            {
                objparams1.OfficialUploadSupportingProof = savePNfile(fileProof1, appno, pnid);
            }
            else if (!string.IsNullOrEmpty(txtfileProof1.Value))
            {
                string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                string srcfilepath = txtfileProof1.Value;
                string type = Path.GetExtension(srcfilepath);
                string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                if (!Directory.Exists(dstnfilepath))
                {
                    Directory.CreateDirectory(dstnfilepath);
                }
                string finalpath = dstnfilepath + "\\" + "Gazette-" + date + type;

                File.Copy(srcfilepath, finalpath, true);
                objparams1.OfficialUploadSupportingProof = finalpath;
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Gazette Supporting Proof');", true);
                return;
            }

            objparams1.NewsPaper = "Yes";

            objparams1.NameofNewspaper1 = ddlNewsPaper1.SelectedItem.Text.Trim();
            string[] PubDate3Split = txtPubDate3.Text.Split('/');
            string PubDate3 = "";
            if (PubDate3Split != null && PubDate3Split.Length > 0)
            {
                PubDate3 = PubDate3Split[2] + "-" + PubDate3Split[1] + "-" + PubDate3Split[0];
            }
            objparams1.Newspaper1DateofPublication = PubDate3;
            //objparams1.Newspaper1UploadSupportingProof = savefile("", fileProof2);

            if (fileProof2.HasFile)
            {
                objparams1.Newspaper1UploadSupportingProof = savePNfile(fileProof2, appno, pnid);
            }
            else if (!string.IsNullOrEmpty(txtfileProof2.Value))
            {
                string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                string srcfilepath = txtfileProof2.Value;
                string type = Path.GetExtension(srcfilepath);
                string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                if (!Directory.Exists(dstnfilepath))
                {
                    Directory.CreateDirectory(dstnfilepath);
                }
                string finalpath = dstnfilepath + "\\" + "Paper1-" + date + type;

                File.Copy(srcfilepath, finalpath, true);
                objparams1.Newspaper1UploadSupportingProof = finalpath;
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload News Paper 1 Supporting Proof');", true);
                return;
            }

            objparams1.NameofNewspaper2 = ddlNewsPaper2.SelectedItem.Text.Trim();
            string[] PubDate4Split = txtPubDate4.Text.Split('/');
            string PubDate4 = "";
            if (PubDate4Split != null && PubDate4Split.Length > 0)
            {
                PubDate4 = PubDate4Split[2] + "-" + PubDate4Split[1] + "-" + PubDate4Split[0];
            }
            objparams1.Newspaper2DateofPublication = PubDate4;
            //objparams1.Newspaper2UploadSupportingProof = savefile("", fileProof3);
            if (fileProof3.HasFile)
            {
                objparams1.Newspaper2UploadSupportingProof = savePNfile(fileProof3, appno, pnid);
            }
            else if (!string.IsNullOrEmpty(txtfileProof3.Value))
            {
                string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                string srcfilepath = txtfileProof3.Value;
                string type = Path.GetExtension(srcfilepath);
                string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                if (!Directory.Exists(dstnfilepath))
                {
                    Directory.CreateDirectory(dstnfilepath);
                }
                string finalpath = dstnfilepath + "\\" + "Paper2-" + date + type;

                File.Copy(srcfilepath, finalpath, true);
                objparams1.Newspaper2UploadSupportingProof = finalpath;
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload News Paper 2 Supporting Proof');", true);
                return;
            }

            objparams1.LocalityPublication = "Yes";

            objparams1.Locality = ddlLocality.SelectedValue.Trim();
            string[] PubDate5Split = txtPubDate5.Text.Split('/');
            string PubDate5 = "";
            if (PubDate5Split != null && PubDate5Split.Length > 0)
            {
                PubDate5 = PubDate5Split[2] + "-" + PubDate5Split[1] + "-" + PubDate5Split[0];
            }
            objparams1.LocalityDateofPublication = PubDate5;
            //objparams1.LocalityUploadSupportingProof = savefile("", fileProof4);

            if (fileProof4.HasFile)
            {
                objparams1.LocalityUploadSupportingProof = savePNfile(fileProof4, appno, pnid);
            }
            else if (!string.IsNullOrEmpty(txtfileProof4.Value))
            {
                string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                string srcfilepath = txtfileProof4.Value;
                string type = Path.GetExtension(srcfilepath);
                string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                if (!Directory.Exists(dstnfilepath))
                {
                    Directory.CreateDirectory(dstnfilepath);
                }
                string finalpath = dstnfilepath + "\\" + "Locality-" + date + type;

                File.Copy(srcfilepath, finalpath, true);
                objparams1.LocalityUploadSupportingProof = finalpath;
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Locality Supporting Proof');", true);
                return;
            }

            objparams1.Website = rdWebsite.SelectedItem.Text.Trim();
            if (objparams1.Website == "Yes")
            {
                objparams1.NameOftheWebsbite = txtWebsite.Text.Trim();
                string[] PubDate6Split = txtPubDate6.Text.Split('/');
                string PubDate6 = "";
                if (PubDate6Split != null && PubDate6Split.Length > 0)
                {
                    PubDate6 = PubDate6Split[2] + "-" + PubDate6Split[1] + "-" + PubDate6Split[0];
                }
                objparams1.WebsiteDateofPublication = PubDate6;
                //objparams1.WebsiteUploadSupportingProof = savefile("", fileProof5);
                if (fileProof5.HasFile)
                {
                    objparams1.WebsiteUploadSupportingProof = savePNfile(fileProof5, appno, pnid);
                }
                else if (!string.IsNullOrEmpty(txtfileProof5.Value))
                {
                    string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    string srcfilepath = txtfileProof5.Value;
                    string type = Path.GetExtension(srcfilepath);
                    string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                    if (!Directory.Exists(dstnfilepath))
                    {
                        Directory.CreateDirectory(dstnfilepath);
                    }
                    string finalpath = dstnfilepath + "\\" + "Website-" + date + type;

                    File.Copy(srcfilepath, finalpath, true);
                    objparams1.WebsiteUploadSupportingProof = finalpath;
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Website Supporting Proof');", true);
                    return;
                }
            }
            else
            {
                objparams1.NameOftheWebsbite = "";
                objparams1.WebsiteDateofPublication = "";
                objparams1.WebsiteUploadSupportingProof = "";
            }


            objparams1.AffectedArea = rdAffectedarea.SelectedItem.Text.Trim();
            if (objparams1.AffectedArea == "Yes")
            {
                objparams1.AffectedArea = rdAffectedarea.SelectedItem.Text.Trim();
                objparams1.PublishedManner = txtPubManner.Text.Trim();
                string[] PubDate7Split = txtPubDate7.Text.Split('/');
                string PubDate7 = "";
                if (PubDate7Split != null && PubDate7Split.Length > 0)
                {
                    PubDate7 = PubDate7Split[2] + "-" + PubDate7Split[1] + "-" + PubDate7Split[0];
                }
                objparams1.AffectedAreaDateofPublication = PubDate7;
                //objparams1.AffctedAreaUploadSupportingProof = savefile("", fileProof6);
                if (fileProof6.HasFile)
                {
                    objparams1.AffctedAreaUploadSupportingProof = savePNfile(fileProof6, appno, pnid);
                }
                else if (!string.IsNullOrEmpty(txtfileProof6.Value))
                {
                    string date = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    string srcfilepath = txtfileProof6.Value;
                    string type = Path.GetExtension(srcfilepath);
                    string dstnfilepath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appno + "\\" + pnid + "\\";
                    if (!Directory.Exists(dstnfilepath))
                    {
                        Directory.CreateDirectory(dstnfilepath);
                    }
                    string finalpath = dstnfilepath + "\\" + "Affected-Areas-" + date + type;

                    File.Copy(srcfilepath, finalpath, true);
                    objparams1.AffctedAreaUploadSupportingProof = finalpath;
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Upload Affected Areas Supporting Proof');", true);
                    return;
                }
            }
            else
            {
                objparams1.PublishedManner = "";
                objparams1.AffectedAreaDateofPublication = "";
                objparams1.AffctedAreaUploadSupportingProof = "";
            }
            objparams1.Created_By = portalUser.UserID.Trim();
            DataTable result = ubal.Save_PNPublishedDetails(objparams1);
        }

        public static string GeneratePdfsPNFinal(string pid, string pnid)
        {

            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid + "\\" + pnid + "_Final.pdf";
            bool result = false;
            string url = string.Empty;
            string CDate = DateTime.Now.ToString();
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs"].ToString() + "\\" + pid))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs"].ToString() + "\\" + pid);
            }
            if (!File.Exists(fpath))
            {
                try
                {

                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pnid.Trim() + "&ty=PN");
                    DateTime cretaedDate = DateTime.Now.Date;
                    Uri gen = new Uri(websiteurl);
                    url = "http://localhost/Views/FormVIFinaldynamic.aspx?pnid=" + pnid + "&pid=" + pid + "&URL=" + gen.ToString();// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid;// + RcNo + Date;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";

                    PdfConvert.ConvertHtmlToPdf(url, fpath);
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
                    //    switches += "--margin-top 1mm --margin-bottom 1mm --margin-right 5mm --margin-left 5mm ";
                    //    switches += "--page-size A4 ";
                    //    switches += "--disable-smart-shrinking";
                    //    p.StartInfo.Arguments = switches + " " + url + " " + pnid + "_Final.pdf";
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
                    //        p.WaitForExit();
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                    //        // read the exit code, close process
                    //        int returnCode = p.ExitCode;
                    //        p.Close();
                    //        result = true;
                    //    }
                    //    catch (Exception ex)
                    //    {

                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                    //        p.Close();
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

        public static string GeneratePdfsFinalTelugu(string pid, string pnid)
        {

            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid + "\\" + pnid + "_TeluguFinal.pdf";
            bool result = false;
            string url = string.Empty;
            string CDate = DateTime.Now.ToString();
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs"].ToString() + "\\" + pid))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs"].ToString() + "\\" + pid);
            }
            if (!File.Exists(fpath))
            {
                try
                {

                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pnid.Trim() + "&ty=PN");
                    DateTime cretaedDate = DateTime.Now.Date;
                    Uri gen = new Uri(websiteurl);
                    url = "http://localhost/Views/FormVIFinaldynamicTelugu.aspx?pnid=" + pnid + "&pid=" + pid + "&URL=" + gen.ToString();// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid;// + RcNo + Date;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";

                    PdfConvert.ConvertHtmlToPdf(url, fpath);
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
                    //    switches += "--margin-top 1mm --margin-bottom 1mm --margin-right 5mm --margin-left 5mm ";
                    //    switches += "--page-size A4 ";
                    //    switches += "--disable-smart-shrinking";
                    //    p.StartInfo.Arguments = switches + " " + url + " " + pnid + "_Final.pdf";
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
                    //        p.WaitForExit();
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                    //        // read the exit code, close process
                    //        int returnCode = p.ExitCode;
                    //        p.Close();
                    //        result = true;
                    //    }
                    //    catch (Exception ex)
                    //    {

                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                    //        p.Close();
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

        public string savePNfile(FileUpload file, string appid, string pnid)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + appid + "\\" + pnid + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                string ext = Path.GetFileNameWithoutExtension(file.FileName);
                string ty = Path.GetExtension(file.FileName);
                String ret = Regex.Replace(ext.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret + dt + ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }

        public string savePNPUBdetailsfile(string filetype, string pn, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["PublicationPNDocs"] + pn + "\\" + filetype + "\\";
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

        #region " LAO DD Edit Return Flow  "


        private void BindAppendix1ADetailsDD(string ProjectID, string PNID)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1ADetailsCOEdit(ProjectID.Trim(), PNID.Trim());


                if (dsAG.Tables.Count > 0)
                {
                    dtAG = dsAG.Tables[0];
                }
                if (dsAG.Tables.Count > 1)
                {
                    dtAGChild = dsAG.Tables[1];
                }

                SaveDDEditData(dtAGChild, PNID);


            }
            catch (Exception ex)
            {

                throw;
            }
        }

        private void SaveDDEditData(DataTable dtDD, string PNID)
        {
            try
            {
                if (dtDD.Rows.Count > 0)
                {
                    for (int i = 0; i < dtDD.Rows.Count; i++)
                    {
                        Appendix1Bal objbal = new Appendix1Bal();
                        Appendix1Dal appendix1 = new Appendix1Dal();
                        appendix1.Agri_LAO_ChildID = dtDD.Rows[i]["App1_Agri_Child_LAO_ID"].ToString();
                        appendix1.Create_By = hfuserid.Value.Trim();
                        appendix1.PNID = PNID.Trim();
                        //appendix1.Role = "DEO";
                        DataTable resultDeo = objbal.UpdateAppendix1ACOEditNewBrownData(appendix1);

                        //appendix1.Role = "SRA";
                        //DataTable resultSRA = objbal.UpdateAppendix1ACOEditNewBrownData(appendix1);

                        //appendix1.Role = "DIOS";
                        //DataTable resultDIOS = objbal.UpdateAppendix1ACOEditNewBrownData(appendix1);

                        //appendix1.Role = "SRI";
                        //DataTable resultSRI = objbal.UpdateAppendix1ACOEditNewBrownData(appendix1);

                        //appendix1.Role = "DTAH";
                        //DataTable resultDTAH = objbal.UpdateAppendix1ACOEditNewBrownData(appendix1);

                        //appendix1.Role = "LAO";
                        //DataTable resultLAO = objbal.UpdateAppendix1ACOEditNewBrownData(appendix1);

                    }
                }


            }
            catch (Exception)
            {

                throw;
            }
        }



        #endregion

        public void ClearItems()
        {
            try
            {

                //rdGazette.ClearSelection();
                txtGazetteNo.Text = "";
                txtPubDate2.Text = "";
                //rdNews.ClearSelection();
                //txtnameofnewpapper1.Text = "";
                ddlNewsPaper1.SelectedIndex = 0;
                txtPubDate3.Text = "";
                //txtnameofnewpapper2.Text = "";
                ddlNewsPaper2.SelectedIndex = 0;
                txtPubDate4.Text = "";
                //rdLocality.ClearSelection();
                ddlLocality.SelectedIndex = 0;

                txtPubManner.Text = "";
                txtPubManner.Text = "";
                rdWebsite.ClearSelection();
                txtWebsite.Text = "";
                txtPubDate5.Text = "";
                rdAffectedarea.ClearSelection();
                txtPubManner.Text = "";
                txtPubDate6.Text = "";
                txtPubDate7.Text = "";
                txtfileProof1.Value = "";
                txtfileProof2.Value = "";
                txtfileProof3.Value = "";
                txtfileProof4.Value = "";
                txtfileProof5.Value = "";
                txtfileProof6.Value = "";
                //txtfileProof7.Value = "";
                h1fileProof1view.Visible = false;
                h1fileProof2view.Visible = false;
                h1fileProof3view.Visible = false;
                h1fileProof4view.Visible = false;
                h1fileProof5view.Visible = false;
                h1fileProof6view.Visible = false;


            }
            catch (Exception)
            {

                throw;
            }


        }

        protected void Bind_PNPublishedDetails(string DistID, string ProjectID, string ReqNo, string PNID)
        {
            try
            {

                DataTable dtPub = new DataTable();
                UsersBAL objBal = new UsersBAL();


                //dtPub = objBal.Get_PNPublishedDetails(DistID.Trim(), ddlProjectName.SelectedValue.Trim(),ReqNo.Trim(), PNID.Trim());
                dtPub = objBal.Get_PNPublishedDetails_BrownDataNewDD(DistID.Trim(), ddlProjectName.SelectedValue.Trim(), ReqNo.Trim(), PNID.Trim());
                if (dtPub.Rows.Count > 0)
                {
                    //string GazetteRadio = dtPub.Rows[0]["Official_Gazette"].ToString();
                    //if (GazetteRadio == "Y")
                    //{
                    //    rdGazette.SelectedValue = dtPub.Rows[0]["Official_Gazette"].ToString();
                    //}
                    //else if (GazetteRadio == "N")
                    //{
                    //    rdGazette.SelectedValue = dtPub.Rows[0]["Official_Gazette"].ToString();
                    //}
                    txtGazetteNo.Text = dtPub.Rows[0]["Gazette_No"].ToString();
                    txtPubDate2.Text = dtPub.Rows[0]["Gazette_Publication_Date"].ToString();

                    // rdGazette.SelectedItem.Text = dtPub.Rows[0]["Official_Gazette"].ToString();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Gazette_Upload_File_Path"].ToString()))
                    {
                        h1fileProof1view.Visible = true;
                        txtfileProof1.Value = dtPub.Rows[0]["Gazette_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["Gazette_Upload_File_Path"].ToString().Trim());
                        h1fileProof1view.NavigateUrl = url;
                    }



                    //rdNews.SelectedItem.Text = dtPub.Rows[0]["News_Paper"].ToString();
                    //string NewsPaper = dtPub.Rows[0]["Official_Gazette"].ToString();
                    //if (NewsPaper == "Y")
                    //{
                    //    rdNews.SelectedValue = dtPub.Rows[0]["News_Paper"].ToString();
                    //}
                    //else if (NewsPaper == "N")
                    //{
                    //    rdNews.SelectedValue = dtPub.Rows[0]["News_Paper"].ToString();
                    //}
                    ddlNewsPaper1.ClearSelection();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["News_Paper1"].ToString()))
                    {
                        ddlNewsPaper1.Items.FindByText(dtPub.Rows[0]["News_Paper1"].ToString().Trim()).Selected = true;
                    }
                    //txtnameofnewpapper1.Text = dtPub.Rows[0]["News_Paper1"].ToString();
                    txtPubDate3.Text = dtPub.Rows[0]["News_Paper1_Publicaion_Date"].ToString();

                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["News_Paper1_Upload_File_Path"].ToString()))
                    {
                        h1fileProof2view.Visible = true;
                        txtfileProof2.Value = dtPub.Rows[0]["News_Paper1_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["News_Paper1_Upload_File_Path"].ToString().Trim());
                        h1fileProof2view.NavigateUrl = url;
                    }
                    ddlNewsPaper2.ClearSelection();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["News_Paper2"].ToString()))
                    {
                        ddlNewsPaper2.Items.FindByText(dtPub.Rows[0]["News_Paper2"].ToString().Trim()).Selected = true;
                    }
                    // txtnameofnewpapper2.Text = dtPub.Rows[0]["News_Paper2"].ToString();
                    txtPubDate4.Text = dtPub.Rows[0]["News_Paper2_Publicaion_Date"].ToString();

                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["News_Paper2_Upload_File_Path"].ToString()))
                    {
                        h1fileProof3view.Visible = true;
                        txtfileProof3.Value = dtPub.Rows[0]["News_Paper2_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["News_Paper2_Upload_File_Path"].ToString().Trim());
                        h1fileProof3view.NavigateUrl = url;
                    }

                    //string LocalityPublication = dtPub.Rows[0]["Locality_Publication"].ToString();
                    //if (LocalityPublication == "Y")
                    //{
                    //    rdLocality.SelectedValue = dtPub.Rows[0]["News_Paper"].ToString();
                    //}
                    //else if (LocalityPublication == "N")
                    //{
                    //    rdLocality.SelectedValue = dtPub.Rows[0]["News_Paper"].ToString();
                    //}
                    ddlLocality.ClearSelection();

                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Locality"].ToString()))
                    {

                        ddlLocality.Items.FindByValue(dtPub.Rows[0]["Locality"].ToString().Trim()).Selected = true;

                    }

                    //rdLocality.SelectedValue = dtPub.Rows[0]["Locality_Publication"].ToString();

                    txtPubDate5.Text = dtPub.Rows[0]["Locality_Publicaion_Date"].ToString();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Locality_Upload_File_Path"].ToString()))
                    {
                        h1fileProof4view.Visible = true;
                        txtfileProof4.Value = dtPub.Rows[0]["Locality_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["Locality_Upload_File_Path"].ToString().Trim());
                        h1fileProof4view.NavigateUrl = url;
                    }


                    string Website = dtPub.Rows[0]["Website"].ToString();
                    if (Website == "Y")
                    {
                        rdWebsite.SelectedValue = dtPub.Rows[0]["Website"].ToString();
                    }
                    else if (Website == "N")
                    {
                        rdWebsite.SelectedValue = dtPub.Rows[0]["Website"].ToString();
                    }

                    //rdWebsite.SelectedValue = dtPub.Rows[0]["Website"].ToString();
                    txtWebsite.Text = dtPub.Rows[0]["Website_Name"].ToString();
                    txtPubDate6.Text = dtPub.Rows[0]["Website_Publicaion_Date"].ToString();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Website_Upload_File_Path"].ToString()))
                    {
                        h1fileProof5view.Visible = true;
                        txtfileProof5.Value = dtPub.Rows[0]["Website_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["Website_Upload_File_Path"].ToString().Trim());
                        h1fileProof5view.NavigateUrl = url;

                    }

                    string Area = dtPub.Rows[0]["Affected_Area"].ToString();
                    if (Area == "Y")
                    {
                        rdAffectedarea.SelectedValue = dtPub.Rows[0]["Affected_Area"].ToString();
                    }
                    else if (Area == "N")
                    {
                        rdAffectedarea.SelectedValue = dtPub.Rows[0]["Affected_Area"].ToString();
                    }
                    //rdAffectedarea.SelectedValue = dtPub.Rows[0]["Affected_Area"].ToString();
                    txtPubManner.Text = dtPub.Rows[0]["Affected_Area_Published_Manner"].ToString();
                    txtPubDate7.Text = dtPub.Rows[0]["Affected_Area_Publication_Date"].ToString();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Affected_Area_Upload_File_Path"].ToString()))
                    {
                        h1fileProof6view.Visible = true;
                        txtfileProof6.Value = dtPub.Rows[0]["Affected_Area_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["Affected_Area_Upload_File_Path"].ToString().Trim());
                        h1fileProof6view.NavigateUrl = url;

                    }


                }
                else
                {
                    ClearItems();
                }


            }
            catch (Exception ex)
            {
            }


        }

        public void BindDetails(string ReqID, string PNID)
        {
            UsersBAL ub = new UsersBAL();
            DataSet dt = ub.GET_Form6A(ReqID);

            if (dt.Tables[0].Rows.Count > 0)
            {
                ClearControls();
                //txtRCNo.Text = dt.Tables[0].Rows[0]["RC.No"].ToString().Trim();
                txtform6date.Text = dt.Tables[0].Rows[0]["DateCol"].ToString().Trim();  //DateCol
                //txtDate.Text = dt.Tables[0].Rows[0]["DateCol"].ToString().Trim();
                txtSummary.Text = dt.Tables[0].Rows[0]["SummaryOfSocialImpactAssessmentRTP"].ToString().Trim();
                txtTotalFamilies.Text = dt.Tables[0].Rows[0]["NoOFLandAcquisition"].ToString().Trim();
                txtReasons.Text = dt.Tables[0].Rows[0]["ReasonsForDisplacement"].ToString().Trim();
                txtSectionsAct.Text = dt.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused"].ToString().Trim();
                txtDate2.Text = dt.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused Date"].ToString().Trim();

                radioLand.SelectedValue = dt.Tables[0].Rows[0]["IsLandAcquiredProvisionsSaction-40Act"].ToString().Trim();
                if (dt.Tables[0].Rows[0]["IsLandAcquiredProvisionsSaction-40Act"].ToString().Trim() == "1")
                {
                    pnlsub.Visible = true;

                    txtSub.Text = dt.Tables[0].Rows[0]["UnderSubSaction-(4)OF(40)Act DC- Study under Sact-4ActBeExempted"].ToString();
                }
                else
                {

                    pnlsub.Visible = false;
                }
            }
            else
            {
                ClearControls();


            }

            Appendix1Bal bal = new Appendix1Bal();
            DataSet ds = bal.GetLAODrafts(ReqID, PNID);
            if (ds.Tables[0].Rows.Count > 0)
            {
                //pnlremarks.Visible = true;
                //hfpnid.Value = pnid;
                //hdnstatus.Value = ds.Tables[0].Rows[0]["LAO_PN_Draft_Flag"].ToString();
                //hdnsignedData.Value = "";
                if (ds.Tables[0].Rows[0]["LAO_PN_Draft_Flag"].ToString() == "Y")
                {

                    // ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["LAO_PN_Draft_Path"].ToString());
                    if (ds.Tables[0].Rows[0]["LAO_Inspection"].ToString() != "")
                    {
                        hyLAO_Inspection.Visible = true;
                        hyLAO_Inspection.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["LAO_Inspection"].ToString());
                    }
                    else
                    {
                        hyLAO_Inspection.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["Field_Verification"].ToString() != "")
                    {
                        hyField_Verification.Visible = true;
                        hyField_Verification.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Field_Verification"].ToString());
                    }
                    else
                    {
                        hyField_Verification.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["Surveyors_Field_Verification"].ToString() != "")
                    {
                        hySurveyors_Field_Verification.Visible = true;
                        hySurveyors_Field_Verification.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Surveyors_Field_Verification"].ToString());
                    }
                    else
                    {
                        hySurveyors_Field_Verification.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["Combined_Sketch"].ToString() != "")
                    {
                        hyCombined_Sketch.Visible = true;
                        hyCombined_Sketch.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Combined_Sketch"].ToString());
                    }
                    else
                    {
                        hyCombined_Sketch.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["RSRFLR"].ToString() != "")
                    {
                        hyRSRFLR.Visible = true;
                        hyRSRFLR.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["RSRFLR"].ToString());
                    }
                    else
                    {
                        hyRSRFLR.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["otherpath"].ToString() != "")
                    {
                        //divothers.Visible = true;
                        hyother.Visible = true;
                        hyother.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["otherpath"].ToString());
                    }
                    else
                    {
                        hyother.Visible = false;
                    }

                    txtothersupload.Text = ds.Tables[0].Rows[0]["othername"].ToString();

                }
            }






        }

        public void ClearControls()
        {
            pnlsub.Visible = false;
            // txtRCNo.Text = "";
            //txtDate.Text = "";
            txtSummary.Text = "";
            txtTotalFamilies.Text = "";
            txtReasons.Text = "";
            txtSectionsAct.Text = "";
            txtDate2.Text = "";
            radioLand.ClearSelection();
            checkOne.Checked = false;
            txtSub.Text = "";
        }
    }
}