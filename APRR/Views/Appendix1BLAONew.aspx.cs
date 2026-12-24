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
    public partial class Appendix1BLAONew : System.Web.UI.Page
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

                        hlAppendix1DocView.Visible = false;
                        hlAppendix1DPR.Visible = false;
                        hlAppendix1DigitalMap.Visible = false;

                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string ProjectID = "", DistID = "";
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID;
                        }

                        BindProjects();
                        BindDistricts();

                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(DistID).Selected = true;
                        ddlDistrict.Enabled = false;

                        BindMandal();

                        //BindAgricultureData();

                        // BindSavedDetailsNonAG(ProjectID);

                        //#region " Check Submission Flag "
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
                        //#endregion

                        //BindNonAgricultureData();


                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                        string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                        if (QueryStringparameters != null)
                        {
                            ProjectID = QueryStringparameters[0];
                            ddlProjectName.ClearSelection();
                            ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                            ddlProjectName.Enabled = false;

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

                //dtDist = objbal.GetProjects(ProjectID.Trim());
                dtDist = objbal.GetProjectsLAO(hfuserid.Value.Trim(), hfrole.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                //ddlProjectName.Items.Insert(0, new ListItem("Select", ""));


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
                ddlVillage.Items.Clear();
                BindMandal();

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

        private void BindSavedDetailsNonAG(string ProjectID)
        {
            try
            {
                divDetails.Visible = true;

                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1BDetailsComp(ProjectID.Trim());


                hlAppendix1DocView.Visible = false;
                hlAppendix1DPR.Visible = false;
                hlAppendix1DigitalMap.Visible = false;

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
                    lblAutoID.Text = dtAG.Rows[0]["ID"].ToString(); // ID,

                    //ddlProjectName.ClearSelection();
                    //ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                    //ddlProjectName.Enabled = false;
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DistrictID"].ToString()))
                    {
                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(dtAG.Rows[0]["DistrictID"].ToString().Trim()).Selected = true;
                        //ddlDistrict.Enabled = false;
                    }
                    BindMandal();
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["MandalID"].ToString()))
                    {
                        ddlMandal.ClearSelection();
                        ddlMandal.Items.FindByValue(dtAG.Rows[0]["MandalID"].ToString().Trim()).Selected = true;
                        //ddlMandal.Enabled = false;
                    }
                    BindVillages();

                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["VillageID"].ToString()))
                    {
                        ddlVillage.ClearSelection();
                        ddlVillage.Items.FindByValue(dtAG.Rows[0]["VillageID"].ToString().Trim()).Selected = true;
                        //ddlVillage.Enabled = false;
                    }


                    //,[Area_NonAgri_Land]				,[Reason_NonAgri]
                    txtNonAGLandArea.Text = dtAG.Rows[0]["Area_NonAgri_Land"].ToString();
                    txtNonAGReason.Text = dtAG.Rows[0]["Reason_NonAgri"].ToString();



                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString()))
                    {
                        hlAppendix1DocView.Visible = true;
                        txtCombinedFilepath.Text = dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString().Trim());
                        hlAppendix1DocView.NavigateUrl = url;
                    }
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DPR_Filepath"].ToString()))
                    {
                        hlAppendix1DPR.Visible = true;
                        txtDPRFilepath.Text = dtAG.Rows[0]["DPR_Filepath"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtAG.Rows[0]["DPR_Filepath"].ToString().Trim());

                        hlAppendix1DPR.NavigateUrl = url1;
                    }
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DigitalMap_FilePath"].ToString()))
                    {
                        hlAppendix1DigitalMap.Visible = true;
                        txtDigitalmapFilepath.Text = dtAG.Rows[0]["DigitalMap_FilePath"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtAG.Rows[0]["DigitalMap_FilePath"].ToString().Trim());

                        hlAppendix1DigitalMap.NavigateUrl = url1;
                    }

                }
                if (dtAGChild.Rows.Count > 0)
                {
                    ViewState["AGbody"] = dtAGChild;
                    gvNonAGFinal.DataSource = dtAGChild;
                    gvNonAGFinal.DataBind();
                }
            }
            catch (Exception)
            {

                throw;
            }
        }


        #region " Non Agriculture "

        private void BindNonAgricultureData()
        {
            try
            {
                DataTable dtNonAG = new DataTable();
                dtNonAG.Columns.AddRange(new DataColumn[22] { new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                    new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                    new DataColumn("LandClassificationID"),new DataColumn("ClasificationLand"),
                    new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                    new DataColumn("Mobile_Number"),new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                    new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                    new DataColumn("South"),new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count"),
                    new DataColumn("TPNo")}); //



                dtNonAG.Rows.Add("12-87/A", "1", "Test", "0.5", "1", "Residential", "1389", "987456213548", "Test Name", "Test Father", "9874563215", "2", "Full", "1", "East", "West",
                    "North", "South", "Trees", "Teak", "10", "TP123"); //
                dtNonAG.Rows.Add("12-87/B2", "2", "Test", "2", "2", "Commercial", "1520", "655855555555", "Test Name", "Test Father", "8547512586", "2", "Full", "1", "East 1", "West1",
                    "North1", "South1", "Tanks", "Tanks", "20", "TP456");

                if (dtNonAG.Rows.Count > 0)
                {
                    //ViewState["NonAG"] = dtNonAG;
                    //gvNonAGRData.DataSource = dtNonAG;
                    //gvNonAGRData.DataBind();
                }

                //GridView1.DataSource = dtNonAG;
                //GridView1.DataBind();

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

                TextBox txtKhathaNo = (TextBox)item.FindControl("txtKhathaNo");
                TextBox txtAadharNo = (TextBox)item.FindControl("txtAadharNo");
                TextBox txtPattadharName = (TextBox)item.FindControl("txtPattadharName");
                TextBox txtFatherName = (TextBox)item.FindControl("txtFatherName");
                TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                TextBox txtPhoneNo = (TextBox)item.FindControl("txtPhoneNo");

                TextBox txtTPNo = (TextBox)item.FindControl("txtTPNo");

                RadioButton rbtnFullF = (RadioButton)item.FindControl("rbtnFullF");
                RadioButton rbtnPartF = (RadioButton)item.FindControl("rbtnPartF");
                string FullPart = "";
                if (rbtnFullF.Checked)
                {
                    FullPart = "Full";
                }
                else if (rbtnPartF.Checked)
                {
                    FullPart = "Part";
                }

                TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                TextBox txtEast = (TextBox)item.FindControl("txtEast");
                TextBox txtWest = (TextBox)item.FindControl("txtWest");
                TextBox txtNorth = (TextBox)item.FindControl("txtNorth");
                TextBox txtSouth = (TextBox)item.FindControl("txtSouth");

                DropDownList ddlTypeF = (DropDownList)item.FindControl("ddlTypeF");
                DropDownList ddlSubTypeF = (DropDownList)item.FindControl("ddlSubTypeF");
                TextBox txtCount = (TextBox)item.FindControl("txtCount");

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
                        ddlLandClassificationF.SelectedItem.Value, ddlLandClassificationF.SelectedItem.Text, txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                        txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                        txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text,
                        ddlTypeF.SelectedItem.Text, ddlSubTypeF.SelectedItem.Text, txtCount.Text, txtPhoneNo.Text, txtTPNo.Text.Trim(),
                        ddlDistrict.SelectedItem.Value, ddlMandalF.SelectedItem.Value, ddlVillageF.SelectedItem.Value,
                        ddlMandalF.SelectedItem.Text, ddlVillageF.SelectedItem.Text,
                        "A");
                        ViewState["AGbody"] = dtAGFooter;

                        gvNonAGFinal.DataSource = dtAGFooter;
                        gvNonAGFinal.DataBind();
                    }


                }
                else
                {

                    dtAGFooter.Columns.AddRange(new DataColumn[29] { new DataColumn("IDK"),new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                    new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                    new DataColumn("ClasificationLand"),new DataColumn("Description"),
                    new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                    new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                    new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                    new DataColumn("South"),new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),
                    new DataColumn("Structure_Count"),new DataColumn("Mobile_Number"),new DataColumn("TPNo"),
                    new DataColumn("DistID"),new DataColumn("MandalID"),new DataColumn("VillageID"),
                    new DataColumn("MandalName"),new DataColumn("VillageName"),new DataColumn("IsEdited")}); //

                    dtAGFooter.Rows.Add("0", txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                    ddlLandClassificationF.SelectedItem.Value, ddlLandClassificationF.SelectedItem.Text, txtKhathaNo.Text,
                    txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                    txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                    txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text,
                    ddlTypeF.SelectedItem.Text, ddlSubTypeF.SelectedItem.Text, txtCount.Text, txtPhoneNo.Text, txtTPNo.Text.Trim(),
                    ddlDistrict.SelectedItem.Value, ddlMandalF.SelectedItem.Value, ddlVillageF.SelectedItem.Value,
                    ddlMandalF.SelectedItem.Text, ddlVillageF.SelectedItem.Text,
                    "A"
                    );
                    ViewState["AGbody"] = dtAGFooter;

                    gvNonAGFinal.DataSource = dtAGFooter;
                    gvNonAGFinal.DataBind();

                }

                txtRSRSurveyNo.Text = ""; txtRSRExtent.Text = ""; txtRSRSubDivision.Text = ""; txtRSRSubDivExtent.Text = "";
                ddlLandClassificationF.ClearSelection(); txtKhathaNo.Text = ""; txtAadharNo.Text = ""; txtPattadharName.Text = "";
                txtFatherName.Text = ""; txtPhoneNo.Text = ""; txtPattadharExtent.Text = ""; rbtnFullF.Checked = false;
                rbtnPartF.Checked = false; txtAreaunderRequisition.Text = ""; txtEast.Text = ""; txtWest.Text = "";
                txtNorth.Text = ""; txtSouth.Text = "";
                ddlTypeF.ClearSelection(); ddlSubTypeF.ClearSelection(); txtCount.Text = ""; txtTPNo.Text = "";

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
                //Label lblLandClassificationID = (Label)item.FindControl("lblLandClassificationID");

                DropDownList ddlLandClassification = (DropDownList)item.FindControl("ddlLandClassification");

                TextBox txtKhathaNo = (TextBox)item.FindControl("txtKhathaNo");
                TextBox txtAadharNo = (TextBox)item.FindControl("txtAadharNo");
                TextBox txtPattadharName = (TextBox)item.FindControl("txtPattadharName");
                TextBox txtFatherName = (TextBox)item.FindControl("txtFatherName");
                TextBox txtPhoneNo = (TextBox)item.FindControl("txtPhoneNo");
                TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                //
                TextBox txtTPNo = (TextBox)item.FindControl("txtTPNo");
                RadioButton rbtnFullF = (RadioButton)item.FindControl("rbtnFull");
                RadioButton rbtnPartF = (RadioButton)item.FindControl("rbtnPart");


                string FullPart = "";
                if (rbtnFullF.Checked)
                {
                    FullPart = "Full";
                }
                else if (rbtnPartF.Checked)
                {
                    FullPart = "Part";
                }

                TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                TextBox txtEast = (TextBox)item.FindControl("txtEast");
                TextBox txtWest = (TextBox)item.FindControl("txtWest");
                TextBox txtNorth = (TextBox)item.FindControl("txtNorth");
                TextBox txtSouth = (TextBox)item.FindControl("txtSouth");

                DropDownList ddlType = (DropDownList)item.FindControl("ddlType");
                DropDownList ddlSubType = (DropDownList)item.FindControl("ddlSubType");
                TextBox txtCount = (TextBox)item.FindControl("txtCount");

                DropDownList ddlMandalGrd = (DropDownList)item.FindControl("ddlMandalGrd");
                DropDownList ddlVillageGrd = (DropDownList)item.FindControl("ddlVillageGrd");


                #region " Validations "
                bool validationflag = false;

                if (ddlDistrict.SelectedIndex == 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select District');", true);
                    ddlDistrict.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlMandal.SelectedIndex == 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Mandal / Municipality / Municipal Corporation');", true);
                    ddlMandal.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlVillage.SelectedIndex == 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Village');", true);
                    ddlVillage.Focus();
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

                if (ddlLandClassification.SelectedIndex == 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Classification of Land');", true);
                    ddlLandClassification.Focus();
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
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter Name of the Pattadhar');", true);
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
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Enter Owner Extent in Sq. Yards');", true);
                    txtPattadharExtent.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtAreaunderRequisition.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Enter Area under requisition(in Sq. Yards)');", true);
                    txtAreaunderRequisition.Focus();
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
                if (string.IsNullOrEmpty(txtNorth.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter North');", true);
                    txtNorth.Focus();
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
                                   && Convert.ToDecimal(dt.Rows[intdex]["PattadharExtent"].ToString().Trim().ToUpper()) == Convert.ToDecimal(txtPattadharExtent.Text.Trim().ToUpper()))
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
                                    ddlLandClassification.SelectedItem.Value,
                                    ddlLandClassification.SelectedItem.Text, txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                                    txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                                    txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text,
                                    ddlType.SelectedItem.Text, ddlSubType.SelectedItem.Text, txtCount.Text, txtPhoneNo.Text, txtTPNo.Text.Trim(),
                                    ddlDistrict.SelectedItem.Value, ddlMandal.SelectedItem.Value, ddlVillage.SelectedItem.Value,
                                    ddlMandalGrd.SelectedItem.Text, ddlVillageGrd.SelectedItem.Text, "A");
                            ViewState["AGbody"] = dtAGbody;

                            gvNonAGFinal.DataSource = dtAGbody;
                            gvNonAGFinal.DataBind();
                        }

                    }
                    else
                    {

                        //IDK RSR_SurveyNo    RSR_TotalExtent RSR_SubDivision RSR_SubDivisionExtent ClasificationLand   Description KhataNo AadharNo 
                        //NameOfPattadhar Father_HusbandName PattadharExtent ExtentSelection AreaUnderRequisition    East West    North South   
                        //Structure_Type Structure_Sub_Type  Structure_Count Mobile_Number   TPNo DistID  DistName MandalID    MandalName VillageID   
                        //VillageName IsEdited

                        dtAGbody.Columns.AddRange(new DataColumn[29] {new DataColumn("IDK"),
                        new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                        new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                        new DataColumn("ClasificationLand"),new DataColumn("Description"),
                        new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                        new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                        new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                        new DataColumn("South"),new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),
                        new DataColumn("Structure_Count"),new DataColumn("Mobile_Number"),new DataColumn("TPNo"),
                        new DataColumn("DistID"),new DataColumn("MandalID"),new DataColumn("VillageID"),
                        new DataColumn("MandalName"),new DataColumn("VillageName"),new DataColumn("IsEdited")}); //

                        dtAGbody.Rows.Add("0", txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                                   ddlLandClassification.SelectedItem.Value,
                                   ddlLandClassification.SelectedItem.Text, txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                                   txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text, txtEast.Text,
                                   txtWest.Text, txtNorth.Text, txtSouth.Text,
                                   ddlType.SelectedItem.Text, ddlSubType.SelectedItem.Text, txtCount.Text, txtPhoneNo.Text, txtTPNo.Text.Trim(),
                                   ddlDistrict.SelectedItem.Value, ddlMandal.SelectedItem.Value, ddlVillage.SelectedItem.Value,
                                    ddlMandalGrd.SelectedItem.Text, ddlVillageGrd.SelectedItem.Text,
                                    "A");

                        ViewState["AGbody"] = dtAGbody;
                        gvNonAGFinal.DataSource = dtAGbody;
                        gvNonAGFinal.DataBind();
                    }
                }

                //BindAGFinalData(dtAGbody);
            }
            catch (Exception ex)
            {

                throw;
            }
        }



        protected void gvNonAGFinal_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvNonAGFinal.Rows.Count > 0)
                {
                    gvNonAGFinal.UseAccessibleHeader = true;
                    gvNonAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvNonAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        public void BindNonAGFinalData(DataTable dt)
        {
            try
            {
                //DataTable dt = new DataTable();
                //if (ViewState["NonAGFinal"] != null)
                //{
                //    dt = (DataTable)ViewState["NonAGFinal"];
                //}
                gvNonAGFinal.DataSource = dt;
                gvNonAGFinal.DataBind();

            }
            catch (Exception ex)
            {

            }
        }

        protected void NonAGDeleteDetails(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["NonAGFinal"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["NonAGFinal"] = dt;
                //BindNonAGFinalData();
            }
            catch (Exception ex)
            {

            }
        }



        protected void gvNonAGFinal_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblExtentSelection = e.Row.FindControl("lblExtentSelection") as Label;
                    //CheckBox chkAG = e.Row.FindControl("chkAG") as CheckBox;
                    Label lblIsEdited = e.Row.FindControl("lblIsEdited") as Label;

                    Label lblSupportingDoc = e.Row.FindControl("lblSupportingDoc") as Label;
                    Label lblLAOProceedings = e.Row.FindControl("lblLAOProceedings") as Label;
                    Label lblSurveyMap = e.Row.FindControl("lblSurveyMap") as Label;

                    HyperLink hlSupportingDoc = e.Row.FindControl("hlSupportingDoc") as HyperLink;
                    HyperLink hlLAOProceedings = e.Row.FindControl("hlLAOProceedings") as HyperLink;
                    HyperLink hlSurveyMap = e.Row.FindControl("hlSurveyMap") as HyperLink;


                    if (lblExtentSelection.Text.Trim().ToUpper() == "F")
                    {
                        lblExtentSelection.Text = "Full";
                    }
                    else if (lblExtentSelection.Text.Trim().ToUpper() == "P")
                    {
                        lblExtentSelection.Text = "Part";
                    }

                    //if (lblIsEdited.Text.Trim() == "A")
                    //{
                    //    chkAG.Checked = true;
                    //    chkAG.Enabled = false;
                    //}
                    //else
                    //{
                    //    chkAG.Enabled = true;
                    //}

                    hlSupportingDoc.Visible = false;
                    if (!string.IsNullOrEmpty(lblSupportingDoc.Text))
                    {
                        hlSupportingDoc.Visible = true;
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblSupportingDoc.Text.Trim());
                        hlSupportingDoc.NavigateUrl = url1;
                    }

                    hlLAOProceedings.Visible = false;
                    if (!string.IsNullOrEmpty(lblLAOProceedings.Text))
                    {
                        hlLAOProceedings.Visible = true;
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblLAOProceedings.Text.Trim());
                        hlLAOProceedings.NavigateUrl = url1;
                    }

                    hlSurveyMap.Visible = false;
                    if (!string.IsNullOrEmpty(lblSurveyMap.Text))
                    {
                        hlSurveyMap.Visible = true;
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblSurveyMap.Text.Trim());
                        hlSurveyMap.NavigateUrl = url1;
                    }

                }
            }
            catch (Exception ex)
            {

            }

        }

        #endregion



        public string savefile(string filetype, FileUpload file)
        {
            string pathsave = string.Empty;
            //string path = ConfigurationManager.AppSettings["Appendix1Docs"] + ddlProjectName.SelectedValue.Trim() + filetype + "\\";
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
                //ots.DformFilepath = savefile("D-Form", fileuploaddform);

                Appendix1Dal appendix1 = new Appendix1Dal();
                appendix1.App1_NonAgriID = lblAutoID.Text.Trim();
                appendix1.Project_Id = ddlProjectName.SelectedValue.Trim();
                appendix1.Project_Name = ddlProjectName.SelectedItem.Text.Trim();
                appendix1.DistrictID = ddlDistrict.SelectedValue.Trim();
                appendix1.MandalID = ddlMandal.SelectedValue.Trim();
                appendix1.VillageID = ddlVillage.SelectedValue.Trim();
                appendix1.HabitationID = "";// ddlHabitation.SelectedValue.Trim();
                appendix1.RSR_SurveyNo = "";
                appendix1.RSR_Sub_Division = "";



                #region " Non AG "

                DataTable dtNonAGData = new DataTable();

                if (ViewState["AGbody"] != null)
                {
                    DataTable dt = ViewState["AGbody"] as DataTable;
                    if (dt.Rows.Count > 0)
                    {
                        dtNonAGData.Columns.AddRange(new DataColumn[29] { new DataColumn("App1_NonAgriChildID"),new DataColumn("RSR_SurveyNo"),
                            new DataColumn("RSR_TotalExtent"),
                            new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"), new DataColumn("ClasificationLand"),
                            new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"),
                            new DataColumn("Father_HusbandName"),
                            new DataColumn("PattadharExtent"), new DataColumn("ExtentSelection"),new DataColumn("AreaUnderRequisition"),
                            new DataColumn("East"), new DataColumn("West"),new DataColumn("North"),new DataColumn("South"),
                            new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count"),
                            new DataColumn("Mobile_Number"),
                            new DataColumn("DistID"),new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("TPNo"),new DataColumn("SupportingDocument_FilePath"),new DataColumn("LAO_Proceedings_FilePath"),
                            new DataColumn("Survey_Map_FilePath"),new DataColumn("Edit_Flag")
                        }); //

                        foreach (GridViewRow row in gvNonAGFinal.Rows)
                        {
                            CheckBox chkAG = row.FindControl("chkAG") as CheckBox; //lblChildAutoID
                            //<asp:Label ID="lblIsEdited" runat="server" Visible="false"  Text='<%# Eval("IsEdited")%>'></asp:Label>
                            Label lblIsEdited = row.FindControl("lblIsEdited") as Label;

                            Label lblChildAutoID = row.FindControl("lblChildAutoID") as Label;
                            Label lblMandalID = row.FindControl("lblMandalID") as Label;
                            Label lblVillageID = row.FindControl("lblVillageID") as Label;
                            Label lblRSRSurveyNo = row.FindControl("lblRSRSurveyNo") as Label;
                            Label lblRSRExtent = row.FindControl("lblRSRExtent") as Label;
                            Label lblRSRSubDivision = row.FindControl("lblRSRSubDivision") as Label;
                            Label lblRSRSubDivExtent = row.FindControl("lblRSRSubDivExtent") as Label;
                            Label lblLandClassificationID = row.FindControl("lblLandClassificationID") as Label;
                            Label lblLandTypeID = row.FindControl("lblLandTypeID") as Label;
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
                            Label lblSubType = row.FindControl("lblSubType") as Label;
                            Label lblCount = row.FindControl("lblCount") as Label;
                            Label lblTPNo = row.FindControl("lblTPNo") as Label;

                            FileUpload flSupportingDoc = row.FindControl("flSupportingDoc") as FileUpload;
                            FileUpload flLAOProceedings = row.FindControl("flLAOProceedings") as FileUpload;
                            FileUpload flSurveyMap = row.FindControl("flSurveyMap") as FileUpload;

                            string ExtentSelection = "";
                            if (lblExtentSelection.Text.ToString().Trim().ToUpper() == "FULL" ||
                                lblExtentSelection.Text.ToString().Trim().ToUpper() == "F")
                            {
                                ExtentSelection = "F";
                            }
                            else if (lblExtentSelection.Text.ToString().Trim().ToUpper() == "PART" ||
                                lblExtentSelection.Text.ToString().Trim().ToUpper() == "P")
                            {
                                ExtentSelection = "P";
                            }

                            string EditFalg = "N";
                            if (lblIsEdited.Text.Trim() == "A")
                            {
                                EditFalg = "A";
                            }
                            else
                            {
                                EditFalg = "Y";
                            }
                            if (chkAG.Checked == true)
                            {

                                if (!flSupportingDoc.HasFile)
                                {
                                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Select Supporting Document');", true);
                                    return;
                                }
                                else if (flSupportingDoc.HasFile && System.IO.Path.GetExtension(flSupportingDoc.FileName.ToString().ToLower()) != ".pdf")
                                {
                                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Select Supporting Document .pdf file only');", true);
                                    return;
                                }

                                if (!flLAOProceedings.HasFile)
                                {
                                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Select LAO Proceedings');", true);
                                    return;
                                }
                                else if (flLAOProceedings.HasFile && System.IO.Path.GetExtension(flLAOProceedings.FileName.ToString().ToLower()) != ".pdf")
                                {
                                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Select LAO Proceedings .pdf file only');", true);
                                    return;
                                }

                                if (!flSurveyMap.HasFile)
                                {
                                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Select Survey Map');", true);
                                    return;
                                }
                                else if (flSurveyMap.HasFile && System.IO.Path.GetExtension(flSurveyMap.FileName.ToString().ToLower()) != ".pdf")
                                {
                                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Select Survey Map .pdf file only');", true);
                                    return;
                                }

                            }

                            string SupportingDocFilpath = "", LAOProceedingsFilpath = "", SurveyMapFilpath = "";
                            if (flSupportingDoc.HasFile)
                            {
                                SupportingDocFilpath = savefile("1B\\SupportingDoc", flSupportingDoc);
                            }
                            if (flLAOProceedings.HasFile)
                            {
                                LAOProceedingsFilpath = savefile("1B\\LAOProceedings", flLAOProceedings);
                            }
                            if (flSurveyMap.HasFile)
                            {
                                SurveyMapFilpath = savefile("1B\\SurveyMap", flSurveyMap);
                            }


                            dtNonAGData.Rows.Add(lblChildAutoID.Text.Trim(),
                              lblRSRSurveyNo.Text.Trim(), lblRSRExtent.Text.Trim(), lblRSRSubDivision.Text.Trim(),
                              lblRSRSubDivExtent.Text.Trim(), lblLandClassificationID.Text.Trim(), lblKhathaNo.Text.Trim(),
                              lblAadharNo.Text.Trim(), lblPattadharName.Text.Trim(), lblFatherName.Text.Trim(),
                              lblPattadharExtent.Text.Trim(), ExtentSelection, lblAreaunderRequisition.Text.Trim(),
                              lblEast.Text.Trim(), lblWest.Text.Trim(), lblNorth.Text.Trim(), lblSouth.Text.Trim(),
                              lblType.Text.Trim(), lblSubType.Text.Trim(), lblCount.Text.Trim(),
                              lblPhoneNo.Text.Trim(), ddlDistrict.SelectedValue.Trim(),
                              lblMandalID.Text.Trim(), lblVillageID.Text.Trim(), lblTPNo.Text.Trim(),
                              SupportingDocFilpath, LAOProceedingsFilpath, SurveyMapFilpath, EditFalg

                              );

                            //dtNonAGData.Rows.Add(
                            //  dt.Rows[i]["RSR_SurveyNo"].ToString(), dt.Rows[i]["RSR_TotalExtent"].ToString(),
                            //  dt.Rows[i]["RSR_SubDivision"].ToString(), dt.Rows[i]["RSR_SubDivisionExtent"].ToString(),
                            //  dt.Rows[i]["ClasificationLand"].ToString(),
                            //  dt.Rows[i]["KhataNo"].ToString(), dt.Rows[i]["AadharNo"].ToString(), dt.Rows[i]["NameOfPattadhar"].ToString(),
                            //  dt.Rows[i]["Father_HusbandName"].ToString(), dt.Rows[i]["PattadharExtent"].ToString(), ExtentSelection,
                            //  dt.Rows[i]["AreaUnderRequisition"].ToString(), dt.Rows[i]["East"].ToString(), dt.Rows[i]["West"].ToString(),
                            //  dt.Rows[i]["North"].ToString(), dt.Rows[i]["South"].ToString(),
                            //  dt.Rows[i]["Structure_Type"].ToString(), dt.Rows[i]["Structure_Sub_Type"].ToString(), dt.Rows[i]["Structure_Count"].ToString(),
                            //  dt.Rows[i]["Mobile_Number"].ToString(),
                            //  dt.Rows[i]["DistID"].ToString(), dt.Rows[i]["MandalID"].ToString(), dt.Rows[i]["VillageID"].ToString(),
                            //  dt.Rows[i]["TPNo"].ToString()); //
                        }
                    }
                }

                appendix1.NonAgri_LAO_Type = dtNonAGData;

                appendix1.Area_NonAgri_Land = txtNonAGLandArea.Text;
                appendix1.Reason_NonAgri = txtNonAGReason.Text;



                if (flFiledMap.HasFile && string.IsNullOrEmpty(txtCombinedFilepath.Text))
                {
                    appendix1.Accurate_Extent_Filepath = savefile("1B", flFiledMap);
                }
                else if (!flFiledMap.HasFile && !string.IsNullOrEmpty(txtCombinedFilepath.Text))
                {
                    appendix1.Accurate_Extent_Filepath = txtCombinedFilepath.Text;
                }


                if (flProjectReport.HasFile && string.IsNullOrEmpty(txtDPRFilepath.Text))
                {
                    appendix1.DPR_Filepath = savefile("1B", flProjectReport);
                }
                else if (!flProjectReport.HasFile && !string.IsNullOrEmpty(txtDPRFilepath.Text))
                {
                    appendix1.DPR_Filepath = txtDPRFilepath.Text;
                }
                if (flDigitalmap.HasFile && string.IsNullOrEmpty(txtDigitalmapFilepath.Text))
                {
                    appendix1.DigitalMap_FilePath = savefile("1B", flDigitalmap);
                }
                else if (!flDigitalmap.HasFile && !string.IsNullOrEmpty(txtDigitalmapFilepath.Text))
                {
                    appendix1.DigitalMap_FilePath = txtDigitalmapFilepath.Text;
                }


                #endregion

                //[App1_NonAgriChildID] [int] NULL,
                //[RSR_SurveyNo][nvarchar](100) NULL,
                //[RSR_TotalExtent][decimal](18, 4) NULL,
                //[RSR_SubDivision][nvarchar](100) NULL,
                //[RSR_SubDivisionExtent][decimal](18, 4) NULL,
                //[ClasificationLand][int] NULL,
                //[KhataNo][nvarchar](100) NULL,
                //[AadharNo][varchar](50) NULL,
                //[NameOfPattadhar][varchar](100) NULL,
                //[Father_HusbandName] [varchar](100) NULL,
                //[PattadharExtent] [decimal](18, 4) NULL,
                //[ExtentSelection][char](1) NOT NULL,
                //[AreaUnderRequisition] [varchar](100) NULL,
                //[East] [varchar](100) NULL,
                //[West] [varchar](100) NULL,
                //[North] [varchar](100) NULL,
                //[South] [varchar](100) NULL,
                //[Structure_Type] [varchar](50) NULL,
                //[Structure_Sub_Type] [varchar](50) NULL,
                //[Structure_Count] [int] NULL,
                //[Mobile_Number] [varchar](50) NULL,
                //[DistID] [int] NULL,
                //[MandalID][int] NULL,
                //[VillageID] [int] NULL,
                //[TPNo] [varchar](30) NULL,
                //[SupportingDocument_FilePath] [nvarchar](max) NULL,
                //[LAO_Proceedings_FilePath] [nvarchar](max) NULL,
                //[Survey_Map_FilePath] [nvarchar](max) NULL,
                //[Edit_Flag] [char](1) NULL









                appendix1.Create_By = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();
                int result = objbal.SaveAppendix1BNonAGComp(appendix1);
                if (result > 0)
                {
                    //clearControlls();
                    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Saved Successfully');", true);
                    //Response.Redirect("/APRR/Views/Appendix2.aspx");
                    //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please select atleast one checkbox');", true);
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





        public void clearControlls()
        {
            try
            {
                //txtAGLandArea.Text = "";
                //txtAGReason.Text = "";
                txtNonAGLandArea.Text = "";
                txtNonAGReason.Text = "";
                ViewState["AGFinal"] = null;
                ViewState["NonAGFinal"] = null;

                //gvAGFinal.DataSource = null;
                //gvAGFinal.DataBind();
                //gvAGFinal.Visible = false;

                gvNonAGFinal.DataSource = null;
                gvNonAGFinal.DataBind();
                gvNonAGFinal.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }


        }

        protected void gvNonAGRData_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();


                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    //RepeaterItem item = e.Item;
                    RadioButton rbtnFull = e.Row.FindControl("rbtnFull") as RadioButton;
                    RadioButton rbtnPart = e.Row.FindControl("rbtnPart") as RadioButton;
                    Label lblExtentSelection = e.Row.FindControl("lblExtentSelection") as Label;

                    TextBox txtRSRSubDivExtent = e.Row.FindControl("txtRSRSubDivExtent") as TextBox;
                    TextBox txtAreaunderRequisition = e.Row.FindControl("txtAreaunderRequisition") as TextBox;

                    if (lblExtentSelection.Text.Trim().ToUpper() == "F" || lblExtentSelection.Text.Trim().ToUpper() == "FULL")
                    {
                        rbtnFull.Checked = true;
                        txtAreaunderRequisition.Text = txtRSRSubDivExtent.Text;
                    }
                    else if (lblExtentSelection.Text.Trim().ToUpper() == "P" || lblExtentSelection.Text.Trim().ToUpper() == "PART")
                    {
                        rbtnPart.Checked = true;
                    }

                    //if (lblExtentSelection.Text.Trim().ToUpper() == "FULL")
                    //{
                    //    rbtnFull.Checked = true;
                    //    txtAreaunderRequisition.Text = txtRSRSubDivExtent.Text;
                    //}
                    //else if (lblExtentSelection.Text.Trim().ToUpper() == "PART")
                    //{
                    //    rbtnPart.Checked = true;
                    //}

                    DropDownList ddlLandClassification = e.Row.FindControl("ddlLandClassification") as DropDownList;
                    DropDownList ddlType = e.Row.FindControl("ddlType") as DropDownList;
                    DropDownList ddlSubType = e.Row.FindControl("ddlSubType") as DropDownList;

                    Label lblLandClassificationID = e.Row.FindControl("lblLandClassificationID") as Label;
                    Label lblType = e.Row.FindControl("lblType") as Label;
                    Label lblSubType = e.Row.FindControl("lblSubType") as Label;

                    DataTable dtLand = new DataTable();
                    DataTable dtType = new DataTable();
                    DataTable dtSubType = new DataTable();



                    #region "Classification Of Land  "

                    dtLand = objbal.GetNonAgriClassificationOfLand();
                    ddlLandClassification.Items.Clear();
                    if (dtLand.Rows.Count > 0)
                    {
                        ddlLandClassification.DataSource = dtLand;
                        ddlLandClassification.DataTextField = "Description"; //ID,Description,
                        ddlLandClassification.DataValueField = "Id";
                        ddlLandClassification.DataBind();
                    }
                    ddlLandClassification.Items.Insert(0, new ListItem("Select", ""));
                    if (!string.IsNullOrEmpty(lblLandClassificationID.Text))
                    {
                        ddlLandClassification.ClearSelection();
                        ddlLandClassification.Items.FindByValue(lblLandClassificationID.Text.Trim()).Selected = true;
                    }

                    #endregion

                    #region " Type  "

                    dtType = objbal.GetNonAGType();
                    ddlType.Items.Clear();
                    if (dtType.Rows.Count > 0)
                    {
                        ddlType.DataSource = dtType;
                        ddlType.DataTextField = "TypeName"; //TypeId,TypeName
                        ddlType.DataValueField = "TypeId";
                        ddlType.DataBind();
                    }
                    ddlType.Items.Insert(0, new ListItem("Select", ""));
                    if (!string.IsNullOrEmpty(lblType.Text))
                    {
                        ddlType.ClearSelection();
                        ddlType.Items.FindByText(lblType.Text.Trim()).Selected = true;
                    }
                    #endregion

                    dtSubType = objbal.GetAppendix1AGSubType(ddlType.SelectedItem.Value.Trim());
                    ddlSubType.Items.Clear();
                    if (dtSubType.Rows.Count > 0)
                    {
                        ddlSubType.DataSource = dtSubType;
                        ddlSubType.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                        ddlSubType.DataValueField = "SubTypeId";
                        ddlSubType.DataBind();
                    }
                    ddlSubType.Items.Insert(0, new ListItem("Select", ""));
                    if (!string.IsNullOrEmpty(lblSubType.Text))
                    {
                        ddlSubType.ClearSelection();
                        ddlSubType.Items.FindByText(lblSubType.Text.Trim()).Selected = true;
                    }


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
                    DropDownList ddlType = e.Row.FindControl("ddlTypeF") as DropDownList;
                    DropDownList ddlSubType = e.Row.FindControl("ddlSubTypeF") as DropDownList;

                    DropDownList ddlMandalF = e.Row.FindControl("ddlMandalF") as DropDownList;
                    DropDownList ddlVillageF = e.Row.FindControl("ddlVillageF") as DropDownList;

                    DataTable dtLand = new DataTable();
                    DataTable dtType = new DataTable();
                    DataTable dtSubType = new DataTable();


                    #region "Classification Of Land  "

                    dtLand = objbal.GetNonAgriClassificationOfLand();
                    ddlLandClassificationF.Items.Clear();
                    if (dtLand.Rows.Count > 0)
                    {
                        ddlLandClassificationF.DataSource = dtLand;
                        ddlLandClassificationF.DataTextField = "Description"; //ID,Description,
                        ddlLandClassificationF.DataValueField = "Id";
                        ddlLandClassificationF.DataBind();
                    }
                    ddlLandClassificationF.Items.Insert(0, new ListItem("Select", ""));


                    #endregion

                    #region " Type  "

                    dtType = objbal.GetNonAGType();
                    ddlType.Items.Clear();
                    if (dtType.Rows.Count > 0)
                    {
                        ddlType.DataSource = dtType;
                        ddlType.DataTextField = "TypeName"; //TypeId,TypeName
                        ddlType.DataValueField = "TypeId";
                        ddlType.DataBind();
                    }
                    ddlType.Items.Insert(0, new ListItem("Select", ""));

                    #endregion

                    #region " Sub Type  "

                    //dtSubType = objbal.GetAppendix1AGSubType(ddlType.SelectedItem.Value.Trim());
                    ddlSubType.Items.Clear();
                    ////if (dtSubType.Rows.Count > 0)
                    ////{
                    ////    ddlSubType.DataSource = dtSubType;
                    ////    ddlSubType.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                    ////    ddlSubType.DataValueField = "SubTypeId";
                    ////    ddlSubType.DataBind();
                    ////}
                    ddlSubType.Items.Insert(0, new ListItem("Select", ""));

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
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlType_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DropDownList ddlType = (DropDownList)sender;
                GridViewRow row = (GridViewRow)ddlType.Parent.Parent;
                //Label lblSubType = row.FindControl("lblSubType") as Label;
                DropDownList ddlSubType = row.FindControl("ddlSubType") as DropDownList;
                #region " Sub Type  "
                DataTable dtSubType = new DataTable();
                dtSubType = objbal.GetAppendix1AGSubType(ddlType.SelectedItem.Value.Trim());
                ddlSubType.Items.Clear();
                if (dtSubType.Rows.Count > 0)
                {
                    ddlSubType.DataSource = dtSubType;
                    ddlSubType.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                    ddlSubType.DataValueField = "SubTypeId";
                    ddlSubType.DataBind();
                }
                ddlSubType.Items.Insert(0, new ListItem("Select", ""));

                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }

        //protected void ddlTypeF_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        Appendix1Bal objbal = new Appendix1Bal();
        //        //DropDownList ddlType = (DropDownList)sender;
        //        //GridViewRow row = (GridViewRow)ddlType.Parent.Parent;
        //        //Label lblSubType = row.FindControl("lblSubType") as Label;
        //        DropDownList ddlType = gvNonAGRData.FooterRow.FindControl("ddlTypeF") as DropDownList;
        //        DropDownList ddlSubType = gvNonAGRData.FooterRow.FindControl("ddlSubTypeF") as DropDownList;
        //        #region " Sub Type  "
        //        DataTable dtSubType = new DataTable();
        //        dtSubType = objbal.GetAppendix1AGSubType(ddlType.SelectedItem.Value.Trim());
        //        ddlSubType.Items.Clear();
        //        if (dtSubType.Rows.Count > 0)
        //        {
        //            ddlSubType.DataSource = dtSubType;
        //            ddlSubType.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
        //            ddlSubType.DataValueField = "SubTypeId";
        //            ddlSubType.DataBind();
        //        }
        //        ddlSubType.Items.Insert(0, new ListItem("Select", ""));

        //        #endregion
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        //protected void ddlMandalF_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        DropDownList ddlMandalF = gvNonAGRData.FooterRow.FindControl("ddlMandalF") as DropDownList;
        //        DropDownList ddlVillageF = gvNonAGRData.FooterRow.FindControl("ddlVillageF") as DropDownList;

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
                gvNonAGFinal.DataSource = dt;
                gvNonAGFinal.DataBind();
                //BindAGFinalData();
            }
            catch (Exception ex)
            {

            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Redirect("/APRR/Views/Appendix1ALAONew.aspx");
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
                //Response.Redirect("/APRR/Views/Appendix2.aspx");

                //string url = "/APRR/Views/Appendix2_LAO.aspx?" + QStringEncDecrypt.Encrypt(ddlProjectName.SelectedItem.Value.Trim());
                //Response.Redirect(url, true);
                string url = "/APRR/Views/Appendix2_LAO.aspx?" + QStringEncDecrypt.Encrypt(
                   ddlProjectName.SelectedItem.Value.Trim() + "|" + ddlProjectName.SelectedItem.Text.Trim());
                Response.Redirect(url, true);

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlVillage_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                bool validationflag = false;

                //if (ddlProjectName.SelectedIndex == 0)
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Name of the Project');", true);
                //    ddlProjectName.Focus();
                //    validationflag = true;
                //    return;
                //}
                if (ddlMandal.SelectedIndex == 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select Mandal / Municipality / Municipal Corporation');", true);
                    ddlMandal.Focus();
                    validationflag = true;
                    return;
                }
                if (validationflag == false)
                {
                    BindSavedDetailsNonAG(ddlProjectName.SelectedItem.Value.Trim());

                    //BindNonAgricultureData();
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}