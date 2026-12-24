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
    public partial class Appendix1A_Tah : System.Web.UI.Page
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
                        hdnIsEdit.Value = "0";
                        //btnForward.Visible = false;

                        //divDetails.Visible = false;

                        //hlAppendix1DocView.Visible = false;
                        //hlAppendix1DPR.Visible = false;
                        //hlAppendix1DigitalMap.Visible = false;
                        string DistID = "";
                   
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string ProjectID = string.Empty, Createdbyid = string.Empty;
                     
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                        string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                        if (QueryStringparameters != null)
                        {
                            if (portalUser != null)
                            {
                                hfuserid.Value = portalUser.UserID.ToString();
                                hfrole.Value = portalUser.RoleID.ToString();
                                //ProjectID = portalUser.ProjectID.ToString();
                                //DistID = portalUser.District_ID;
                            }
                            ProjectID = QueryStringparameters[0].Split('=')[1];
                            Createdbyid = QueryStringparameters[1].Split('=')[1];
                            BindProjects();
                            BindDistricts();
                            hfappid.Value = ProjectID.Trim();

                            lblAppID.Text = ProjectID;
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


        private void BindAppendix1ADetails(string ProjectID)
        {
            try
            {

                divDetails.Visible = true;



                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1ADetailsTah(ProjectID.Trim());

                btnSave.Visible = false;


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
                    gvAGFinal.DataSource = dtAGChild ;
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
            string path = ConfigurationManager.AppSettings["Appendix1Docs"] + ddlProjectName.SelectedValue.Trim() + "\\Tah\\" + filetype + "\\";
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
                RequestsBAL rbal = new RequestsBAL();
                Appendix1Dal appendix1 = new Appendix1Dal();

                #region " AG "

                #region " Main "


                if (hdnIsEdit.Value == "0" && gvAGFinal.Rows.Count > 0)
                {
                    int rescount = 0, checkedcount = 0;
                    foreach (GridViewRow row in gvAGFinal.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            CheckBox chkAG = row.Cells[0].FindControl("chkAG") as CheckBox;
                            if (chkAG.Checked == true)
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

                                appendix1.PattadharExtent = lblPattadharExtent.Text.Trim();
                                string ExtentSelection = "";
                                if (lblExtentSelection.Text.Trim().ToUpper()=="FULL")
                                {
                                    ExtentSelection = "F";
                                }
                                else if (lblExtentSelection.Text.Trim().ToUpper() == "PART")
                                {
                                    ExtentSelection = "P";
                                }
                                appendix1.ExtentSelection = ExtentSelection;
                                appendix1.AreaUnderRequisition = lblAreaunderRequisition.Text;
                                appendix1.East = lblEast.Text;
                                appendix1.West = lblWest.Text;
                                appendix1.North = lblNorth.Text;
                                appendix1.South = lblSouth.Text;
                                string Type = "", SubType = "";
                                if (!string.IsNullOrEmpty(lblType.Text))
                                {
                                    Type = lblType.Text.Trim();
                                }
                                //if (!string.IsNullOrEmpty(lblSubType.Text))
                                //{
                                //    SubType = lblSubType.Text.Trim();
                                //}
                                appendix1.Structure_Type = Type.Trim();
                                appendix1.Structure_Sub_Type = SubType.Trim();
                                appendix1.Structure_Count = lblCount.Text;

                                Appendix1Bal objbal = new Appendix1Bal();

                                int result = objbal.UpdateAppendix1ATah(appendix1);

                                if (result > 0)
                                {
                                    rescount = rescount + 1;
                                }
                            }
                        }
                    }
                    if (rescount == checkedcount)
                    {
                        ViewState["ChildAutoID"] = null;
                        divDeatilsEdit.Visible = false;
                        clearControlls();
                        BindAppendix1ADetails(hfappid.Value);
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to LAO','success');", true);
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Saved Un-Successfully');", true);
                    }
                }
                #endregion


                #region " Edit Mode "
                else if (hdnIsEdit.Value == "1")
                {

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

                    appendix1.IDK = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();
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

                    appendix1.PattadharExtent = txtPattadharExtent.Text.Trim();
                    string ExtentSelection = "";
                    if (rbtnFull.Checked)
                    {
                        ExtentSelection = "F";
                    }
                    else if (rbtnPart.Checked)
                    {
                        ExtentSelection = "P";
                    }
                    appendix1.ExtentSelection = ExtentSelection;
                    appendix1.AreaUnderRequisition = txtAreaunderRequisition.Text;
                    appendix1.East = txtEast.Text;
                    appendix1.West = txtWest.Text;
                    appendix1.North = txtNorth.Text;
                    appendix1.South = txtSouth.Text;
                    string Type = "", SubType = "";
                    //if (!string.IsNullOrEmpty(ddlTypeEdit.SelectedValue))
                    //{
                    //    Type = ddlTypeEdit.SelectedItem.Text;
                    //}
                    //if (!string.IsNullOrEmpty(ddlSubTypeEdit.SelectedValue))
                    //{
                    //    SubType = ddlSubTypeEdit.SelectedItem.Text;
                    //}
                    appendix1.Structure_Type = txtTreesCount.Text.Trim();
                    appendix1.Structure_Sub_Type = SubType.Trim();
                    appendix1.Structure_Count = txtCount.Text;

                    Appendix1Bal objbal = new Appendix1Bal();

                    int result = objbal.UpdateAppendix1ATah(appendix1);

                    if (result > 0)
                    {
                        ViewState["ChildAutoID"] = null;
                        clearControlls();
                        BindAppendix1ADetails(hfappid.Value);
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to LAO','success');", true);
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Saved Un-Successfully');", true);
                    }
                }

                #endregion

                #endregion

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
                btnSave.Visible = false;
                divDeatilsEdit.Visible = false;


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

                string url = "/APRR/Views/Appendix1B_Tah.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + hfappid.Value + "&PID=" + ddlProjectName.SelectedValue.ToString());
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
                btnSave.Visible = false;
                ddlSelecrDocName.ClearSelection();
                //btnForward.Visible = false;
                if (chkAG.Checked == true)
                {
                    //BindAppendix1ADetails(ddlProjectName.SelectedItem.Value.Trim());


                    btnSave.Visible = true;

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
                    //ddlMandal.Items.Clear();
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

                    //UsersBAL objbal = new UsersBAL();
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

                //lblExtent.Text = lblExtentSelection.Text;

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
                //DataTable dtSubType = new DataTable();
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
                        docpath = savefile("Docs\\1A\\" +ddlSelecrDocName.SelectedItem.Text, flDoc);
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


        protected void rbtnFull_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                //txtSubDivNo.Text = ""; txtExtent.Text = ""; txtEastB.Text = ""; txtWestB.Text = ""; txtNorthB.Text = ""; txtSouthB.Text = "";

                //gvParty.DataSource = null;
                //gvParty.DataBind();

                //TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                //TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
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
                //divSubDivInterested.Visible = true;
                //txtSubDivNo.Text = ""; txtExtent.Text = ""; txtEastB.Text = ""; txtWestB.Text = ""; txtNorthB.Text = ""; txtSouthB.Text = "";

                //gvParty.DataSource = null;
                //gvParty.DataBind();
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


    }
}