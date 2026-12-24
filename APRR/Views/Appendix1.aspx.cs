using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Appendix1 : System.Web.UI.Page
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

                        //if (Request.QueryString["?enc"] != "")
                        //{

                        //    Session["Apptype"] = "Old";
                        //    string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        //    string appno = QStringEncDecrypt.Decrypt(encryptedqstring);
                        //    string[] QueryStringparameters = appno.Split(new char[] { '&' });

                        //    if (QueryStringparameters != null)
                        //    {
                        //        appno = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                        //        hfappno.Value = appno;

                        //    }
                        //    else
                        //    {
                        //        Session["Apptype"] = "New";
                        //        hfappno.Value = "";
                        //    }
                        //}
                        //else
                        //{
                        //    Session["Apptype"] = "New";
                        //    hfappno.Value = "";

                        //}

                        //if (Session["Appno"]!=null)
                        //{
                        //    hfappno.Value = Session["Appno"].ToString();
                        //}
                        //else
                        //{
                        //    hfappno.Value = "";
                        //}

                        #region " Check Submission Flag "
                        Appendix1Bal objbal = new Appendix1Bal();
                        DataTable dtDetails = new DataTable();
                        if (hfappno.Value != "")
                        {
                            dtDetails = objbal.GetAppendixDetailsSubmissionFlag(hfappno.Value);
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
                        }

                        #endregion

                        //   BindAgricultureData();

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

                dtDist = objbal.GetProjects(hfuserid.Value.Trim());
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

                //dtNonAGData.Columns.AddRange(new DataColumn[20] { new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                //            new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"), new DataColumn("ClasificationLand"),
                //            new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"),
                //            new DataColumn("Father_HusbandName"),
                //            new DataColumn("PattadharExtent"), new DataColumn("ExtentSelection"),new DataColumn("AreaUnderRequisition"),
                //            new DataColumn("East"), new DataColumn("West"),new DataColumn("North"),new DataColumn("South")
                //            ,new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count"),
                //        new DataColumn("Mobile_Number")}); //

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
                    ddlProjectName.ClearSelection();
                    ddlProjectName.Items.FindByValue(hfuserid.Value).Selected = true;
                    ddlProjectName.Enabled = false;
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DistrictID"].ToString()))
                    {
                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(dtAG.Rows[0]["DistrictID"].ToString().Trim()).Selected = true;
                        ddlDistrict.Enabled = false;
                        Session["DistID"] = ddlDistrict.SelectedItem.Value.Trim();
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
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DigitalMap_FilePath"].ToString()))
                    {
                        hlAppendix1DigitalMap.Visible = true;
                        txtDigitalmapFilepath1.Value = dtAG.Rows[0]["DigitalMap_FilePath"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtAG.Rows[0]["DigitalMap_FilePath"].ToString().Trim());

                        hlAppendix1DigitalMap.NavigateUrl = url1;
                    }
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
                    gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
                }


                txtAGLandArea.Text = TotAreaUnderRequisition.ToString();

            }
            catch (Exception)
            {

                throw;
            }
        }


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

                throw;
            }
        }



        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["Appendix1Docs"] + ddlProjectName.SelectedValue.Trim() + "\\" + filetype + "\\";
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

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                //ots.DformFilepath = savefile("D-Form", fileuploaddform);
                System.Threading.Thread.Sleep(5000);
                Appendix1Dal appendix1 = new Appendix1Dal();
                if (hfappno.Value == "")
                {
                    appendix1.Project_Id = "";
                }
                else
                {
                    appendix1.Project_Id = hfappno.Value;
                }
                appendix1.Project_Name = ddlProjectName.SelectedItem.Text.Trim();
                appendix1.DistrictID = ddlDistrict.SelectedValue.Trim();
                appendix1.MandalID = ddlMandal.SelectedValue.Trim();
                appendix1.VillageID = ddlVillage.SelectedValue.Trim();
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
                    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)');", true);
                    return;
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
                    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Detailed Project Report (DRP)');", true);
                    return;
                }
                if (flDigitalmap.HasFile)
                {
                    appendix1.DigitalMap_FilePath = savefile("Agriculture", flDigitalmap);
                }
                else if (!string.IsNullOrEmpty(txtDigitalmapFilepath1.Value))
                {
                    appendix1.DigitalMap_FilePath = txtDigitalmapFilepath1.Value;
                }
                else
                {
                    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Please Select Upload Digital Map of Combined Sketch');", true);
                    return;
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
                            new DataColumn("Webland_Flag")
                        }); //

                        //  [Structure_Type] [varchar](50) NULL,
                        //[Structure_Sub_Type] [varchar](50) NULL,
                        //[Structure_Count] [int] NULL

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

                            //new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"), new DataColumn("Structure_Count")
                        }
                    }
                }
                appendix1.Agri_Type = dtAGData;

                #endregion






                appendix1.Create_By = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable result = objbal.SaveAppendix1AGDetails(appendix1);
                if (result.Rows.Count > 0)
                {
                    Session["DistID"] = ddlDistrict.SelectedItem.Value.Trim();
                    clearControlls();
                    Session["Apptype"] = "O";
                    Session["AppNo"] = result.Rows[0][0].ToString();
                    //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Saved Successfully');", true);

                    //Response.Redirect("/APRR/Views/Appendix1NonAgriculture.aspx");



                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //        title: 'Saved!',
                    //        text: 'Saved Successfully',
                    //        icon: 'success'

                    //    }).then((value) => {
                    //        window.location ='/APRR/Views/Appendix1NonAgriculture.aspx';
                    //    });", true);

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Saved!',
                            text: 'Saved Successfully',
                            icon: 'success'
            
                        }).then((value) => {
                            window.location ='/APRR/Views/Appendix1.aspx';
                        });", true);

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
                txtAGLandArea.Text = "";
                txtAGReason.Text = "";
                //txtNonAGLandArea.Text = "";
                //txtNonAGReason.Text = "";
                ViewState["AGbody"] = null;
                //ViewState["NonAGFinal"] = null;

                gvAGFinal.DataSource = null;
                gvAGFinal.DataBind();
                gvAGFinal.Visible = false;

                //gvNonAGFinal.DataSource = null;
                //gvNonAGFinal.DataBind();
                //gvNonAGFinal.Visible = false;
            }
            catch (Exception)
            {

                throw;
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
                            ls.pLand_Classification, ls.pLand_Classification,  ls.pKhata_Number, ls.AadharNo, ls.pPattadar_Name, ls.pPattadar_Father_Name, "",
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
                        for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                        {

                            if (dt.Rows[intdex]["AadharNo"].ToString().Trim().ToUpper() == txtAadharNo.Text.Trim().ToUpper()
                               && dt.Rows[intdex]["RSR_SubDivision"].ToString().Trim().ToUpper() == txtRSRSubDivision.Text.Trim().ToUpper()
                               && dt.Rows[intdex]["VillageID"].ToString().Trim().ToUpper() == ddlVillageF.SelectedValue.Trim().ToUpper()
                              )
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
                                edr["Structure_Type"], edr["Structure_Sub_Type"], edr["Structure_Count"],edr["Webland_Flag"]
                                );
                        }

                        //edt.Rows.Add(txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                        //    ddlLandClassification.Text, ddlLandClassification.Text,
                        //    ddlLandType.Text, ddlLandType.Text,
                        //    txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                        //    txtPattadharExtent.Text, FullPart.Trim(), areaUnderAcquisition,
                        //    txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                        //    ddlDistrict.SelectedItem.Value, ddlMandalGrd.SelectedItem.Value, ddlVillageGrd.SelectedItem.Value,
                        //    ddlMandalGrd.SelectedItem.Text, ddlVillageGrd.SelectedItem.Text,
                        //    ddlType.SelectedItem.Text, ddlSubType.SelectedItem.Text, txtCount.Text

                        //    );

                        string Type = "", SubType = "";
                        //if (!string.IsNullOrEmpty(ddlTypeF.SelectedValue))
                        //{
                        //    Type = ddlTypeF.SelectedItem.Text;
                        //}
                        //if (!string.IsNullOrEmpty(ddlSubTypeF.SelectedValue))
                        //{
                        //    SubType = ddlSubTypeF.SelectedItem.Text;
                        //}

                        edt.Rows.Add(txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                        ddlLandClassificationF.SelectedItem.Text, ddlLandClassificationF.SelectedItem.Text,
                        ddlLandTypeF.SelectedItem.Text, ddlLandTypeF.SelectedItem.Text,
                        txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                        txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                        txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                        ddlDistrict.SelectedItem.Value, ddlMandalF.SelectedItem.Value,
                        ddlVillageF.SelectedItem.Value, ddlMandalF.SelectedItem.Text, ddlVillageF.SelectedItem.Text,
                        txtTreesCount.Text, SubType, txtCount.Text,"N"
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
                    new DataColumn("Structure_Count"),new DataColumn("Webland_Flag")
                    }); //
                    string Type = "", SubType = "";
                    //if (!string.IsNullOrEmpty(ddlTypeF.SelectedValue))
                    //{
                    //    Type = ddlTypeF.SelectedItem.Text;
                    //}
                    //if (!string.IsNullOrEmpty(ddlSubTypeF.SelectedValue))
                    //{
                    //    SubType = ddlSubTypeF.SelectedItem.Text;
                    //}

                    dtAGFooter.Rows.Add(txtRSRSurveyNo.Text, txtRSRExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                    ddlLandClassificationF.SelectedItem.Text, ddlLandClassificationF.SelectedItem.Text,
                    ddlLandTypeF.SelectedItem.Text, ddlLandTypeF.SelectedItem.Text,
                    txtKhathaNo.Text, txtAadharNo.Text, txtPattadharName.Text, txtFatherName.Text,
                    txtPattadharExtent.Text, FullPart.Trim(), txtAreaunderRequisition.Text,
                    txtEast.Text, txtWest.Text, txtNorth.Text, txtSouth.Text, txtPhoneNo.Text,
                    ddlDistrict.SelectedItem.Value, ddlMandalF.SelectedItem.Value, ddlVillageF.SelectedItem.Value,
                    ddlMandalF.SelectedItem.Text, ddlVillageF.SelectedItem.Text,
                    txtTreesCount.Text, SubType, txtCount.Text,"N"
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
                    bool isValidnumber = aadharcard.validateVerhoeff(txtAadharNo.Text.Trim());
                    if (isValidnumber==false)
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

                    if (firstcharofProjectName[0].ToString().Trim()=="0")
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
                            //    //dt.Rows[intdex]["AadharNo"].ToString().Trim().ToUpper() == txtAadharNo.Text.Trim().ToUpper() &&
                            //    if (
                            //    dt.Rows[intdex]["RSR_SubDivision"].ToString().Trim().ToUpper() == txtRSRSubDivision.Text.Trim().ToUpper()
                            //   && dt.Rows[intdex]["VillageID"].ToString().Trim().ToUpper() == ddlVillageGrd.SelectedValue.Trim().ToUpper()
                            //  )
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
                                    chkcode = true;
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
                                    edr["Structure_Type"], edr["Structure_Sub_Type"], edr["Structure_Count"],edr["Webland_Flag"]
                                    );
                            }
                            string Type = "", SubType = "";
                            //if (!string.IsNullOrEmpty(ddlType.SelectedValue))
                            //{
                            //    Type = ddlType.SelectedItem.Text;
                            //}
                            //if (!string.IsNullOrEmpty(ddlSubType.SelectedValue))
                            //{
                            //    SubType = ddlSubType.SelectedItem.Text;
                            //}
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
                            txtTreesCount.Text, SubType, txtCount.Text,"Y"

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
                        //if (!string.IsNullOrEmpty(ddlType.SelectedValue))
                        //{
                        //    Type = ddlType.SelectedItem.Text;
                        //}
                        //if (!string.IsNullOrEmpty(ddlSubType.SelectedValue))
                        //{
                        //    SubType = ddlSubType.SelectedItem.Text;
                        //}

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
                                   txtTreesCount.Text, SubType, txtCount.Text,"Y"
                                   );

                        ViewState["AGbody"] = dtAGbody;
                        gvAGFinal.DataSource = dtAGbody;
                        gvAGFinal.DataBind();


                    }
                    //}
                    //else
                    //{

                    //    ScriptManager.RegisterStartupScript(this, this.GetType(), "Script", "alert('A Record already exists with the given aadhar number');", true);  //aadhar Validation   
                    //}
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
                    // GridViewRow item = (sender as Button).NamingContainer as GridViewRow;
                    // TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                    //DropDownList ddlType = e.Row.FindControl("ddlType") as DropDownList;
                    //DropDownList ddlSubType = e.Row.FindControl("ddlSubType") as DropDownList;
                    //Label lblType = e.Row.FindControl("lblType") as Label;
                    //Label lblSubType = e.Row.FindControl("lblSubType") as Label;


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

                    //ddlLandClassification.Items.Clear();
                    //ListItem li = new ListItem();
                    //li.Value = lblLandClassificationID.Text;
                    //li.Text = lblLandClassificationID.Text;
                    //ddlLandClassification.Items.Add(li);
                    //ddlLandClassification.Items.FindByValue(lblLandClassificationID.Text.Trim()).Selected = true;
                    //ddlLandClassification.Items.Insert(0, new ListItem("Select", ""));


                    #endregion

                    #region " Land Type "

                    ddlLandType.Text = lblLandTypeID.Text.Trim();

                    //ddlLandType.Items.Clear();
                    //ListItem lli = new ListItem();
                    //lli.Value = lblLandTypeID.Text.Trim();
                    //lli.Text = lblLandTypeID.Text.Trim();
                    //ddlLandType.Items.Add(lli);
                    //ddlLandType.Items.FindByValue(lblLandTypeID.Text.Trim()).Selected = true;
                    //ddlLandType.Items.Insert(0, new ListItem("Select", ""));


                    #endregion

                    DataTable dtType = new DataTable();
                    DataTable dtSubType = new DataTable();
                    #region " Type  "

                    //dtType = objbal.GetNonAGType();
                    //ddlType.Items.Clear();
                    //if (dtType.Rows.Count > 0)
                    //{
                    //    ddlType.DataSource = dtType;
                    //    ddlType.DataTextField = "TypeName"; //TypeId,TypeName
                    //    ddlType.DataValueField = "TypeId";
                    //    ddlType.DataBind();
                    //}
                    //ddlType.Items.Insert(0, new ListItem("Select", ""));
                    //if (!string.IsNullOrEmpty(lblType.Text))
                    //{
                    //    ddlType.ClearSelection();
                    //    ddlType.Items.FindByText(lblType.Text.Trim()).Selected = true;
                    //}
                    #endregion

                    #region " Sub Type "
                    //dtSubType = objbal.GetAppendix1AGSubType(ddlType.SelectedItem.Value.Trim());
                    //ddlSubType.Items.Clear();
                    //if (dtSubType.Rows.Count > 0)
                    //{
                    //    ddlSubType.DataSource = dtSubType;
                    //    ddlSubType.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                    //    ddlSubType.DataValueField = "SubTypeId";
                    //    ddlSubType.DataBind();
                    //}
                    //ddlSubType.Items.Insert(0, new ListItem("Select", ""));
                    //if (!string.IsNullOrEmpty(lblSubType.Text))
                    //{
                    //    ddlSubType.ClearSelection();
                    //    ddlSubType.Items.FindByText(lblSubType.Text.Trim()).Selected = true;
                    //}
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

                    DataTable dtType = new DataTable();
                    DataTable dtSubType = new DataTable();
                    #region " Type  "

                    //dtType = objbal.GetNonAGType();
                    //ddlType.Items.Clear();
                    //if (dtType.Rows.Count > 0)
                    //{
                    //    ddlType.DataSource = dtType;
                    //    ddlType.DataTextField = "TypeName"; //TypeId,TypeName
                    //    ddlType.DataValueField = "TypeId";
                    //    ddlType.DataBind();
                    //}
                    //ddlType.Items.Insert(0, new ListItem("Select", ""));

                    #endregion

                    #region " Sub Type  "

                    //dtSubType = objbal.GetAppendix1AGSubType(ddlType.SelectedItem.Value.Trim());
                    //ddlSubType.Items.Clear();
                    ////if (dtSubType.Rows.Count > 0)
                    ////{
                    ////    ddlSubType.DataSource = dtSubType;
                    ////    ddlSubType.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                    ////    ddlSubType.DataValueField = "SubTypeId";
                    ////    ddlSubType.DataBind();
                    ////}
                    //ddlSubType.Items.Insert(0, new ListItem("Select", ""));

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

        protected void ddlTypeF_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                //DropDownList ddlType = (DropDownList)sender;
                //GridViewRow row = (GridViewRow)ddlType.Parent.Parent;
                //Label lblSubType = row.FindControl("lblSubType") as Label;
                DropDownList ddlType = gvAGData.FooterRow.FindControl("ddlTypeF") as DropDownList;
                DropDownList ddlSubType = gvAGData.FooterRow.FindControl("ddlSubTypeF") as DropDownList;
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



        #endregion

        protected void btngetdetails_Click(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue.ToString() != "" && ddlMandal.SelectedValue.ToString() != "" && ddlVillage.SelectedValue.ToString() != "" && ddlRSRSurveyNo.SelectedValue.ToString() != "00")
            {
                divdetails.Visible = true;
                BindAgricultureData();
            }
        }



        protected void btnNextNew_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlDistrict.SelectedIndex == 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please select District');", true);
                    ddlDistrict.Focus();
                    //validationflag = true;
                    return;
                }
                else
                {
                    Session["DistID"] = ddlDistrict.SelectedItem.Value.Trim();
                    Response.Redirect("/APRR/Views/Appendix1NonAgriculture.aspx");
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }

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
                        if (Convert.ToDecimal(txtPattadharExtent.Text)<Convert.ToDecimal(txtAreaunderRequisition.Text))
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

        
    }
}




