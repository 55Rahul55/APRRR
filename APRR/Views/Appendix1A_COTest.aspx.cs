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
    public partial class Appendix1A_COTest : System.Web.UI.Page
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
                        divDeatilsEdit.Visible = false;
                        divDocs.Visible = false;
                        btnSave.Visible = false;
                        //ViewState["IsEdit"] = "0";
                        hdnIsEdit.Value = "0";
                        //btnForward.Visible = false;

                        //divDetails.Visible = false;

                        //hlAppendix1DocView.Visible = false;
                        //hlAppendix1DPR.Visible = false;
                        //hlAppendix1DigitalMap.Visible = false;
                        string DistID = "";
                        string ProjectID = string.Empty, Createdbyid = string.Empty;
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                        string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                        if (QueryStringparameters != null)
                        {
                            ProjectID = QueryStringparameters[0].Split('=')[1];
                            Createdbyid = QueryStringparameters[1].Split('=')[1];
                            hfappid.Value = ProjectID;
                            lblAppID.Text = ProjectID;
                            if (portalUser != null)
                            {
                                hfuserid.Value = portalUser.UserID.ToString();
                                hfrole.Value = portalUser.RoleID.ToString();
                                //ProjectID = portalUser.ProjectID.ToString();
                                //DistID = portalUser.District_ID;
                            }
                            BindProjects();
                            BindDistricts();

                            #region " Requision DistID "
                            Appendix1Bal objbal = new Appendix1Bal();
                            DataTable dtDist = new DataTable();
                            dtDist = objbal.GetDistIDByReqNo(ProjectID);
                            if (dtDist.Rows.Count > 0)
                            {
                                DistID = dtDist.Rows[0]["DistrictID"].ToString().Trim();
                            }

                            #endregion

                            ddlDistrict.ClearSelection();
                            ddlDistrict.Items.FindByValue(DistID).Selected = true;
                            ddlDistrict.Enabled = false;
                            BindMandal();

                            BindDocType();

                            //

                            #region " Check Submission Flag "
                            //Appendix1Bal objbal = new Appendix1Bal();
                            //DataTable dtDetails = new DataTable();
                            //dtDetails = objbal.GetAppendixDetailsSubmissionFlag(ProjectID);
                            //string SubmissionFlag = "";
                            //btnSave.Enabled = true;
                            //if (dtDetails.Rows.Count > 0)
                            //{
                            //    SubmissionFlag = dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                            //    if (SubmissionFlag == "Y")
                            //    {
                            //        btnSave.Enabled = false;
                            //    }
                            //}
                            #endregion

                            //BindAgricultureData();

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

                            ddlProjectName.ClearSelection();
                            ddlProjectName.Items.FindByValue(Createdbyid).Selected = true;
                            ddlProjectName.Enabled = false;

                            BindAppendix1ADetails(ProjectID);
                        }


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
                //ddlVillage.Items.Clear();
                //BindMandal();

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
                //ddlMandal.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    //ddlMandal.DataSource = dtMandal;
                    //ddlMandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    //ddlMandal.DataValueField = "MandalID";
                    //ddlMandal.DataBind();

                    ddlMandalNew.DataSource = dtMandal;
                    ddlMandalNew.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandalNew.DataValueField = "MandalID";
                    ddlMandalNew.DataBind();

                }
                //ddlMandal.Items.Insert(0, new ListItem("Select", ""));
                ddlMandalNew.Items.Insert(0, new ListItem("Select", ""));
                // ddlmandal.Items.Insert(0, new ListItem("ALL", "00"));



                //

            }
            catch (Exception ex)
            {


            }

        }
        //protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        BindVillages();
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
        //private void BindVillages()
        //{
        //    try
        //    {
        //        UsersBAL objbal = new UsersBAL();
        //        DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim());
        //        ddlVillage.Items.Clear();
        //        if (dtvill.Rows.Count > 0)
        //        {
        //            ddlVillage.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
        //            ddlVillage.DataTextField = "VillageName";
        //            ddlVillage.DataValueField = "VillageID";
        //            ddlVillage.DataBind();
        //        }
        //        ddlVillage.Items.Insert(0, new ListItem("Select", ""));
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        private void BindAppendix1ADetails(string ProjectID)
        {
            try
            {

                divDetails.Visible = true;
                btnSave.Visible = false;


                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1ADetailsComp(ProjectID.Trim());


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

                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DistrictID"].ToString()))
                    {
                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(dtAG.Rows[0]["DistrictID"].ToString().Trim()).Selected = true;
                        //ddlDistrict.Enabled = false;
                    }

                }
                if (dtAGChild.Rows.Count > 0)
                {
                    btnSave.Visible = true;
                    ViewState["AGbody"] = dtAGChild;
                    //gvAGData.DataSource = dtAGChild;  //IDK,IsEdited
                    //gvAGData.DataBind();
                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();
                }
                else
                {

                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();

                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;

                    //gvAGFinal.UseAccessibleHeader = true;
                    //gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                    //gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
                }



                txtAGLandArea.Text = TotAreaUnderRequisition.ToString();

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
                BindAppendix1ADetails(ddlProjectName.SelectedItem.Value.Trim());
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDocType()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlSelecrDocName.Items.Clear();
                dtDist = objbal.GetDocTypeAG();
                if (dtDist.Rows.Count > 0)
                {
                    ddlSelecrDocName.DataSource = dtDist;
                    ddlSelecrDocName.DataTextField = "Patta_Type"; //id Patta_Type
                    ddlSelecrDocName.DataValueField = "id";
                    ddlSelecrDocName.DataBind();
                }
                //ddlSelecrDocName.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }



        #region " Agriculture "

        //private void BindAgricultureData()
        //{
        //    try
        //    {

        //        //SurveyNoDetails snd = new SurveyNoDetails();
        //        //List<APRR.SurveyService.pahani> lstphani = snd.PopulateSurveyDetails(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlRSRSurveyNo.SelectedValue.ToString());

        //        //if (lstphani.Count > 0)
        //        //{

        //            DataTable dtAG = new DataTable();
        //            dtAG.Columns.AddRange(new DataColumn[21] {new DataColumn("SNo"),

        //                new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
        //                new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
        //                new DataColumn("LandClassificationID"),new DataColumn("ClasificationLand"),
        //                new DataColumn("LandTypeID"),new DataColumn("LandType"),
        //                new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
        //                new DataColumn("Mobile_Number"),new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
        //                new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
        //                new DataColumn("South")
        //            }); //

        //            //dtAG.Rows.Add("1", "12-87/A", "1", "Test", "0.5", "1", "Residential", "1", "Dry", "1389", "987456213548", "Test Name", "Test Father", "9874563215", "2", "Full", "1", "East", "West",
        //            //    "North", "South"); //
        //            //dtAG.Rows.Add("2", "12-87/B2", "2", "Test", "2", "2", "Commercial", "2", "Wet Land", "1520", "655855555555", "Test Name", "Test Father", "8547512586", "2", "Full", "1", "East 1", "West1",
        //            //    "North1", "South1");

        //            foreach (APRR.SurveyService.pahani ls in lstphani)
        //            {
        //                dtAG.Rows.Add(ls.pSerialNo, ls.pBase_Survey_No, ls.pTotal_Extent, ls.pSurvey_no, ls.pTotal_Extent, ls.pLand_Classification, 
        //                    ls.pLand_Classification, ls.pLand_Nature, ls.pLand_Nature, ls.pKhata_Number, ls.AadharNo, ls.pPattadar_Name, ls.pPattadar_Father_Name, 
        //                    "", ls.pOccupant_Extent, "", "", "", "", "", "");
        //            }


        //            if (dtAG.Rows.Count > 0)
        //            {
        //                //ViewState["AG"] = dtAG;
        //                gvAGData.DataSource = dtAG;
        //                gvAGData.DataBind();
        //            }
        //        }
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        protected void btnAddF_Click(object sender, EventArgs e)
        {
            try
            {
                divDeatilsEdit.Visible = false;
                divDocs.Visible = false;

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

                if (ViewState["AGbody"] != null)
                {
                    dtAGFooter = ViewState["AGbody"] as DataTable;

                    DataTable dt = (DataTable)ViewState["AGbody"];
                    bool itemExists = false;
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                        {
                            if (dt.Rows[intdex]["RSR_SurveyNo"].ToString().Trim().ToUpper() == txtRSRSurveyNo.Text.Trim().ToUpper()
                                && dt.Rows[intdex]["RSR_SubDivision"].ToString().Trim().ToUpper() == txtRSRSubDivision.Text.Trim().ToUpper()
                                && dt.Rows[intdex]["NameOfPattadhar"].ToString().Trim().ToUpper() == txtPattadharName.Text.Trim().ToUpper()
                                && Convert.ToDecimal(dt.Rows[intdex]["PattadharExtent"].ToString().Trim().ToUpper())
                                == Convert.ToDecimal(txtPattadharExtent.Text.Trim().ToUpper()))
                            {
                                itemExists = true;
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
                    else
                    {
                        dtAGFooter.Rows.Add("0", txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                        ddlLandClassificationF.SelectedItem.Value, ddlLandClassificationF.SelectedItem.Text,
                        ddlLandTypeF.SelectedItem.Value, ddlLandTypeF.SelectedItem.Text,
                        txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                        txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                        txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                        ddlDistrict.SelectedItem.Value,
                        ddlMandalF.SelectedItem.Value, ddlVillageF.SelectedItem.Value,
                        ddlMandalF.SelectedItem.Text, ddlVillageF.SelectedItem.Text,
                        "A"
                        );
                        ViewState["AGbody"] = dtAGFooter;

                        gvAGFinal.DataSource = dtAGFooter;
                        gvAGFinal.DataBind();
                    }


                }
                else
                {
                    dtAGFooter.Columns.AddRange(new DataColumn[27] {
                    new DataColumn("IDK"),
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
                    new DataColumn("IsEdited")
                    }); //

                    dtAGFooter.Rows.Add("0", txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                    ddlLandClassificationF.SelectedItem.Value, ddlLandClassificationF.SelectedItem.Text,
                    ddlLandTypeF.SelectedItem.Value, ddlLandTypeF.SelectedItem.Text,
                    txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                    txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                    txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                    ddlDistrict.SelectedItem.Value, ddlMandalF.SelectedItem.Value, ddlVillageF.SelectedItem.Value,
                    ddlMandalF.SelectedItem.Text, ddlVillageF.SelectedItem.Text,
                     "A"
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
                divDeatilsEdit.Visible = false;
                divDocs.Visible = false;

                GridViewRow item = (sender as Button).NamingContainer as GridViewRow;

                DataTable dtAGbody = new DataTable();

                TextBox txtRSRSurveyNo = (TextBox)item.FindControl("txtRSRSurveyNo");
                TextBox txtRSRExtent = (TextBox)item.FindControl("txtRSRExtent");
                TextBox txtRSRSubDivision = (TextBox)item.FindControl("txtRSRSubDivision");
                TextBox txtRSRSubDivExtent = (TextBox)item.FindControl("txtRSRSubDivExtent");
                //TextBox txtLandClassification = (TextBox)item.FindControl("txtLandClassification");
                DropDownList ddlLandClassification = (DropDownList)item.FindControl("ddlLandClassification");
                DropDownList ddlLandType = (DropDownList)item.FindControl("ddlLandType");

                TextBox txtKhathaNo = (TextBox)item.FindControl("txtKhathaNo");
                TextBox txtAadharNo = (TextBox)item.FindControl("txtAadharNo");
                TextBox txtPattadharName = (TextBox)item.FindControl("txtPattadharName");
                TextBox txtFatherName = (TextBox)item.FindControl("txtFatherName");
                TextBox txtPhoneNo = (TextBox)item.FindControl("txtPhoneNo");
                TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                //TextBox txtExtentSelection = (TextBox)item.FindControl("txtExtentSelection");
                RadioButton rbtnFull = (RadioButton)item.FindControl("rbtnFull");
                RadioButton rbtnPart = (RadioButton)item.FindControl("rbtnPart");



                string FullPart = "";
                if (rbtnFull.Checked)
                {
                    FullPart = "Full";
                }
                else if (rbtnPart.Checked)
                {
                    FullPart = "Part";
                }

                TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                TextBox txtEast = (TextBox)item.FindControl("txtEast");
                TextBox txtWest = (TextBox)item.FindControl("txtWest");
                TextBox txtNorth = (TextBox)item.FindControl("txtNorth");
                TextBox txtSouth = (TextBox)item.FindControl("txtSouth");

                DropDownList ddlMandalGrd = (DropDownList)item.FindControl("ddlMandalGrd");
                DropDownList ddlVillageGrd = (DropDownList)item.FindControl("ddlVillageGrd");

                //Label lblChildAutoID = (Label)item.FindControl("lblChildAutoID");
                //Label lblIsEdited = (Label)item.FindControl("lblIsEdited");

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

                if (ddlLandClassification.SelectedItem.Value == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Classification of Land');", true);
                    ddlLandClassification.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlLandType.SelectedItem.Value == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Land type');", true);
                    ddlLandType.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtKhathaNo.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Khata No');", true);
                    txtKhathaNo.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtPattadharName.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Name of the Land Owner');", true);
                    txtPattadharName.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtFatherName.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Father/Husband Name');", true);
                    txtFatherName.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtPattadharExtent.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Enter Owner Extent in Acres');", true);
                    txtPattadharExtent.Focus();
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

                #endregion

                if (validationflag == false)
                {
                    if (ViewState["AGbody"] != null)
                    {
                        dtAGbody = ViewState["AGbody"] as DataTable;

                        DataTable dt = (DataTable)ViewState["AGbody"];
                        bool itemExists = false;
                        if (dt != null && dt.Rows.Count > 0)
                        {
                            for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                            {
                                if (dt.Rows[intdex]["RSR_SurveyNo"].ToString().Trim().ToUpper() == txtRSRSurveyNo.Text.Trim().ToUpper()
                                    && dt.Rows[intdex]["RSR_SubDivision"].ToString().Trim().ToUpper() == txtRSRSubDivision.Text.Trim().ToUpper()
                                    && dt.Rows[intdex]["NameOfPattadhar"].ToString().Trim().ToUpper() == txtPattadharName.Text.Trim().ToUpper()
                                    && Convert.ToDecimal(dt.Rows[intdex]["PattadharExtent"].ToString()) == Convert.ToDecimal(txtPattadharExtent.Text.Trim().ToUpper()))
                                {
                                    itemExists = true;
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
                        else
                        {
                            dtAGbody.Rows.Add("0", txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                            ddlLandClassification.SelectedItem.Value, ddlLandClassification.SelectedItem.Text,
                            ddlLandType.SelectedItem.Value, ddlLandType.SelectedItem.Text,
                            txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                            txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                            txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                            ddlDistrict.SelectedItem.Value, ddlMandalGrd.SelectedItem.Value, ddlVillageGrd.SelectedItem.Value,
                            ddlMandalGrd.SelectedItem.Text, ddlVillageGrd.SelectedItem.Text,
                             "A"
                            );
                            ViewState["AGbody"] = dtAGbody;

                            gvAGFinal.DataSource = dtAGbody;
                            gvAGFinal.DataBind();
                        }

                    }
                    else
                    {
                        dtAGbody.Columns.AddRange(new DataColumn[27] {
                            new DataColumn("IDK"),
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
                            new DataColumn("IsEdited")
                        }); //

                        dtAGbody.Rows.Add("0", txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                                   ddlLandClassification.SelectedItem.Value, ddlLandClassification.SelectedItem.Text,
                                   ddlLandType.SelectedItem.Value, ddlLandType.SelectedItem.Text,
                                   txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                                    txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text, txtEast.Text,
                                   txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                                   ddlDistrict.SelectedItem.Value, ddlMandalGrd.SelectedItem.Value, ddlVillageGrd.SelectedItem.Value,
                                   ddlMandalGrd.SelectedItem.Text, ddlVillageGrd.SelectedItem.Text,
                                    "A"
                                   );

                        ViewState["AGbody"] = dtAGbody;
                        gvAGFinal.DataSource = dtAGbody;
                        gvAGFinal.DataBind();
                    }
                }

                //BindAGFinalData(dtAGbody);
            }
            catch (Exception)
            {

                throw;
            }
        }

        //protected void gvAGData_RowDataBound(object sender, GridViewRowEventArgs e)
        //{
        //    try
        //    {
        //        Appendix1Bal objbal = new Appendix1Bal();


        //        if (e.Row.RowType == DataControlRowType.DataRow)
        //        {
        //            //RepeaterItem item = e.Item;

        //            RadioButton rbtnFull = e.Row.FindControl("rbtnFull") as RadioButton;
        //            RadioButton rbtnPart = e.Row.FindControl("rbtnPart") as RadioButton;

        //            DropDownList ddlLandClassification = e.Row.FindControl("ddlLandClassification") as DropDownList;
        //            Label lblLandClassificationID = e.Row.FindControl("lblLandClassificationID") as Label;

        //            DropDownList ddlLandType = e.Row.FindControl("ddlLandType") as DropDownList;
        //            Label lblLandTypeID = e.Row.FindControl("lblLandTypeID") as Label;


        //            Label lblExtentSelection = e.Row.FindControl("lblExtentSelection") as Label;
        //            //rlist.ClearSelection();
        //            //rlist.SelectedValue = lblExtentSelection.Text.Trim();
        //            TextBox txtRSRSubDivExtent = e.Row.FindControl("txtRSRSubDivExtent") as TextBox;
        //            TextBox txtAreaunderRequisition = e.Row.FindControl("txtAreaunderRequisition") as TextBox;
        //            if (lblExtentSelection.Text.Trim().ToUpper() == "F" || lblExtentSelection.Text.Trim().ToUpper() == "FULL")
        //            {
        //                rbtnFull.Checked = true;
        //                txtAreaunderRequisition.Text = txtRSRSubDivExtent.Text;
        //            }
        //            else if (lblExtentSelection.Text.Trim().ToUpper() == "P" || lblExtentSelection.Text.Trim().ToUpper() == "PART")
        //            {
        //                rbtnPart.Checked = true;
        //            }

        //            DataTable dtLand = new DataTable();
        //            //DataTable dtType = new DataTable();
        //            //DataTable dtSubType = new DataTable();

        //            //Appendix1Bal objbal = new Appendix1Bal();

        //            #region "Classification Of Land  "

        //            //dtLand = objbal.GetNonAGClassificationOfLand();
        //            //ddlLandClassification.Items.Clear();
        //            //if (dtLand.Rows.Count > 0)
        //            //{
        //            //    ddlLandClassification.DataSource = dtLand;
        //            //    ddlLandClassification.DataTextField = "Description"; //ID,Description,
        //            //    ddlLandClassification.DataValueField = "ID";
        //            //    ddlLandClassification.DataBind();
        //            //}
        //            //ddlLandClassification.Items.Insert(0, new ListItem("Select", ""));

        //            ddlLandClassification.Items.Clear();
        //            ListItem li = new ListItem();
        //            li.Value = lblLandClassificationID.Text;
        //            li.Text = lblLandClassificationID.Text;
        //            ddlLandClassification.Items.Add(li);
        //            ddlLandClassification.Items.FindByValue(lblLandClassificationID.Text.Trim()).Selected = true;
        //            //ddlLandClassification.Items.Insert(0, new ListItem("Select", ""));

        //            //if (!string.IsNullOrEmpty(lblLandClassificationID.Text))
        //            //{
        //            //    ddlLandClassification.ClearSelection();
        //            //    ddlLandClassification.Items.FindByValue(lblLandClassificationID.Text.Trim()).Selected = true;
        //            //}

        //            #endregion

        //            #region " Land Type "
        //            //DataTable dtLandType = new DataTable();
        //            //dtLandType = objbal.GetAGLandType();
        //            //ddlLandType.Items.Clear();
        //            //if (dtLandType.Rows.Count > 0)
        //            //{
        //            //    ddlLandType.DataSource = dtLandType;
        //            //    ddlLandType.DataTextField = "LandTypeName"; //LandTypeId,LandTypeName
        //            //    ddlLandType.DataValueField = "LandTypeId";
        //            //    ddlLandType.DataBind();
        //            //}
        //            //ddlLandType.Items.Insert(0, new ListItem("Select", ""));

        //            ddlLandType.Items.Clear();
        //            ListItem lli = new ListItem();
        //            lli.Value = lblLandTypeID.Text.Trim();
        //            lli.Text = lblLandTypeID.Text.Trim();
        //            ddlLandType.Items.Add(lli);
        //            ddlLandType.Items.FindByValue(lblLandTypeID.Text.Trim()).Selected = true;
        //            //ddlLandType.Items.Insert(0, new ListItem("Select", ""));

        //            //if (!string.IsNullOrEmpty(lblLandTypeID.Text))
        //            //{
        //            //    ddlLandType.ClearSelection();
        //            //    ddlLandType.Items.FindByValue(lblLandTypeID.Text.Trim()).Selected = true;
        //            //}

        //            #endregion

        //            DropDownList ddlMandalGrd = e.Row.FindControl("ddlMandalGrd") as DropDownList;
        //            DropDownList ddlVillageGrd = e.Row.FindControl("ddlVillageGrd") as DropDownList;
        //            UsersBAL objUbal = new UsersBAL();

        //            DataTable dtMandal = new DataTable();


        //            dtMandal.Columns.AddRange(new DataColumn[2] { new DataColumn("MandalID"), new DataColumn("MandalName") }); //
        //            dtMandal.Rows.Add(ddlMandal.SelectedItem.Value, ddlMandal.SelectedItem.Text);

        //            ddlMandalGrd.DataSource = dtMandal;
        //            ddlMandalGrd.DataTextField = "MandalName"; //DistID	MandalID	MandalName
        //            ddlMandalGrd.DataValueField = "MandalID";
        //            ddlMandalGrd.DataBind();

        //            DataTable dtvill = new DataTable();

        //            dtvill.Columns.AddRange(new DataColumn[2] { new DataColumn("VillageID"), new DataColumn("VillageName") }); //
        //            dtvill.Rows.Add(ddlVillage.SelectedItem.Value, ddlVillage.SelectedItem.Text);

        //            ddlVillageGrd.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
        //            ddlVillageGrd.DataTextField = "VillageName";
        //            ddlVillageGrd.DataValueField = "VillageID";
        //            ddlVillageGrd.DataBind();


        //        }
        //        if (e.Row.RowType == DataControlRowType.Footer)
        //        {
        //            DropDownList ddlLandClassificationF = e.Row.FindControl("ddlLandClassificationF") as DropDownList;
        //            DropDownList ddlLandTypeF = e.Row.FindControl("ddlLandTypeF") as DropDownList;

        //            DropDownList ddlMandalF = e.Row.FindControl("ddlMandalF") as DropDownList;
        //            DropDownList ddlVillageF = e.Row.FindControl("ddlVillageF") as DropDownList;

        //            #region "Classification Of Land  "
        //            DataTable dtLand = new DataTable();
        //            dtLand = objbal.GetNonAGClassificationOfLand();
        //            ddlLandClassificationF.Items.Clear();
        //            if (dtLand.Rows.Count > 0)
        //            {
        //                ddlLandClassificationF.DataSource = dtLand;
        //                ddlLandClassificationF.DataTextField = "TeluguDescription"; //ID,Description,TeluguDescription
        //                ddlLandClassificationF.DataValueField = "TeluguDescription";
        //                ddlLandClassificationF.DataBind();
        //            }
        //            ddlLandClassificationF.Items.Insert(0, new ListItem("Select", ""));


        //            #endregion

        //            #region " Land Type "
        //            DataTable dtLandType = new DataTable();
        //            dtLandType = objbal.GetAGLandType();
        //            ddlLandTypeF.Items.Clear();
        //            if (dtLandType.Rows.Count > 0)
        //            {
        //                ddlLandTypeF.DataSource = dtLandType;
        //                ddlLandTypeF.DataTextField = "LandTypeNameTelugu"; //LandTypeId,LandTypeName,LandTypeNameTelugu
        //                ddlLandTypeF.DataValueField = "LandTypeNameTelugu";
        //                ddlLandTypeF.DataBind();
        //            }
        //            ddlLandTypeF.Items.Insert(0, new ListItem("Select", ""));


        //            #endregion

        //            UsersBAL objUbal = new UsersBAL();

        //            #region " Mandal "
        //            DataTable dtMandal = new DataTable();
        //            dtMandal = objUbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
        //            ddlMandalF.Items.Clear();
        //            if (dtMandal.Rows.Count > 0)
        //            {
        //                ddlMandalF.DataSource = dtMandal;
        //                ddlMandalF.DataTextField = "MandalName"; //DistID	MandalID	MandalName
        //                ddlMandalF.DataValueField = "MandalID";
        //                ddlMandalF.DataBind();
        //            }
        //            ddlMandalF.Items.Insert(0, new ListItem("Select", ""));


        //            #endregion




        //        }

        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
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

                //BindAGFinalData();
            }
            catch (Exception ex)
            {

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
                    //CheckBox chkAG = e.Row.FindControl("chkAG") as CheckBox;
                    //Label lblIsEdited = e.Row.FindControl("lblIsEdited") as Label;
                    Label lblFlag = e.Row.FindControl("lblFlag") as Label;
                    //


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

            }

        }

        //protected void ddlMandalF_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        DropDownList ddlMandalF = gvAGData.FooterRow.FindControl("ddlMandalF") as DropDownList;
        //        DropDownList ddlVillageF = gvAGData.FooterRow.FindControl("ddlVillageF") as DropDownList;
        //        #region " Village  "
        //        UsersBAL objbal = new UsersBAL();
        //        DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalF.SelectedValue.ToString().Trim());
        //        ddlVillageF.Items.Clear();
        //        if (dtvill.Rows.Count > 0)
        //        {
        //            ddlVillageF.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
        //            ddlVillageF.DataTextField = "VillageName";
        //            ddlVillageF.DataValueField = "VillageID";
        //            ddlVillageF.DataBind();
        //        }
        //        ddlVillageF.Items.Insert(0, new ListItem("Select", ""));

        //        #endregion
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        //protected void ddlMandalGrd_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        DropDownList ddlMdl = (DropDownList)sender;
        //        GridViewRow row = (GridViewRow)ddlMdl.Parent.Parent;

        //        //DropDownList ddlSubType = row.FindControl("ddlSubType") as DropDownList;

        //        DropDownList ddlMandalGrd = row.FindControl("ddlMandalGrd") as DropDownList;
        //        DropDownList ddlVillageGrd = row.FindControl("ddlVillageGrd") as DropDownList;
        //        #region " Village  "
        //        UsersBAL objbal = new UsersBAL();
        //        DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalGrd.SelectedValue.ToString().Trim());
        //        ddlVillageGrd.Items.Clear();
        //        if (dtvill.Rows.Count > 0)
        //        {
        //            ddlVillageGrd.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
        //            ddlVillageGrd.DataTextField = "VillageName";
        //            ddlVillageGrd.DataValueField = "VillageID";
        //            ddlVillageGrd.DataBind();
        //        }
        //        ddlVillageGrd.Items.Insert(0, new ListItem("Select", ""));

        //        #endregion
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}


        #endregion


        public string savefile(string filetype, FileUpload file)
        {
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["Appendix1Docs"] + ddlProjectName.SelectedValue.Trim() + "\\Comp\\" + filetype + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                System.Threading.Thread.Sleep(5000);
                //ots.DformFilepath = savefile("D-Form", fileuploaddform);
                RequestsBAL rbal = new RequestsBAL();
                Appendix1Dal appendix1 = new Appendix1Dal();
                appendix1.App1_AgriID = lblAutoID.Text.Trim();
                appendix1.Project_Id = hfappid.Value;
                appendix1.Project_Name = ddlProjectName.SelectedItem.Text.Trim();
                appendix1.DistrictID = ddlDistrict.SelectedValue.Trim();
                appendix1.MandalID = "";// ddlMandal.SelectedValue.Trim();
                appendix1.VillageID = "";// ddlVillage.SelectedValue.Trim();
                appendix1.HabitationID = "";// ddlHabitation.SelectedValue.Trim();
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
                int cnt = 0;

                if (hdnIsEdit.Value == "0" && gvAGFinal.Rows.Count > 0)
                {
                    foreach (GridViewRow row in gvAGFinal.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            CheckBox chkAG = row.Cells[0].FindControl("chkAG") as CheckBox;
                            if (chkAG.Checked == true)
                            {
                                cnt = cnt + 1;
                                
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

                                lblChildAutoIDEdit.Text = lblChildAutoID.Text;

                                lblApp1_Agri_Child_LAO_IDEdit.Text = lblApp1_Agri_Child_LAO_ID.Text;

                                //lblChildAutoIDEdit.Text = ViewState["ChildAutoID"].ToString();

                                string ExtentSelection = ""; string EditFalg = "N";
                                if (lblExtentSelection.Text.Trim().ToUpper() == "FULL")
                                {
                                    ExtentSelection = "F";
                                }
                                else if (lblExtentSelection.Text.Trim().ToUpper() == "PART")
                                {
                                    ExtentSelection = "P";
                                }
                                string SupportingDocFilpath = "", LAOProceedingsFilpath = "", SurveyMapFilpath = "";

                                string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "", AdangalID = "", Adangal_FilePath = "",
                                    DFormPattaID = "", DFormPatta_FilePath = "", ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                                    LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                                    FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";

                                //if (lblPattadarPassBookID.Text.Trim() == "1")
                                //{
                                PattadarPassBookID = lblPattadarPassBookID.Text;
                                PattadarPassBook_FilePath = lblPattadarPassBook_FilePath.Text;
                                //}
                                //if (lblOneBID.Text.Trim() == "2")
                                //{
                                OneBID = lblOneBID.Text;
                                OneB_FilePath = lblOneB_FilePath.Text;
                                //}
                                //if (lblAdangalID.Text.Trim() == "3")
                                //{
                                AdangalID = lblAdangalID.Text;
                                Adangal_FilePath = lblAdangal_FilePath.Text;
                                //}
                                //if (lblDFormPattaID.Text.Trim() == "4")
                                //{
                                DFormPattaID = lblDFormPattaID.Text;
                                DFormPatta_FilePath = lblDFormPatta_FilePath.Text;
                                //}
                                //if (lblECID.Text.Trim() == "5")
                                //{
                                ECID = lblECID.Text;
                                EC_FilePath = lblEC_FilePath.Text;
                                //}
                                //if (lblRegistrationDocumentID.Text.Trim() == "6")
                                //{
                                RegistrationDocumentID = lblRegistrationDocumentID.Text;
                                RegistrationDocument_FilePath = lblRegistrationDocument_FilePath.Text;
                                //}
                                //if (lblLinkDocumentID.Text.Trim() == "7")
                                //{
                                LinkDocumentID = lblLinkDocumentID.Text;
                                LinkDocument_FilePath = lblLinkDocument_FilePath.Text;
                                //}
                                //if (lblWillID.Text.Trim() == "8")
                                //{
                                WillID = lblWillID.Text;
                                Will_FilePath = lblWill_FilePath.Text;
                                //}
                                //if (lblFamilyMemberCertificateID.Text.Trim() == "9")
                                //{
                                FamilyMemberCertificateID = lblFamilyMemberCertificateID.Text;
                                FamilyMemberCertificate_FilePath = lblFamilyMemberCertificate_FilePath.Text;
                                //}


                                dtAGData.Rows.Add(lblChildAutoIDEdit.Text.Trim(),
                                lblRSRSurveyNo.Text.Trim(), lblRSRExtent.Text.Trim(), lblRSRSubDivision.Text.Trim(),
                                lblRSRSubDivExtent.Text.Trim(), lblLandClassification.Text.Trim(), lblKhathaNo.Text.Trim(),
                                lblAadharNo.Text.Trim(), lblPattadharName.Text.Trim(), lblFatherName.Text.Trim(),
                                lblPattadharExtent.Text.Trim(), ExtentSelection, lblAreaunderRequisition.Text.Trim(),
                                lblEast.Text.Trim(), lblWest.Text.Trim(), lblNorth.Text.Trim(), lblSouth.Text.Trim(),
                                lblPhoneNo.Text.Trim(), //ddlLandType.SelectedValue.Trim(),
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
                        }
                    }
                }
                #endregion

                #region " Edit Mode "
                else if (hdnIsEdit.Value == "1")
                {
                    string ExtentSelection = "";
                    if (rbtnFull.Checked)
                    {
                        ExtentSelection = "F";
                    }
                    else if (rbtnPart.Checked)
                    {
                        ExtentSelection = "P";
                    }
                    string SupportingDocFilpath = "", LAOProceedingsFilpath = "", SurveyMapFilpath = "";
                    string EditFalg = "N";
                    string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "", AdangalID = "", Adangal_FilePath = "",
                        DFormPattaID = "", DFormPatta_FilePath = "", ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                        LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                        FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "";
                    if (ViewState["Docs"] != null)
                    {
                        DataTable dt = ViewState["Docs"] as DataTable;
                        if (dt.Rows.Count > 0)
                        {
                            for (int i = 0; i < dt.Rows.Count; i++)
                            {
                                if (dt.Rows[i]["DocID"].ToString() == "1")
                                {
                                    PattadarPassBookID = dt.Rows[i]["DocID"].ToString();
                                    PattadarPassBook_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                                if (dt.Rows[i]["DocID"].ToString() == "2")
                                {
                                    OneBID = dt.Rows[i]["DocID"].ToString();
                                    OneB_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                                if (dt.Rows[i]["DocID"].ToString() == "3")
                                {
                                    AdangalID = dt.Rows[i]["DocID"].ToString();
                                    Adangal_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                                if (dt.Rows[i]["DocID"].ToString() == "4")
                                {
                                    DFormPattaID = dt.Rows[i]["DocID"].ToString();
                                    DFormPatta_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                                if (dt.Rows[i]["DocID"].ToString() == "5")
                                {
                                    ECID = dt.Rows[i]["DocID"].ToString();
                                    EC_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                                if (dt.Rows[i]["DocID"].ToString() == "6")
                                {
                                    RegistrationDocumentID = dt.Rows[i]["DocID"].ToString();
                                    RegistrationDocument_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                                if (dt.Rows[i]["DocID"].ToString() == "7")
                                {
                                    LinkDocumentID = dt.Rows[i]["DocID"].ToString();
                                    LinkDocument_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                                if (dt.Rows[i]["DocID"].ToString() == "8")
                                {
                                    WillID = dt.Rows[i]["DocID"].ToString();
                                    Will_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                                if (dt.Rows[i]["DocID"].ToString() == "9")
                                {
                                    FamilyMemberCertificateID = dt.Rows[i]["DocID"].ToString();
                                    FamilyMemberCertificate_FilePath = dt.Rows[i]["DocPath"].ToString();
                                }
                            }


                        }

                    }


                    lblChildAutoIDEdit.Text = ViewState["ChildAutoID"].ToString();

                    string Type = "", SubType = "";
                    //if (!string.IsNullOrEmpty(ddlTypeEdit.SelectedValue))
                    //{
                    //    Type = ddlTypeEdit.SelectedItem.Text;
                    //}
                    //if (!string.IsNullOrEmpty(ddlSubTypeEdit.SelectedValue))
                    //{
                    //    SubType = ddlSubTypeEdit.SelectedItem.Text;
                    //}

                    dtAGData.Rows.Add(lblChildAutoIDEdit.Text.Trim(),
                         txtRSRSurveyNo.Text.Trim(), txtRSRExtent.Text.Trim(), txtRSRSubDivisionNew.Text.Trim(),
                         txtRSRSubDivExtent.Text.Trim(), txtLandClassification.Text.Trim(), txtKhathaNo.Text.Trim(),
                         txtAadharNo.Text.Trim(), txtPattadharName.Text.Trim(), txtFatherName.Text.Trim(),
                         txtPattadharExtent.Text.Trim(), ExtentSelection, txtAreaunderRequisition.Text.Trim(),
                         txtEast.Text.Trim(), txtWest.Text.Trim(), txtNorth.Text.Trim(), txtSouth.Text.Trim(),
                         txtPhoneNo.Text.Trim(), //ddlLandType.SelectedValue.Trim(),
                          txtLandType.Text.Trim(),
                         ddlDistrict.SelectedValue.Trim(),
                         ddlMandalNew.SelectedValue.Trim(), ddlVillageNew.SelectedValue.Trim(),
                         SupportingDocFilpath, LAOProceedingsFilpath, SurveyMapFilpath, EditFalg,
                         PattadarPassBookID, PattadarPassBook_FilePath,
                         OneBID, OneB_FilePath, AdangalID, Adangal_FilePath,
                         DFormPattaID, DFormPatta_FilePath, ECID, EC_FilePath, RegistrationDocumentID, RegistrationDocument_FilePath,
                         LinkDocumentID, LinkDocument_FilePath, WillID, Will_FilePath,
                         FamilyMemberCertificateID, FamilyMemberCertificate_FilePath,
                         txtTreesCount.Text.Trim(), SubType.Trim(), txtCount.Text.Trim()
                         ); //
                }

                #endregion

                appendix1.Agri_LAO_Type = dtAGData;

                #endregion


                appendix1.App1_Agri_LAO_ID = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();
                appendix1.App1_Agri_Child_LAO_ID = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();

                appendix1.Create_By = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();

                int result = 0;

                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('" + cnt + "');", true);
                //result = objbal.SaveAppendix1AGComp(appendix1);


                if (result > 0)
                {
                    ViewState["ChildAutoID"] = null;

                    clearControlls();
                    BindAppendix1ADetails(hfappid.Value);
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Forwarded to Deputy Tahsildar');", true);
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to Surveyor','success');", true);

                    //Response.Redirect("Appendix1a_co.aspx");

                    //Response.Redirect("/APRR/Views/Appendix1NonAgriculture.aspx");
                    //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please select atleast one checkbox');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Saved Un-Successfully');", true);
                }

            }
            catch (Exception ex)
            {

                throw;
            }
        }


        public void clearControlls()
        {
            try
            {
                divDeatilsEdit.Visible = false;
                //btnSave.Visible = false;
                gvDocs.DataSource = null;
                gvDocs.DataBind();

                divDocs.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }


        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            try
            {
                //Response.Redirect("/APRR/Views/Appendix1BComp.aspx");

                string url = "/APRR/Views/Appendix1B_CO.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + hfappid.Value + "&PID=" + ddlProjectName.SelectedValue.ToString());
                Response.Redirect(url, true);

            }
            catch (Exception)
            {

                throw;
            }
        }



        protected void chkAG_CheckedChanged(object sender, EventArgs e)
        {
            try
            {

                GridViewRow item = (sender as CheckBox).NamingContainer as GridViewRow;

                CheckBox chkAG = (CheckBox)item.FindControl("chkAG");
                divDeatilsEdit.Visible = false;
                divDocs.Visible = false;

                ddlSelecrDocName.ClearSelection();
                //btnSave.Visible = false;
                //btnForward.Visible = false;
                if (chkAG.Checked == true)
                {
                    //BindAppendix1ADetails(ddlProjectName.SelectedItem.Value.Trim());


                    //btnSave.Visible = true;

                    divDeatilsEdit.Visible = true;

                    divDocs.Visible = true;

                    Label lblChildAutoID = (Label)item.FindControl("lblChildAutoID");

                    foreach (GridViewRow row in gvAGFinal.Rows)
                    {
                        Label lblChildAutoID1 = row.FindControl("lblChildAutoID") as Label;
                        CheckBox chkAG1 = (CheckBox)row.FindControl("chkAG");
                        if (lblChildAutoID1.Text.Trim() != lblChildAutoID.Text.Trim())
                        {
                            chkAG1.Checked = false;
                        }
                    }

                    Label lblIsEdited = (Label)item.FindControl("lblIsEdited");

                    Label lblMandalID = (Label)item.FindControl("lblMandalID");
                    Label lblVillageID = (Label)item.FindControl("lblVillageID");

                    Label lblRSRSurveyNo = (Label)item.FindControl("lblRSRSurveyNo");
                    Label lblRSRExtent = (Label)item.FindControl("lblRSRExtent");
                    Label lblRSRSubDivision = (Label)item.FindControl("lblRSRSubDivision");
                    Label lblRSRSubDivExtent = (Label)item.FindControl("lblRSRSubDivExtent");
                    //Label txtLandClassification = (Label)item.FindControl("txtLandClassification");
                    Label lblLandClassificationID = (Label)item.FindControl("lblLandClassificationID");
                    Label lblLandTypeID = (Label)item.FindControl("lblLandTypeID");

                    Label lblKhathaNo = (Label)item.FindControl("lblKhathaNo");
                    Label lblAadharNo = (Label)item.FindControl("lblAadharNo");
                    Label lblPattadharName = (Label)item.FindControl("lblPattadharName");
                    Label lblFatherName = (Label)item.FindControl("lblFatherName");
                    Label lblPhoneNo = (Label)item.FindControl("lblPhoneNo");
                    Label lblPattadharExtent = (Label)item.FindControl("lblPattadharExtent");

                    Label lblExtentSelection = (Label)item.FindControl("lblExtentSelection");
                    //RadioButton rbtnFull = (RadioButton)item.FindControl("rbtnFull");
                    //RadioButton rbtnPart = (RadioButton)item.FindControl("rbtnPart");



                    string FullPart = "";
                    //if (rbtnFull.Checked)
                    //{
                    //    FullPart = "Full";
                    //}
                    //else if (rbtnPart.Checked)
                    //{
                    //    FullPart = "Part";
                    //}

                    Label lblAreaunderRequisition = (Label)item.FindControl("lblAreaunderRequisition");
                    Label lblEast = (Label)item.FindControl("lblEast");
                    Label lblWest = (Label)item.FindControl("lblWest");
                    Label lblNorth = (Label)item.FindControl("lblNorth");
                    Label lblSouth = (Label)item.FindControl("lblSouth");
                    Label lblApp1_Agri_Child_LAO_ID = (Label)item.FindControl("lblApp1_Agri_Child_LAO_ID");
                    Label lblFlag = (Label)item.FindControl("lblFlag");

                    Label lblType = (Label)item.FindControl("lblType");
                    Label lblSubType = (Label)item.FindControl("lblSubType");
                    Label lblCount = (Label)item.FindControl("lblCount");


                    lblChildAutoIDEdit.Text = lblChildAutoID.Text;

                    lblApp1_Agri_Child_LAO_IDEdit.Text = lblApp1_Agri_Child_LAO_ID.Text;

                    lblFlagEdit.Text = lblFlag.Text;

                    ViewState["ChildAutoID"] = lblChildAutoID.Text;
                    lblIsEdited.Text = lblIsEdited.Text;
                    UsersBAL objbal = new UsersBAL();
                    DataTable dtMandal = new DataTable();

                    dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());

                    if (dtMandal.Rows.Count > 0)
                    {
                        ddlMandalNew.DataSource = dtMandal;
                        ddlMandalNew.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                        ddlMandalNew.DataValueField = "MandalID";
                        ddlMandalNew.DataBind();

                    }

                    ddlMandalNew.Items.Insert(0, new ListItem("Select", ""));


                    ddlMandalNew.ClearSelection();
                    ddlMandalNew.Items.FindByValue(lblMandalID.Text.Trim()).Selected = true;


                    DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalNew.SelectedValue.ToString().Trim());
                    ddlVillageNew.Items.Clear();
                    if (dtvill.Rows.Count > 0)
                    {
                        ddlVillageNew.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                        ddlVillageNew.DataTextField = "VillageName";
                        ddlVillageNew.DataValueField = "VillageID";
                        ddlVillageNew.DataBind();
                    }
                    ddlVillageNew.Items.Insert(0, new ListItem("Select", ""));

                    ddlVillageNew.ClearSelection();
                    ddlVillageNew.Items.FindByValue(lblVillageID.Text.Trim()).Selected = true;

                    txtRSRSurveyNo.Text = lblRSRSurveyNo.Text;
                    txtRSRExtent.Text = lblRSRExtent.Text;

                    txtRSRSubDivisionNew.Text = lblRSRSubDivision.Text;
                    txtRSRSubDivExtent.Text = lblRSRSubDivExtent.Text;

                    Appendix1Bal objbal1 = new Appendix1Bal();

                    #region "Classification Of Land  "

                    txtLandClassification.Text = lblLandClassificationID.Text.Trim();

                    //DataTable dtLand = new DataTable();
                    //dtLand = objbal1.GetNonAGClassificationOfLand();
                    //ddlLandClassification.Items.Clear();
                    //if (dtLand.Rows.Count > 0)
                    //{
                    //    ddlLandClassification.DataSource = dtLand;
                    //    ddlLandClassification.DataTextField = "TeluguDescription"; //ID,Description, TeluguDescription
                    //    ddlLandClassification.DataValueField = "TeluguDescription";
                    //    ddlLandClassification.DataBind();
                    //}
                    //ddlLandClassification.Items.Insert(0, new ListItem("Select", ""));
                    //if (!string.IsNullOrEmpty(lblLandClassificationID.Text))
                    //{
                    //    ddlLandClassification.ClearSelection();
                    //    ddlLandClassification.Items.FindByValue(lblLandClassificationID.Text.Trim()).Selected = true;
                    //}

                    #endregion

                    #region " Land Type "

                    txtLandType.Text = lblLandTypeID.Text.Trim();

                    //DataTable dtLandType = new DataTable();
                    //dtLandType = objbal1.GetAGLandType();
                    //ddlLandType.Items.Clear();
                    //if (dtLandType.Rows.Count > 0)
                    //{
                    //    ddlLandType.DataSource = dtLandType;
                    //    ddlLandType.DataTextField = "LandTypeNameTelugu"; //LandTypeId,LandTypeName, LandTypeNameTelugu
                    //    ddlLandType.DataValueField = "LandTypeNameTelugu";
                    //    ddlLandType.DataBind();
                    //}
                    //ddlLandType.Items.Insert(0, new ListItem("Select", ""));
                    //if (!string.IsNullOrEmpty(lblLandTypeID.Text))
                    //{
                    //    ddlLandType.ClearSelection();
                    //    ddlLandType.Items.FindByValue(lblLandTypeID.Text.Trim()).Selected = true;
                    //}

                    #endregion

                    #region " Type " 
                    DataTable dtType = new DataTable();
                    dtType = objbal1.GetNonAGType();
                    //ddlTypeEdit.Items.Clear();
                    //if (dtType.Rows.Count > 0)
                    //{
                    //    ddlTypeEdit.DataSource = dtType;
                    //    ddlTypeEdit.DataTextField = "TypeName"; //TypeId,TypeName
                    //    ddlTypeEdit.DataValueField = "TypeId";
                    //    ddlTypeEdit.DataBind();
                    //}
                    //ddlTypeEdit.Items.Insert(0, new ListItem("Select", ""));

                    //if (!string.IsNullOrEmpty(lblType.Text))
                    //{
                    //    ddlTypeEdit.ClearSelection();
                    //    ddlTypeEdit.Items.FindByText(lblType.Text.Trim()).Selected = true;
                    //}
                    #endregion

                    #region " Sub Type "

                    DataTable dtSubType = new DataTable();
                    //dtSubType = objbal1.GetAppendix1AGSubType(ddlTypeEdit.SelectedItem.Value.Trim());
                    //ddlSubTypeEdit.Items.Clear();
                    //if (dtSubType.Rows.Count > 0)
                    //{
                    //    ddlSubTypeEdit.DataSource = dtSubType;
                    //    ddlSubTypeEdit.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                    //    ddlSubTypeEdit.DataValueField = "SubTypeId";
                    //    ddlSubTypeEdit.DataBind();
                    //}
                    //ddlSubTypeEdit.Items.Insert(0, new ListItem("Select", ""));
                    //if (!string.IsNullOrEmpty(lblSubType.Text))
                    //{
                    //    ddlSubTypeEdit.ClearSelection();
                    //    ddlSubTypeEdit.Items.FindByText(lblSubType.Text.Trim()).Selected = true;
                    //}

                    txtCount.Text = lblCount.Text;

                    #endregion


                    txtKhathaNo.Text = lblKhathaNo.Text;
                    txtAadharNo.Text = lblAadharNo.Text;
                    txtPattadharName.Text = lblPattadharName.Text;
                    txtFatherName.Text = lblFatherName.Text;
                    txtPhoneNo.Text = lblPhoneNo.Text;
                    txtPattadharExtent.Text = lblPattadharExtent.Text;

                    rbtnFull.Checked = false;
                    rbtnPart.Checked = false;
                    if (!string.IsNullOrEmpty(lblExtentSelection.Text) && lblExtentSelection.Text.Trim().ToUpper() == "FULL")
                    {

                        rbtnFull.Checked = true;
                        //string script = "alert('Document Already Uploaded');";
                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "ServerControlScript", "alert('Full');", true);
                    }
                    else
                    {
                        rbtnPart.Checked = true;
                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "ServerControlScript", "alert('Part');", true);
                    }

                    lblExtent.Text = lblExtentSelection.Text;

                    txtAreaunderRequisition.Text = lblAreaunderRequisition.Text;
                    txtEast.Text = lblEast.Text;
                    txtWest.Text = lblWest.Text;
                    txtNorth.Text = lblNorth.Text;
                    txtSouth.Text = lblSouth.Text;

                    Label lblPattadarPassBookID = (Label)item.FindControl("lblPattadarPassBookID");
                    Label lblPattadarPassBook_FilePath = (Label)item.FindControl("lblPattadarPassBook_FilePath");
                    Label lblOneBID = (Label)item.FindControl("lblOneBID");
                    Label lblOneB_FilePath = (Label)item.FindControl("lblOneB_FilePath");
                    Label lblAdangalID = (Label)item.FindControl("lblAdangalID");
                    Label lblAdangal_FilePath = (Label)item.FindControl("lblAdangal_FilePath");
                    Label lblDFormPattaID = (Label)item.FindControl("lblDFormPattaID");
                    Label lblDFormPatta_FilePath = (Label)item.FindControl("lblDFormPatta_FilePath");
                    Label lblECID = (Label)item.FindControl("lblECID");
                    Label lblEC_FilePath = (Label)item.FindControl("lblEC_FilePath");
                    Label lblRegistrationDocumentID = (Label)item.FindControl("lblRegistrationDocumentID");
                    Label lblRegistrationDocument_FilePath = (Label)item.FindControl("lblRegistrationDocument_FilePath");
                    Label lblLinkDocumentID = (Label)item.FindControl("lblLinkDocumentID");
                    Label lblLinkDocument_FilePath = (Label)item.FindControl("lblLinkDocument_FilePath");
                    Label lblWillID = (Label)item.FindControl("lblWillID");
                    Label lblWill_FilePath = (Label)item.FindControl("lblWill_FilePath");
                    Label lblFamilyMemberCertificateID = (Label)item.FindControl("lblFamilyMemberCertificateID");
                    Label lblFamilyMemberCertificate_FilePath = (Label)item.FindControl("lblFamilyMemberCertificate_FilePath");

                    Label lblPattadarPassBookName = (Label)item.FindControl("lblPattadarPassBookName");
                    Label lblOneBName = (Label)item.FindControl("lblOneBName");
                    Label lblAdangalName = (Label)item.FindControl("lblAdangalName");
                    Label lblDFormPattaName = (Label)item.FindControl("lblDFormPattaName");
                    Label lblECName = (Label)item.FindControl("lblECName");
                    Label lblRegistrationDocumentName = (Label)item.FindControl("lblRegistrationDocumentName");
                    Label lblLinkDocumentName = (Label)item.FindControl("lblLinkDocumentName");
                    Label lblWillName = (Label)item.FindControl("lblWillName");
                    Label lblFamilyMemberCertificateName = (Label)item.FindControl("lblFamilyMemberCertificateName");

                    DataTable dt1 = new DataTable();
                    dt1.Columns.AddRange(new DataColumn[3] { new DataColumn("DocID"), new DataColumn("DocName"), new DataColumn("DocPath") });
                    if (!string.IsNullOrEmpty(lblPattadarPassBookName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblPattadarPassBookID.Text, lblPattadarPassBookName.Text, lblPattadarPassBook_FilePath.Text);
                    }
                    if (!string.IsNullOrEmpty(lblOneBName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblOneBID.Text, lblOneBName.Text, lblOneB_FilePath.Text);
                    }
                    if (!string.IsNullOrEmpty(lblAdangalName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblAdangalID.Text, lblAdangalName.Text, lblAdangal_FilePath.Text);
                    }
                    if (!string.IsNullOrEmpty(lblDFormPattaName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblDFormPattaID.Text, lblDFormPattaName.Text, lblDFormPatta_FilePath.Text);
                    }
                    if (!string.IsNullOrEmpty(lblECName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblECID.Text, lblECName.Text, lblEC_FilePath.Text);
                    }
                    if (!string.IsNullOrEmpty(lblRegistrationDocumentName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblRegistrationDocumentID.Text, lblRegistrationDocumentName.Text, lblRegistrationDocument_FilePath.Text);
                    }
                    if (!string.IsNullOrEmpty(lblLinkDocumentName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblLinkDocumentID.Text, lblLinkDocumentName.Text, lblLinkDocument_FilePath.Text);
                    }
                    if (!string.IsNullOrEmpty(lblWillName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblWillID.Text, lblWillName.Text, lblWill_FilePath.Text);
                    }
                    if (!string.IsNullOrEmpty(lblFamilyMemberCertificateName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblFamilyMemberCertificateID.Text, lblFamilyMemberCertificateName.Text, lblFamilyMemberCertificate_FilePath.Text);
                    }
                    ViewState["Docs"] = dt1;

                    gvDocs.DataSource = dt1;
                    gvDocs.DataBind();

                    //if (lblFlagEdit.Text.Trim().ToUpper() == "Y")
                    //{
                    //    btnForward.Visible = true;
                    //}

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

                //ViewState["IsEdit"] = "1";
                hdnIsEdit.Value = "1";
                GridViewRow item = (sender as Button).NamingContainer as GridViewRow;

                //CheckBox chkAG = (CheckBox)item.FindControl("chkAG");
                //divDeatilsEdit.Visible = false;
                //divDocs.Visible = false;

                ddlSelecrDocName.ClearSelection();
                //btnSave.Visible = false;
                //btnForward.Visible = false;
                //if (chkAG.Checked == true)
                //{


                divDeatilsEdit.Visible = true;

                divDocs.Visible = true;

                Label lblChildAutoID = (Label)item.FindControl("lblChildAutoID");

                //foreach (GridViewRow row in gvAGFinal.Rows)
                //{
                //    Label lblChildAutoID1 = row.FindControl("lblChildAutoID") as Label;
                //    CheckBox chkAG1 = (CheckBox)row.FindControl("chkAG");
                //    if (lblChildAutoID1.Text.Trim() != lblChildAutoID.Text.Trim())
                //    {
                //        chkAG1.Checked = false;
                //    }
                //}

                Label lblIsEdited = (Label)item.FindControl("lblIsEdited");

                Label lblMandalID = (Label)item.FindControl("lblMandalID");
                Label lblVillageID = (Label)item.FindControl("lblVillageID");

                Label lblRSRSurveyNo = (Label)item.FindControl("lblRSRSurveyNo");
                Label lblRSRExtent = (Label)item.FindControl("lblRSRExtent");
                Label lblRSRSubDivision = (Label)item.FindControl("lblRSRSubDivision");
                Label lblRSRSubDivExtent = (Label)item.FindControl("lblRSRSubDivExtent");
                //Label txtLandClassification = (Label)item.FindControl("txtLandClassification");
                Label lblLandClassificationID = (Label)item.FindControl("lblLandClassificationID");
                Label lblLandTypeID = (Label)item.FindControl("lblLandTypeID");

                Label lblKhathaNo = (Label)item.FindControl("lblKhathaNo");
                Label lblAadharNo = (Label)item.FindControl("lblAadharNo");
                Label lblPattadharName = (Label)item.FindControl("lblPattadharName");
                Label lblFatherName = (Label)item.FindControl("lblFatherName");
                Label lblPhoneNo = (Label)item.FindControl("lblPhoneNo");
                Label lblPattadharExtent = (Label)item.FindControl("lblPattadharExtent");

                Label lblExtentSelection = (Label)item.FindControl("lblExtentSelection");
                //RadioButton rbtnFull = (RadioButton)item.FindControl("rbtnFull");
                //RadioButton rbtnPart = (RadioButton)item.FindControl("rbtnPart");



                string FullPart = "";


                Label lblAreaunderRequisition = (Label)item.FindControl("lblAreaunderRequisition");
                Label lblEast = (Label)item.FindControl("lblEast");
                Label lblWest = (Label)item.FindControl("lblWest");
                Label lblNorth = (Label)item.FindControl("lblNorth");
                Label lblSouth = (Label)item.FindControl("lblSouth");
                Label lblApp1_Agri_Child_LAO_ID = (Label)item.FindControl("lblApp1_Agri_Child_LAO_ID");
                Label lblFlag = (Label)item.FindControl("lblFlag");

                Label lblType = (Label)item.FindControl("lblType");
                //Label lblSubType = (Label)item.FindControl("lblSubType");
                Label lblCount = (Label)item.FindControl("lblCount");


                lblChildAutoIDEdit.Text = lblChildAutoID.Text;

                lblApp1_Agri_Child_LAO_IDEdit.Text = lblApp1_Agri_Child_LAO_ID.Text;

                lblFlagEdit.Text = lblFlag.Text;

                ViewState["ChildAutoID"] = lblChildAutoID.Text;
                lblIsEdited.Text = lblIsEdited.Text;
                UsersBAL objbal = new UsersBAL();
                DataTable dtMandal = new DataTable();

                dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());

                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandalNew.DataSource = dtMandal;
                    ddlMandalNew.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandalNew.DataValueField = "MandalID";
                    ddlMandalNew.DataBind();

                }

                ddlMandalNew.Items.Insert(0, new ListItem("Select", ""));


                ddlMandalNew.ClearSelection();
                ddlMandalNew.Items.FindByValue(lblMandalID.Text.Trim()).Selected = true;


                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalNew.SelectedValue.ToString().Trim());
                ddlVillageNew.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillageNew.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillageNew.DataTextField = "VillageName";
                    ddlVillageNew.DataValueField = "VillageID";
                    ddlVillageNew.DataBind();
                }
                ddlVillageNew.Items.Insert(0, new ListItem("Select", ""));

                ddlVillageNew.ClearSelection();
                ddlVillageNew.Items.FindByValue(lblVillageID.Text.Trim()).Selected = true;

                txtRSRSurveyNo.Text = lblRSRSurveyNo.Text;
                txtRSRExtent.Text = lblRSRExtent.Text;

                txtRSRSubDivisionNew.Text = lblRSRSubDivision.Text;
                txtRSRSubDivExtent.Text = lblRSRSubDivExtent.Text;

                Appendix1Bal objbal1 = new Appendix1Bal();

                #region "Classification Of Land  "

                txtLandClassification.Text = lblLandClassificationID.Text.Trim();

                #endregion

                #region " Land Type "

                txtLandType.Text = lblLandTypeID.Text.Trim();

                #endregion

                #region " Type " 
                //DataTable dtType = new DataTable();
                //dtType = objbal1.GetNonAGType();
                //ddlTypeEdit.Items.Clear();
                //if (dtType.Rows.Count > 0)
                //{
                //    ddlTypeEdit.DataSource = dtType;
                //    ddlTypeEdit.DataTextField = "TypeName"; //TypeId,TypeName
                //    ddlTypeEdit.DataValueField = "TypeId";
                //    ddlTypeEdit.DataBind();
                //}
                //ddlTypeEdit.Items.Insert(0, new ListItem("Select", ""));

                //if (!string.IsNullOrEmpty(lblType.Text))
                //{
                //    ddlTypeEdit.ClearSelection();
                //    ddlTypeEdit.Items.FindByText(lblType.Text.Trim()).Selected = true;
                //}
                #endregion

                #region " Sub Type "

                //DataTable dtSubType = new DataTable();
                //dtSubType = objbal1.GetAppendix1AGSubType(ddlTypeEdit.SelectedItem.Value.Trim());
                //ddlSubTypeEdit.Items.Clear();
                //if (dtSubType.Rows.Count > 0)
                //{
                //    ddlSubTypeEdit.DataSource = dtSubType;
                //    ddlSubTypeEdit.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                //    ddlSubTypeEdit.DataValueField = "SubTypeId";
                //    ddlSubTypeEdit.DataBind();
                //}
                //ddlSubTypeEdit.Items.Insert(0, new ListItem("Select", ""));
                //if (!string.IsNullOrEmpty(lblSubType.Text))
                //{
                //    ddlSubTypeEdit.ClearSelection();
                //    ddlSubTypeEdit.Items.FindByText(lblSubType.Text.Trim()).Selected = true;
                //}
                txtTreesCount.Text = lblType.Text;
                txtCount.Text = lblCount.Text;

                #endregion


                txtKhathaNo.Text = lblKhathaNo.Text;
                txtAadharNo.Text = lblAadharNo.Text;
                txtPattadharName.Text = lblPattadharName.Text;
                txtFatherName.Text = lblFatherName.Text;
                txtPhoneNo.Text = lblPhoneNo.Text;
                txtPattadharExtent.Text = lblPattadharExtent.Text;

                rbtnFull.Checked = false;
                rbtnPart.Checked = false;
                if (!string.IsNullOrEmpty(lblExtentSelection.Text) && lblExtentSelection.Text.Trim().ToUpper() == "FULL")
                {
                    rbtnFull.Checked = true;
                }
                else
                {
                    rbtnPart.Checked = true;
                }

                lblExtent.Text = lblExtentSelection.Text;

                txtAreaunderRequisition.Text = lblAreaunderRequisition.Text;
                txtEast.Text = lblEast.Text;
                txtWest.Text = lblWest.Text;
                txtNorth.Text = lblNorth.Text;
                txtSouth.Text = lblSouth.Text;

                Label lblPattadarPassBookID = (Label)item.FindControl("lblPattadarPassBookID");
                Label lblPattadarPassBook_FilePath = (Label)item.FindControl("lblPattadarPassBook_FilePath");
                Label lblOneBID = (Label)item.FindControl("lblOneBID");
                Label lblOneB_FilePath = (Label)item.FindControl("lblOneB_FilePath");
                Label lblAdangalID = (Label)item.FindControl("lblAdangalID");
                Label lblAdangal_FilePath = (Label)item.FindControl("lblAdangal_FilePath");
                Label lblDFormPattaID = (Label)item.FindControl("lblDFormPattaID");
                Label lblDFormPatta_FilePath = (Label)item.FindControl("lblDFormPatta_FilePath");
                Label lblECID = (Label)item.FindControl("lblECID");
                Label lblEC_FilePath = (Label)item.FindControl("lblEC_FilePath");
                Label lblRegistrationDocumentID = (Label)item.FindControl("lblRegistrationDocumentID");
                Label lblRegistrationDocument_FilePath = (Label)item.FindControl("lblRegistrationDocument_FilePath");
                Label lblLinkDocumentID = (Label)item.FindControl("lblLinkDocumentID");
                Label lblLinkDocument_FilePath = (Label)item.FindControl("lblLinkDocument_FilePath");
                Label lblWillID = (Label)item.FindControl("lblWillID");
                Label lblWill_FilePath = (Label)item.FindControl("lblWill_FilePath");
                Label lblFamilyMemberCertificateID = (Label)item.FindControl("lblFamilyMemberCertificateID");
                Label lblFamilyMemberCertificate_FilePath = (Label)item.FindControl("lblFamilyMemberCertificate_FilePath");

                Label lblPattadarPassBookName = (Label)item.FindControl("lblPattadarPassBookName");
                Label lblOneBName = (Label)item.FindControl("lblOneBName");
                Label lblAdangalName = (Label)item.FindControl("lblAdangalName");
                Label lblDFormPattaName = (Label)item.FindControl("lblDFormPattaName");
                Label lblECName = (Label)item.FindControl("lblECName");
                Label lblRegistrationDocumentName = (Label)item.FindControl("lblRegistrationDocumentName");
                Label lblLinkDocumentName = (Label)item.FindControl("lblLinkDocumentName");
                Label lblWillName = (Label)item.FindControl("lblWillName");
                Label lblFamilyMemberCertificateName = (Label)item.FindControl("lblFamilyMemberCertificateName");

                DataTable dt1 = new DataTable();
                dt1.Columns.AddRange(new DataColumn[3] { new DataColumn("DocID"), new DataColumn("DocName"), new DataColumn("DocPath") });
                if (!string.IsNullOrEmpty(lblPattadarPassBookName.Text.Trim()))
                {
                    dt1.Rows.Add(lblPattadarPassBookID.Text, lblPattadarPassBookName.Text, lblPattadarPassBook_FilePath.Text);
                }
                if (!string.IsNullOrEmpty(lblOneBName.Text.Trim()))
                {
                    dt1.Rows.Add(lblOneBID.Text, lblOneBName.Text, lblOneB_FilePath.Text);
                }
                if (!string.IsNullOrEmpty(lblAdangalName.Text.Trim()))
                {
                    dt1.Rows.Add(lblAdangalID.Text, lblAdangalName.Text, lblAdangal_FilePath.Text);
                }
                if (!string.IsNullOrEmpty(lblDFormPattaName.Text.Trim()))
                {
                    dt1.Rows.Add(lblDFormPattaID.Text, lblDFormPattaName.Text, lblDFormPatta_FilePath.Text);
                }
                if (!string.IsNullOrEmpty(lblECName.Text.Trim()))
                {
                    dt1.Rows.Add(lblECID.Text, lblECName.Text, lblEC_FilePath.Text);
                }
                if (!string.IsNullOrEmpty(lblRegistrationDocumentName.Text.Trim()))
                {
                    dt1.Rows.Add(lblRegistrationDocumentID.Text, lblRegistrationDocumentName.Text, lblRegistrationDocument_FilePath.Text);
                }
                if (!string.IsNullOrEmpty(lblLinkDocumentName.Text.Trim()))
                {
                    dt1.Rows.Add(lblLinkDocumentID.Text, lblLinkDocumentName.Text, lblLinkDocument_FilePath.Text);
                }
                if (!string.IsNullOrEmpty(lblWillName.Text.Trim()))
                {
                    dt1.Rows.Add(lblWillID.Text, lblWillName.Text, lblWill_FilePath.Text);
                }
                if (!string.IsNullOrEmpty(lblFamilyMemberCertificateName.Text.Trim()))
                {
                    dt1.Rows.Add(lblFamilyMemberCertificateID.Text, lblFamilyMemberCertificateName.Text, lblFamilyMemberCertificate_FilePath.Text);
                }
                ViewState["Docs"] = dt1;

                gvDocs.DataSource = dt1;
                gvDocs.DataBind();


                //}
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void ddlTypeEdit_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                //DropDownList ddlType = (DropDownList)sender;
                //GridViewRow row = (GridViewRow)ddlType.Parent.Parent;
                //Label lblSubType = row.FindControl("lblSubType") as Label;
                //DropDownList ddlSubType = row.FindControl("ddlSubType") as DropDownList;
                #region " Sub Type  "
                DataTable dtSubType = new DataTable();
                //dtSubType = objbal.GetAppendix1AGSubType(ddlTypeEdit.SelectedItem.Value.Trim());
                //ddlSubTypeEdit.Items.Clear();
                //if (dtSubType.Rows.Count > 0)
                //{
                //    ddlSubTypeEdit.DataSource = dtSubType;
                //    ddlSubTypeEdit.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                //    ddlSubTypeEdit.DataValueField = "SubTypeId";
                //    ddlSubTypeEdit.DataBind();
                //}
                //ddlSubTypeEdit.Items.Insert(0, new ListItem("Select", ""));

                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlMandalNew_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalNew.SelectedValue.ToString().Trim());
                ddlVillageNew.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillageNew.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillageNew.DataTextField = "VillageName";
                    ddlVillageNew.DataValueField = "VillageID";
                    ddlVillageNew.DataBind();
                }
                ddlVillageNew.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            try
            {
                //string Email = ((TextBox)gvEmailMobileDetails.FooterRow.FindControl("txtEmail_ID")).Text;
                //string Phoneno = ((TextBox)gvEmailMobileDetails.FooterRow.FindControl("txtPhone_No")).Text;//

                if (ViewState["Docs"] == null)
                {
                    DataTable dt1 = new DataTable();
                    dt1.Columns.AddRange(new DataColumn[3] { new DataColumn("DocID"), new DataColumn("DocName"), new DataColumn("DocPath") });

                    ViewState["Docs"] = dt1;
                }

                DataTable dtspace = new DataTable();
                DataTable dt = (DataTable)ViewState["Docs"];
                if (dt != null && dt.Rows.Count > 0)
                {
                    bool itemExists = false;
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                        {
                            if (dt.Rows[intdex]["DocID"].ToString().Trim().ToUpper() == ddlSelecrDocName.SelectedValue.Trim().ToUpper())
                            {
                                itemExists = true;
                                break;
                            }
                        }
                    }

                    if (itemExists)
                    {
                        string script = "alert('Document Already Uploaded');";
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "ServerControlScript", script, true);
                    }
                    else
                    {
                        string docpath = "";
                        if (flDoc.HasFile)
                        {
                            docpath = savefile("Docs\\1A\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
                        }

                        dt.Rows.Add(ddlSelecrDocName.SelectedValue, ddlSelecrDocName.SelectedItem.Text, docpath);
                        ViewState["Docs"] = dt;
                        gvDocs.DataSource = dt;
                        gvDocs.DataBind();
                    }
                }
                else
                {
                    string docpath = "";
                    if (flDoc.HasFile)
                    {
                        docpath = savefile("Docs\\1A\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
                    }

                    dt.Rows.Add(ddlSelecrDocName.SelectedValue, ddlSelecrDocName.SelectedItem.Text, docpath);
                    ViewState["Docs"] = dt;
                    BindDocsGridView();
                }

            }
            catch (Exception ex)
            {
            }
        }

        public void BindDocsGridView()
        {
            try
            {

                DataTable dtBG = (DataTable)ViewState["Docs"];
                //if (dtBG != null && dtBG.Rows.Count > 0)
                //{
                gvDocs.DataSource = dtBG;
                gvDocs.DataBind();
                //}

            }
            catch (Exception ex)
            {

            }
        }

        protected void DeleteDocDetails(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["Docs"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["Docs"] = dt;
                BindDocsGridView();
            }
            catch (Exception ex)
            {

            }
        }

        protected void gvDocs_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblDocPath = e.Row.FindControl("lblDocPath") as Label;

                    HyperLink hlAppendix1DocView = e.Row.FindControl("hlAppendix1DocView") as HyperLink;

                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblDocPath.Text.ToString().Trim());
                    hlAppendix1DocView.NavigateUrl = url;


                }


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged1(object sender, EventArgs e)
        {
            try
            {
                BindAppendix1ADetails(ddlProjectName.SelectedItem.Value.Trim());
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void chkAll_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as CheckBox).NamingContainer as GridViewRow;
                CheckBox chkAll = (CheckBox)item.FindControl("chkAll");
                if (chkAll.Checked == true)
                {
                    foreach (GridViewRow row in gvAGFinal.Rows)
                    {
                        CheckBox chkAG1 = (CheckBox)row.FindControl("chkAG");
                        chkAG1.Checked = true;
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}