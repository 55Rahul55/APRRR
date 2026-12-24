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
    public partial class Appendi1B_DTah : System.Web.UI.Page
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

                        //btnForward.Visible = false;

                        //divDetails.Visible = false;

                        //hlAppendix1DocView.Visible = false;
                        //hlAppendix1DPR.Visible = false;
                        //hlAppendix1DigitalMap.Visible = false;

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
                        BindSavedDetailsNonAG(ddlProjectName.SelectedItem.Value.Trim());

                        //BindNonAgricultureData();

                        BindDocType();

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


        public void BindMandal()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                ddlMandalNew.Items.Clear();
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
                ddlMandalNew.Items.Insert(0, new ListItem("Select", ""));
                // ddlmandal.Items.Insert(0, new ListItem("ALL", "00"));
            }
            catch (Exception ex)
            {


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
                dsAG = objbal.GetAppendix1BDetailsDTah(ProjectID.Trim());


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
                    

                }
                if (dtAGChild.Rows.Count > 0)
                {
                    //DataTable dtresult = new DataTable();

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


        public void BindDocType()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlSelecrDocName.Items.Clear();
                dtDist = objbal.GetDocTypeNonAG();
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


        #region " Non Agriculture "

       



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
                    //Label lblIsEdited = e.Row.FindControl("lblIsEdited") as Label;
                    Label lblFlag = e.Row.FindControl("lblFlag") as Label;

                    if (lblExtentSelection.Text.Trim().ToUpper() == "F")
                    {
                        lblExtentSelection.Text = "Full";
                    }
                    else if (lblExtentSelection.Text.Trim().ToUpper() == "P")
                    {
                        lblExtentSelection.Text = "Part";
                    }

                    //foreach (TableCell cell in e.Row.Cells)
                    //{
                    //    if (lblFlag.Text.Trim().ToUpper() == "Y")
                    //    {
                    //        cell.BackColor = System.Drawing.Color.LightGreen;
                    //    }
                    //}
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
            string path = ConfigurationManager.AppSettings["Appendix1Docs"] + ddlProjectName.SelectedValue.Trim() + "\\DTah\\" + filetype + "\\";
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
                appendix1.MandalID = "";// ddlMandal.SelectedValue.Trim();
                appendix1.VillageID = "";// ddlVillage.SelectedValue.Trim();
                appendix1.HabitationID = "";// ddlHabitation.SelectedValue.Trim();
                appendix1.RSR_SurveyNo = "";
                appendix1.RSR_Sub_Division = "";



                #region " Non AG "

                DataTable dtNonAGData = new DataTable();
                dtNonAGData.Columns.AddRange(new DataColumn[47] { new DataColumn("App1_NonAgriChildID"),new DataColumn("RSR_SurveyNo"),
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
                            new DataColumn("Survey_Map_FilePath"),new DataColumn("Edit_Flag"),
                            new DataColumn("PattadarPassBookID"),new DataColumn("PattadarPassBook_FilePath"),
                            new DataColumn("OneBID"),new DataColumn("OneB_FilePath"),
                            new DataColumn("AdangalID"),new DataColumn("Adangal_FilePath"),
                            new DataColumn("DFormPattaID"),new DataColumn("DFormPatta_FilePath"),
                            new DataColumn("ECID"),new DataColumn("EC_FilePath"),
                            new DataColumn("RegistrationDocumentID"),new DataColumn("RegistrationDocument_FilePath"),
                            new DataColumn("LinkDocumentID"),new DataColumn("LinkDocument_FilePath"),
                            new DataColumn("WillID"),new DataColumn("Will_FilePath"),
                            new DataColumn("FamilyMemberCertificateID"),new DataColumn("FamilyMemberCertificate_FilePath")
                        }); //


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


                lblChildAutoID.Text = ViewState["ChildAutoID"].ToString();

                dtNonAGData.Rows.Add(lblChildAutoID.Text.Trim(),
                              txtRSRSurveyNo.Text.Trim(), txtRSRExtent.Text.Trim(), txtRSRSubDivisionNew.Text.Trim(),
                              txtRSRSubDivExtent.Text.Trim(), ddlLandClassification.SelectedItem.Text.Trim(), txtKhathaNo.Text.Trim(),
                              txtAadharNo.Text.Trim(), txtPattadharName.Text.Trim(), txtFatherName.Text.Trim(),
                              txtPattadharExtent.Text.Trim(), ExtentSelection, txtAreaunderRequisition.Text.Trim(),
                              txtEast.Text.Trim(), txtWest.Text.Trim(), txtNorth.Text.Trim(), txtSouth.Text.Trim(),
                              ddlTypeEdit.SelectedItem.Text.Trim(), ddlSubTypeEdit.SelectedItem.Text.Trim(), txtCount.Text.Trim(),
                              txtPhoneNo.Text.Trim(), ddlDistrict.SelectedValue.Trim(),
                              ddlMandalNew.SelectedItem.Value.Trim(), ddlVillageNew.SelectedValue.Trim(), txtTPNo.Text.Trim(),
                              SupportingDocFilpath, LAOProceedingsFilpath, SurveyMapFilpath, EditFalg,

                              PattadarPassBookID, PattadarPassBook_FilePath,
                              OneBID, OneB_FilePath, AdangalID, Adangal_FilePath,
                              DFormPattaID, DFormPatta_FilePath, ECID, EC_FilePath,
                              RegistrationDocumentID, RegistrationDocument_FilePath,
                              LinkDocumentID, LinkDocument_FilePath, WillID, Will_FilePath,
                              FamilyMemberCertificateID, FamilyMemberCertificate_FilePath
                              );



                appendix1.NonAgri_LAO_Type = dtNonAGData;

                appendix1.Area_NonAgri_Land = "";// txtNonAGLandArea.Text;
                appendix1.Reason_NonAgri = "";//txtNonAGReason.Text;

                appendix1.Accurate_Extent_Filepath = "";//txtCombinedFilepath.Text;
                appendix1.DPR_Filepath = "";//txtDPRFilepath.Text;
                appendix1.DigitalMap_FilePath = "";//txtDigitalmapFilepath.Text;



                #endregion


                appendix1.Create_By = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();
                int result = 0;
                //if (lblFlagEdit.Text.Trim().ToUpper() == "Y")
                //{
                //    result = objbal.UpdateAppendix1NAGComp(appendix1);
                //}
                //else
                //{
                result = objbal.SaveAppendix1BNonAGComp(appendix1);
                //}
                if (result > 0)
                {
                    //clearControlls();
                    ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Saved Successfully');", true);

                    Response.Redirect("Appendix1B_CO.aspx");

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


        //[App1_NonAgriChildID]  [int] NULL,
        //[RSR_SurveyNo] [nvarchar](500) NULL,
        //[RSR_TotalExtent]  [decimal](18, 4) NULL,
        //[RSR_SubDivision] [nvarchar](500) NULL,
        //[RSR_SubDivisionExtent] [decimal](18, 4) NULL,
        //[ClasificationLand] [nvarchar](500) NULL,
        //[KhataNo] [nvarchar](100) NULL,
        //[AadharNo] [varchar](50) NULL,
        //[NameOfPattadhar]  [nvarchar](500) NULL,
        //[Father_HusbandName] [nvarchar](500) NULL,
        //[PattadharExtent]  [decimal](18, 4) NULL,
        //[ExtentSelection] [char](1) NOT NULL,
        //[AreaUnderRequisition] [varchar](100) NULL,
        //[East]  [varchar](100) NULL,
        //[West]  [varchar](100) NULL,
        //[North]  [varchar](100) NULL,
        //[South] [varchar](100) NULL,
        //[Structure_Type]  [varchar](50) NULL,
        //[Structure_Sub_Type] [varchar](50) NULL,
        //[Structure_Count]  [int] NULL,
        //[Mobile_Number]  [varchar](50) NULL,
        //[DistID]  [int] NULL,
        //[MandalID]  [int] NULL,
        //[VillageID]  [int] NULL,
        //[TPNo] [varchar](30) NULL,
        //[SupportingDocument_FilePath]  [nvarchar](max) NULL,
        //[LAO_Proceedings_FilePath]  [nvarchar](max) NULL,
        //[Survey_Map_FilePath] [nvarchar](max) NULL,
        //[Edit_Flag] [char](1) NULL,
        //[PattadarPassBookID]  [int] NULL,
        //[PattadarPassBook_FilePath]  [nvarchar](max) NULL,
        //[OneBID]  [int] NULL,
        //[OneB_FilePath]  [nvarchar](max) NULL,
        //[AdangalID]  [int] NULL,
        //[Adangal_FilePath]  [nvarchar](max) NULL,
        //[DFormPattaID]  [int] NULL,
        //[DFormPatta_FilePath] [nvarchar](max) NULL,
        //[ECID] [int] NULL,
        //[EC_FilePath] [nvarchar](max) NULL,
        //[RegistrationDocumentID]  [int] NULL,
        //[RegistrationDocument_FilePath] [nvarchar](max) NULL,
        //[LinkDocumentID] [int] NULL,
        //[LinkDocument_FilePath]  [nvarchar](max) NULL,
        //[WillID] [int] NULL,
        //[Will_FilePath] [nvarchar](max) NULL,
        //[FamilyMemberCertificateID] [int] NULL,
        //[FamilyMemberCertificate_FilePath] [nvarchar](max) NULL






        public void clearControlls()
        {
            try
            {
                //txtAGLandArea.Text = "";
                //txtAGReason.Text = "";
                //txtNonAGLandArea.Text = "";
                //txtNonAGReason.Text = "";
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
                dtSubType = objbal.GetAppendix1AGSubType(ddlTypeEdit.SelectedItem.Value.Trim());
                ddlSubTypeEdit.Items.Clear();
                if (dtSubType.Rows.Count > 0)
                {
                    ddlSubTypeEdit.DataSource = dtSubType;
                    ddlSubTypeEdit.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                    ddlSubTypeEdit.DataValueField = "SubTypeId";
                    ddlSubTypeEdit.DataBind();
                }
                ddlSubTypeEdit.Items.Insert(0, new ListItem("Select", ""));

                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }


        public void BindType()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();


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
                Response.Redirect("/APRR/Views/Appendix1A_CO.aspx");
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
                string url = "/APRR/Views/Appendix2_CO.aspx?" + QStringEncDecrypt.Encrypt(
                    ddlProjectName.SelectedItem.Value.Trim() + "|" + ddlProjectName.SelectedItem.Text.Trim());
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
                //btnForward.Visible = false;

                if (chkAG.Checked == true)
                {
                    //BindAppendix1ADetails(ddlProjectName.SelectedItem.Value.Trim());

                    divDeatilsEdit.Visible = true;

                    divDocs.Visible = true;

                    Label lblChildAutoID = (Label)item.FindControl("lblChildAutoID");
                    ViewState["ChildAutoID"] = lblChildAutoID.Text;
                    foreach (GridViewRow row in gvNonAGFinal.Rows)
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
                    Label lblTPNo = (Label)item.FindControl("lblTPNo");

                    Label lblKhathaNo = (Label)item.FindControl("lblKhathaNo");
                    Label lblAadharNo = (Label)item.FindControl("lblAadharNo");
                    Label lblPattadharName = (Label)item.FindControl("lblPattadharName");
                    Label lblFatherName = (Label)item.FindControl("lblFatherName");
                    Label lblPhoneNo = (Label)item.FindControl("lblPhoneNo");
                    Label lblPattadharExtent = (Label)item.FindControl("lblPattadharExtent");

                    Label lblExtentSelection = (Label)item.FindControl("lblExtentSelection");


                    string FullPart = "";


                    Label lblAreaunderRequisition = (Label)item.FindControl("lblAreaunderRequisition");
                    Label lblEast = (Label)item.FindControl("lblEast");
                    Label lblWest = (Label)item.FindControl("lblWest");
                    Label lblNorth = (Label)item.FindControl("lblNorth");
                    Label lblSouth = (Label)item.FindControl("lblSouth");

                    Label lblType = (Label)item.FindControl("lblType");
                    Label lblSubType = (Label)item.FindControl("lblSubType");
                    Label lblCount = (Label)item.FindControl("lblCount");


                    lblChildAutoID.Text = lblChildAutoID.Text;
                    ViewState["ChildAutoID"] = lblChildAutoID.Text;
                    lblIsEdited.Text = lblIsEdited.Text;

                    ddlMandalNew.ClearSelection();
                    ddlMandalNew.Items.FindByValue(lblMandalID.Text.Trim()).Selected = true;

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

                    ddlVillageNew.ClearSelection();
                    ddlVillageNew.Items.FindByValue(lblVillageID.Text.Trim()).Selected = true;

                    txtRSRSurveyNo.Text = lblRSRSurveyNo.Text;
                    txtRSRExtent.Text = lblRSRExtent.Text;

                    txtRSRSubDivisionNew.Text = lblRSRSubDivision.Text;
                    txtRSRSubDivExtent.Text = lblRSRSubDivExtent.Text;

                    Appendix1Bal objbal1 = new Appendix1Bal();

                    #region "Classification Of Land  "
                    DataTable dtLand = new DataTable();
                    dtLand = objbal1.GetNonAGClassificationOfLand();
                    ddlLandClassification.Items.Clear();
                    if (dtLand.Rows.Count > 0)
                    {
                        ddlLandClassification.DataSource = dtLand;
                        ddlLandClassification.DataTextField = "Description"; //ID,Description,
                        ddlLandClassification.DataValueField = "ID";
                        ddlLandClassification.DataBind();
                    }
                    ddlLandClassification.Items.Insert(0, new ListItem("Select", ""));
                    if (!string.IsNullOrEmpty(lblLandClassificationID.Text))
                    {
                        ddlLandClassification.ClearSelection();
                        ddlLandClassification.Items.FindByValue(lblLandClassificationID.Text.Trim()).Selected = true;
                    }

                    #endregion

                    txtTPNo.Text = lblTPNo.Text;


                    txtKhathaNo.Text = lblKhathaNo.Text;
                    txtAadharNo.Text = lblAadharNo.Text;
                    txtPattadharName.Text = lblPattadharName.Text;
                    txtFatherName.Text = lblFatherName.Text;
                    txtPhoneNo.Text = lblPhoneNo.Text;
                    txtPattadharExtent.Text = lblPattadharExtent.Text;

                    if (!string.IsNullOrEmpty(lblExtentSelection.Text) && lblExtentSelection.Text.Trim().ToUpper() == "FULL")
                    {
                        rbtnFull.Checked = true;
                    }
                    else
                    {
                        rbtnPart.Checked = true;
                    }

                    txtAreaunderRequisition.Text = lblAreaunderRequisition.Text;
                    txtEast.Text = lblEast.Text;
                    txtWest.Text = lblWest.Text;
                    txtNorth.Text = lblNorth.Text;
                    txtSouth.Text = lblSouth.Text;

                    DataTable dtType = new DataTable();
                    dtType = objbal1.GetNonAGType();
                    ddlTypeEdit.Items.Clear();
                    if (dtType.Rows.Count > 0)
                    {
                        ddlTypeEdit.DataSource = dtType;
                        ddlTypeEdit.DataTextField = "TypeName"; //TypeId,TypeName
                        ddlTypeEdit.DataValueField = "TypeId";
                        ddlTypeEdit.DataBind();
                    }
                    ddlTypeEdit.Items.Insert(0, new ListItem("Select", ""));

                    if (!string.IsNullOrEmpty(lblType.Text))
                    {
                        ddlTypeEdit.ClearSelection();
                        ddlTypeEdit.Items.FindByText(lblType.Text.Trim()).Selected = true;
                    }

                    DataTable dtSubType = new DataTable();
                    dtSubType = objbal1.GetAppendix1AGSubType(ddlTypeEdit.SelectedItem.Value.Trim());
                    ddlSubTypeEdit.Items.Clear();
                    if (dtSubType.Rows.Count > 0)
                    {
                        ddlSubTypeEdit.DataSource = dtSubType;
                        ddlSubTypeEdit.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                        ddlSubTypeEdit.DataValueField = "SubTypeId";
                        ddlSubTypeEdit.DataBind();
                    }
                    ddlSubTypeEdit.Items.Insert(0, new ListItem("Select", ""));
                    if (!string.IsNullOrEmpty(lblSubType.Text))
                    {
                        ddlSubTypeEdit.ClearSelection();
                        ddlSubTypeEdit.Items.FindByText(lblSubType.Text.Trim()).Selected = true;
                    }

                    txtCount.Text = lblCount.Text;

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
                            docpath = savefile("Docs\\1B\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
                        }

                        dt.Rows.Add(ddlSelecrDocName.SelectedValue, ddlSelecrDocName.SelectedItem.Text, docpath);
                        ViewState["Docs"] = dt;
                        BindDocsGridView();
                    }
                }
                else
                {
                    string docpath = "";
                    if (flDoc.HasFile)
                    {
                        docpath = savefile(ddlSelecrDocName.SelectedItem.Text, flDoc);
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
    }
}