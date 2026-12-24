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
    public partial class DeterminationofMV : System.Web.UI.Page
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
                        divAM.Visible = false;
                        lblEdit.Text = "";
                        divdetails.Visible = false;
                        divMV.Visible = false;
                        divGroup.Visible = false;
                        lstLandPacel.Visible = false;
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string ProjectID = "", DistID = "";

                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "", MVBy = "", LandParcelSuveyNo = "",
                            LandType = "", PageFrom = "";
                        Appendix1Bal objbal = new Appendix1Bal();

                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            //DistID = portalUser.District_ID;
                        }
                        BindProjects();
                        //BindDistricts();

                        

                        //ddlDistrict.ClearSelection();
                        //ddlDistrict.Items.FindByValue(DistID).Selected = true;
                        //ddlDistrict.Enabled = false;

                        txtLandParcel.Visible = false;
                        //ddlLandParcel.Visible = false;
                        //lstLandPacel.Visible = false;

                        if (Request != null && Request.QueryString["?enc"] != null)
                        {
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                            string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                            if (QueryStringparameters != null)
                            {
                                string[] ary = QueryStringparameters[0].Split('|');

                                //if (Session["MV"] != null)
                                //{
                                //    string[] ary = Session["MV"].ToString().Split('|');
                                if (ary.Length > 0)
                                {
                                    //DistID = portalUser.District_ID;
                                    ProjectID = ary[0];
                                    //hdnProjectID.Value = ProjectID;
                                    RequisitionNo = ary[1];
                                    PNID = ary[2];
                                    DDID = ary[3];
                                    MVBy = ary[4];
                                    LandParcelSuveyNo = ary[5];
                                    LandType = ary[6];
                                    PageFrom = ary[7];
                                    ViewState["PageFrom"] = ary[7];
                                }

                                

                                #region " Projects "
                                DataTable dtProjects = new DataTable();
                                ddlProjectName.Items.Clear();
                                if (portalUser != null)
                                {
                                    dtProjects = objbal.GetProjectsAward(hfuserid.Value.Trim(), DistID.Trim());
                                    if (dtProjects.Rows.Count > 0)
                                    {
                                        ddlProjectName.DataSource = dtProjects;
                                        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                                        ddlProjectName.DataValueField = "ProjectID";
                                        ddlProjectName.DataBind();
                                    }
                                }
                                ddlProjectName.Items.Insert(0, new ListItem("Select", ""));
                                ddlProjectName.ClearSelection();
                                ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                                ddlProjectName.Enabled = false;
                                #endregion

                                #region " Req No "
                                DataTable dtRenNo = new DataTable();
                                ddlReqNo.Items.Clear();
                                if (portalUser != null)
                                {
                                    dtRenNo = objbal.GetRequisitionNoAward(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), DistID.Trim());
                                    if (dtRenNo.Rows.Count > 0)
                                    {
                                        ddlReqNo.DataSource = dtRenNo;
                                        ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                                        ddlReqNo.DataValueField = "Registration_ID";
                                        ddlReqNo.DataBind();
                                    }
                                }
                                ddlReqNo.Items.Insert(0, new ListItem("Select", ""));
                                ddlReqNo.ClearSelection();
                                ddlReqNo.Items.FindByValue(RequisitionNo).Selected = true;
                                ddlReqNo.Enabled = false;
                                #endregion

                                #region " DistID "
                                //Appendix1Bal objbal = new Appendix1Bal();
                                DataTable dtDist = new DataTable();
                                dtDist = objbal.GetDistIDByUserID(ddlReqNo.SelectedValue.Trim());
                                ViewState["DistID"] = "";
                                if (dtDist.Rows.Count > 0)
                                {
                                    ViewState["DistID"] = dtDist.Rows[0]["DistrictID"].ToString().Trim();
                                }

                                #endregion

                                #region " PN No "
                                DataTable dtPN = new DataTable();
                                ddlPN.Items.Clear();
                                if (portalUser != null)
                                {
                                    dtPN = objbal.GetPNIDAward(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), DistID.Trim());
                                    if (dtPN.Rows.Count > 0)
                                    {
                                        ddlPN.DataSource = dtPN;
                                        ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                                        ddlPN.DataValueField = "PNID";
                                        ddlPN.DataBind();
                                    }
                                }
                                ddlPN.Items.Insert(0, new ListItem("Select", ""));
                                ddlPN.ClearSelection();
                                ddlPN.Items.FindByValue(PNID).Selected = true;
                                ddlPN.Enabled = false;
                                #endregion

                                #region " DD No "
                                DataTable dtDD = new DataTable();
                                ddlDDID.Items.Clear();
                                if (portalUser != null)
                                {
                                    dtDD = objbal.GetDDAward(DistID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                                ddlPN.SelectedValue.Trim());
                                    if (dtDD.Rows.Count > 0)
                                    {
                                        ddlDDID.DataSource = dtDD;
                                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                                        ddlDDID.DataValueField = "DDID";
                                        ddlDDID.DataBind();
                                    }
                                }
                                ddlDDID.Items.Insert(0, new ListItem("Select", ""));
                                ddlDDID.ClearSelection();
                                ddlDDID.Items.FindByValue(DDID).Selected = true;
                                ddlDDID.Enabled = false;
                                #endregion



                                //if (PageFrom.Trim()=="new")
                                //{
                                //BindLandParcel();
                                //}

                                string LandTypeID = "1";
                                if (LandType.Trim() == "Non Agriculture")
                                {
                                    LandTypeID = "2";
                                }

                                rbtnlstAGNonAG.ClearSelection();
                                //LandType
                                if (!string.IsNullOrEmpty(LandType.ToString()))
                                {
                                    rbtnlstAGNonAG.Items.FindByText(LandType.ToString().Trim()).Selected = true;
                                }

                                BindMVData(MVBy, LandParcelSuveyNo, LandTypeID);

                                rbtnlstAGNonAG.Enabled = false;
                                ddlMV.Enabled = false;
                                lstLandPacel.Enabled = false;

                                if (Session["PageFrom"] != null && Session["PageFrom"].ToString().Trim() == "grid")
                                {
                                    txtLandParcel.Visible = true;
                                    ddlLandParcel.Visible = false;
                                    lstLandPacel.Visible = false;
                                    txtLandParcel.Text = LandParcelSuveyNo;
                                }


                                //}

                            }


                        }
                        else
                        {
                            ViewState["PageFrom"] = "new";
                            BindLandParcel();
                        }


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindMultFactor()
        {
            Appendix1Bal objbal = new Appendix1Bal();
            DataTable dtMF = new DataTable();
            ddlMultiplicationFactor.Items.Clear();
            try
            {
                dtMF = objbal.GetMultiplicationFactorAward();
                if (dtMF.Rows.Count > 0)
                {
                    ddlMultiplicationFactor.DataSource = dtMF;
                    ddlMultiplicationFactor.DataTextField = "Name"; //ID, Name, Factor_Value	
                    ddlMultiplicationFactor.DataValueField = "ID";
                    ddlMultiplicationFactor.DataBind();
                }
                ddlMultiplicationFactor.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }
        public void BindProjects()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetProjectsAward(hfuserid.Value.Trim(), "");
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlProjectName.DataValueField = "ProjectID";
                        ddlProjectName.DataBind();
                    }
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

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetRequisitionNoAward(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), "");
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlReqNo.DataSource = dtDist;
                        ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlReqNo.DataValueField = "Registration_ID";
                        ddlReqNo.DataBind();
                    }
                }
                ddlReqNo.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindPNID()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlPN.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetPNIDAward(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), "");
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlPN.DataSource = dtDist;
                        ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlPN.DataValueField = "PNID";
                        ddlPN.DataBind();
                    }
                }
                ddlPN.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDDID()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlDDID.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetDDAward("", ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                        ddlPN.SelectedValue.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlDDID.DataSource = dtDist;
                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlDDID.DataValueField = "DDID";
                        ddlDDID.DataBind();
                    }
                }
                ddlDDID.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindLandParcel()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlLandParcel.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    if (rbtnlstAGNonAG.SelectedValue.Trim() == "1")
                    {
                        dtDist = objbal.GetSurveyNoAward("", ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                            ddlPN.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim());
                    }
                    else if (rbtnlstAGNonAG.SelectedValue.Trim() == "2")
                    {
                        dtDist = objbal.GetSurveyNoAwardNonAG("", ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                            ddlPN.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim());
                    }
                    //if (dtDist.Rows.Count > 0)
                    //{
                    if (ddlMV.SelectedValue == "1")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                    {
                        ddlLandParcel.DataSource = dtDist;
                        ddlLandParcel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                        ddlLandParcel.DataValueField = "RSR_SurveyNo";
                        //ddlLandParcel.DataValueField = "IDK";
                        ddlLandParcel.DataBind();

                        ddlLandParcel.Items.Insert(0, new ListItem("Select", "00"));



                    }
                    if (ddlMV.SelectedValue == "2")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                    {
                        lstLandPacel.DataSource = dtDist;
                        lstLandPacel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                        //lstLandPacel.DataValueField = "IDK";
                        lstLandPacel.DataValueField = "RSR_SurveyNo";
                        lstLandPacel.DataBind();
                    }
                    //}
                }



            }
            catch (Exception)
            {

                throw;
            }
        }
        //public void BindDistricts()
        //{
        //    UsersBAL objbal = new UsersBAL();
        //    DataTable dtDist = new DataTable();
        //    ddlDistrict.Items.Clear();
        //    try
        //    {
        //        dtDist = objbal.Get_Districts();
        //        if (dtDist.Rows.Count > 0)
        //        {
        //            ddlDistrict.DataSource = dtDist;
        //            ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
        //            ddlDistrict.DataValueField = "DistID";
        //            ddlDistrict.DataBind();
        //        }
        //        ddlDistrict.Items.Insert(0, new ListItem("Select", ""));

        //    }
        //    catch (Exception ex)
        //    {


        //    }

        //}
        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                //ddlMandal.Items.Clear();
                //ddlSurveyNo.Items.Clear();

                //ddlVillage.Items.Clear();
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
                dtMandal = objbal.Get_Mandal("");
                //ddlMandal.Items.Clear();
                //if (dtMandal.Rows.Count > 0)
                //{
                //    ddlMandal.DataSource = dtMandal;
                //    ddlMandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                //    ddlMandal.DataValueField = "MandalID";
                //    ddlMandal.DataBind();
                //}
                //ddlMandal.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }
        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                //ddlSurveyNo.Items.Clear();
                //ddlYesNo.ClearSelection();
                //ddlVillage.Items.Clear();
                BindVillages();
                //divdetails.Visible = false;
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
                //DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim());
                //ddlVillage.Items.Clear();
                //if (dtvill.Rows.Count > 0)
                //{
                //    ddlVillage.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                //    ddlVillage.DataTextField = "VillageName";
                //    ddlVillage.DataValueField = "VillageID";
                //    ddlVillage.DataBind();
                //}
                //ddlVillage.Items.Insert(0, new ListItem("Select", ""));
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
                //ddlYesNo.ClearSelection();
                //divdetails.Visible = false;
                BindRSRSurvey();
            }
            catch (Exception)
            {

                throw;
            }
        }


        public void BindRSRSurvey()
        {

            try
            {
                SurveyNoDetails snd = new SurveyNoDetails();
                List<ListItem> surveylist = new List<ListItem>();
                //if (ddlDistrict.SelectedValue.ToString() != "" && ddlMandal.SelectedValue.ToString() != "" && ddlVillage.SelectedValue.ToString() != "")
                //{
                //    List<string> lstsurvey = snd.PopulateSurveyNumber(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString());
                //    for (int i = 0; i < lstsurvey.Count; i++)
                //    {
                //        ListItem li = new ListItem();
                //        li.Value = lstsurvey[i].ToString();
                //        li.Text = lstsurvey[i].ToString();
                //        surveylist.Add(li);

                //    }
                //    DataTable dt = snd.ToDataTable(surveylist);
                //    ddlSurveyNo.Items.Clear();
                //    if (dt.Rows.Count > 0)
                //    {
                //        ddlSurveyNo.DataSource = dt;
                //        ddlSurveyNo.DataTextField = "Text";
                //        ddlSurveyNo.DataValueField = "Value";
                //        ddlSurveyNo.DataBind();
                //    }
                //    ddlSurveyNo.Items.Insert(0, new ListItem("Select", ""));
                //}

            }
            catch (Exception)
            {

                throw;
            }
        }

        #region " Agriculture "

        private void BindAgricultureData()
        {
            try
            {
                SurveyNoDetails snd = new SurveyNoDetails();
                //List<APRR.SurveyService.pahani> lstphani = snd.PopulateSurveyDetails(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), 
                //    ddlVillage.SelectedValue.ToString(), ddlSurveyNo.SelectedValue.ToString());

                //if (lstphani.Count > 0)
                //{
                //DataTable ssdt=  snd.ToDataTable(lstphani);
                DataTable dtAG = new DataTable();
                //dtAG.Columns.AddRange(new DataColumn[1] {new DataColumn("SNo")

                //new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                //new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                //new DataColumn("LandClassificationID"),new DataColumn("ClasificationLand")

                //}); //


                //foreach (APRR.SurveyService.pahani ls in lstphani)
                //{
                //    dtAG.Rows.Add(ls.pSerialNo, ls.pBase_Survey_No, ls.pTotal_Extent, ls.pSurvey_no, ls.pTotal_Extent, 
                //        ls.pLand_Classification, ls.pLand_Classification);
                //}

                //DataTable dtAG = new DataTable();
                dtAG.Columns.AddRange(new DataColumn[1] {
                            new DataColumn("SNo")
                        });
                dtAG.Rows.Add("1"); //


                //SurveyNoDetails snd = new SurveyNoDetails();
                //List<APRR.SurveyService.pahani> lstphani = snd.PopulateSurveyDetails(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlRSRSurveyNo.SelectedValue.ToString());

                //if (lstphani.Count > 0)
                //{
                //DataTable ssdt=  snd.ToDataTable(lstphani);
                //DataTable dtAG = new DataTable();
                //dtAG.Columns.AddRange(new DataColumn[12] {
                //        new DataColumn("Village"),new DataColumn("SurveyNo"), new DataColumn("Extent"),
                //        new DataColumn("NatureofLanduse"),new DataColumn("RegDate"),
                //        new DataColumn("DocNoYear"),new DataColumn("SROName"),
                //        new DataColumn("DocType"),new DataColumn("SaleExtent"),
                //        new DataColumn("SaleValue"),new DataColumn("AcceptDiscount"), new DataColumn("Remarks")
                //    });


                //foreach (APRR.SurveyService.pahani ls in lstphani)
                //{
                //    dtAG.Rows.Add(ls.pSerialNo, ls.pBase_Survey_No, ls.pTotal_Extent, ls.pSurvey_no, ls.pTotal_Extent, ls.pLand_Classification, ls.pLand_Classification, ls.pLand_Nature, ls.pLand_Nature, ls.pKhata_Number, ls.AadharNo, ls.pPattadar_Name, ls.pPattadar_Father_Name, "", ls.pOccupant_Extent, "Full", "", "", "",
                //   "", "");
                //}


                //dtAG.Rows.Add("Village", "12-87/B1", "1", "Test", "09/12/2022",  "42/2022", "Test SRO1", "agreement", "2", "100000", "Accepted",
                //   "Test Remarks No Remarks"); //
                //dtAG.Rows.Add("Village", "12-87/B12", "2", "Test", "07/12/2022", "41/2022", "Test SRO12", "agreement", "3", "150000", "Accepted",
                //   "Test Remarks No Remarks"); //

                //dtAG.Rows.Add("Village", "1-87/B12", "10", "Test", "07/12/2022", "43/2022", "Test SRO12", "agreement", "3", "60000", "Accepted",
                //   "Test Remarks No Remarks"); //
                //dtAG.Rows.Add("Village", "2-87/B12", "11", "Test", "07/12/2022", "22/2022", "Test SRO12", "sale", "3", "70000", "Accepted",
                //   "Test Remarks No Remarks"); //
                //dtAG.Rows.Add("Village", "3-87/B12", "12", "Test", "07/12/2022", "21/2022", "Test SRO12", "agreement", "3", "80000", "Accepted",
                //   "Test Remarks No Remarks"); //
                //dtAG.Rows.Add("Village", "4-87/B12", "15", "Test", "07/12/2022", "51/2022", "Test SRO12", "sale", "3", "90000", "Accepted",
                //   "Test Remarks No Remarks"); //
                //dtAG.Rows.Add("Village", "5-87/B12", "20", "Test", "07/12/2022", "12/2022", "Test SRO12", "agreement", "3", "120000", "Accepted",
                //   "Test Remarks No Remarks"); //
                //dtAG.Rows.Add("Village", "6-87/B12", "22", "Test", "07/12/2022", "11/2022", "Test SRO12", "sale", "3", "130000", "Accepted",
                //   "Test Remarks No Remarks"); //
                //dtAG.Rows.Add("Village", "7-87/B12", "23", "Test", "07/12/2022", "10/2022", "Test SRO12", "agreement", "3", "140000", "Accepted",
                //   "Test Remarks No Remarks"); //

                if (dtAG.Rows.Count > 0)
                {
                    ViewState["AG"] = dtAG;
                    gvAGData.DataSource = dtAG;
                    gvAGData.DataBind();
                }
                //else
                //{
                //    gvAGData.DataSource = dtAG;
                //    gvAGData.DataBind();
                //    gvAGData.UseAccessibleHeader = true;
                //    gvAGData.HeaderRow.TableSection = TableRowSection.TableHeader;
                //    gvAGData.FooterRow.TableSection = TableRowSection.TableFooter;
                //}
                //}


                //}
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
                DropDownList ddlMandalF = (DropDownList)item.FindControl("ddlMandalF");
                DropDownList ddlVillageF = (DropDownList)item.FindControl("ddlVillageF");
                TextBox txtSurveyNo = (TextBox)item.FindControl("txtSurveyNo");
                TextBox txtExtent = (TextBox)item.FindControl("txtExtent");

                TextBox txtRSRSubDivExtent = (TextBox)item.FindControl("txtRSRSubDivExtent");
                TextBox txtRSRSubDivision = (TextBox)item.FindControl("txtRSRSubDivision");

                TextBox txtNatureofLandUse = (TextBox)item.FindControl("txtNatureofLandUse");
                TextBox txtRegDate = (TextBox)item.FindControl("txtRegDate");
                TextBox txtDocNoYear = (TextBox)item.FindControl("txtDocNoYear");
                TextBox txtSROName = (TextBox)item.FindControl("txtSROName");
                TextBox txtDocType = (TextBox)item.FindControl("txtDocType");
                TextBox txtSaleExtent = (TextBox)item.FindControl("txtSaleExtent");
                TextBox txtSaleValue = (TextBox)item.FindControl("txtSaleValue");

                DropDownList ddlAD = (DropDownList)item.FindControl("ddlAD");
                TextBox txtRemarks = (TextBox)item.FindControl("txtRemarks");

                if (ViewState["AGbody"] != null)
                {
                    dtAGFooter = ViewState["AGbody"] as DataTable;

                    DataTable dt = (DataTable)ViewState["AGbody"];
                    bool itemExists = false;
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                        {
                            if (dt.Rows[intdex]["SurveyNo"].ToString().Trim().ToUpper() == txtSurveyNo.Text.Trim().ToUpper()
                                    && dt.Rows[intdex]["Extent"].ToString().Trim().ToUpper() == txtExtent.Text.Trim().ToUpper()
                                    && dt.Rows[intdex]["DocNoYear"].ToString().Trim().ToUpper() == txtDocNoYear.Text.Trim().ToUpper()
                                   )
                            {
                                itemExists = true;
                                break;
                            }
                        }
                    }

                    if (itemExists)
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Entered Details already added','error');", true);

                        txtSurveyNo.Focus();
                    }
                    else
                    {
                        dtAGFooter.Rows.Add(ddlMandalF.SelectedValue, ddlMandalF.SelectedItem.Text,
                              ddlVillageF.SelectedValue, ddlVillageF.SelectedItem.Text,
                              txtSurveyNo.Text, txtExtent.Text,

                              txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,

                              txtNatureofLandUse.Text,
                              txtRegDate.Text, txtDocNoYear.Text, txtSROName.Text, txtDocType.Text, txtSaleExtent.Text, txtSaleValue.Text,
                              ddlAD.SelectedItem.Text, txtRemarks.Text); //
                        ViewState["AGbody"] = dtAGFooter;

                        //gvAGFinal.DataSource = dtAGFooter;
                        //gvAGFinal.DataBind();
                    }


                }
                else
                {
                    dtAGFooter.Columns.AddRange(new DataColumn[17] {
                                new DataColumn("MandalID"),new DataColumn("MandalName"),
                                new DataColumn("VillageID"),new DataColumn("VillageName"),
                                new DataColumn("SurveyNo"), new DataColumn("Extent"),

                                new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),

                                new DataColumn("NatureofLanduse"),new DataColumn("RegDate"),
                                new DataColumn("DocNoYear"),new DataColumn("SROName"),
                                new DataColumn("DocType"),new DataColumn("SaleExtent"),
                                new DataColumn("SaleValue"),new DataColumn("AcceptDiscount"), new DataColumn("Remarks")
                            });




                    dtAGFooter.Rows.Add(ddlMandalF.SelectedValue, ddlMandalF.SelectedItem.Text,
                             ddlVillageF.SelectedValue, ddlVillageF.SelectedItem.Text,
                             txtSurveyNo.Text, txtExtent.Text,

                             txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,

                             txtNatureofLandUse.Text,
                             txtRegDate.Text, txtDocNoYear.Text, txtSROName.Text, txtDocType.Text, txtSaleExtent.Text, txtSaleValue.Text,
                             ddlAD.SelectedItem.Text, txtRemarks.Text); //
                    ViewState["AGbody"] = dtAGFooter;

                    //gvAGFinal.DataSource = dtAGFooter;
                    //gvAGFinal.DataBind();

                }
                ddlMandalF.ClearSelection();
                ddlVillageF.Items.Clear();
                txtSurveyNo.Text = ""; txtExtent.Text = ""; txtNatureofLandUse.Text = ""; txtRegDate.Text = "";
                txtDocNoYear.Text = ""; txtSROName.Text = ""; txtDocType.Text = "";
                txtSaleExtent.Text = ""; txtSaleValue.Text = ""; txtRSRSubDivision.Text = "";
                txtRemarks.Text = ""; txtRSRSubDivExtent.Text = ""; ddlAD.ClearSelection();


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
                DropDownList ddlMandalGrd = (DropDownList)item.FindControl("ddlMandalGrd");
                DropDownList ddlVillageGrd = (DropDownList)item.FindControl("ddlVillageGrd");
                Label txtSurveyNo = (Label)item.FindControl("txtSurveyNo");
                Label txtExtent = (Label)item.FindControl("txtExtent");

                Label txtRSRSubDivExtent = (Label)item.FindControl("txtRSRSubDivExtent");
                Label txtRSRSubDivision = (Label)item.FindControl("txtRSRSubDivision");

                Label txtNatureofLandUse = (Label)item.FindControl("txtNatureofLandUse");
                TextBox txtRegDate = (TextBox)item.FindControl("txtRegDate");
                TextBox txtDocNoYear = (TextBox)item.FindControl("txtDocNoYear");
                TextBox txtSROName = (TextBox)item.FindControl("txtSROName");
                TextBox txtDocType = (TextBox)item.FindControl("txtDocType");
                TextBox txtSaleExtent = (TextBox)item.FindControl("txtSaleExtent");
                TextBox txtSaleValue = (TextBox)item.FindControl("txtSaleValue");

                DropDownList ddlAD = (DropDownList)item.FindControl("ddlAD");
                TextBox txtRemarks = (TextBox)item.FindControl("txtRemarks");

                #region " Validations "

                bool validationflag = false;

                //if (ddlDistrict.SelectedIndex == 0)
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select District','error');", true);
                //    ddlDistrict.Focus();
                //    validationflag = true;
                //    return;
                //}
                if (ddlMandalGrd.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Mandal','error');", true);
                    ddlMandalGrd.Focus();
                    validationflag = true;
                    return;
                }

                if (ddlVillageGrd.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please select Village','error');", true);
                    ddlVillageGrd.Focus();
                    validationflag = true;
                    return;
                }

                if (string.IsNullOrEmpty(txtSurveyNo.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter RSR Survey No','error');", true);
                    txtSurveyNo.Focus();
                    validationflag = true;
                    return;
                }
                else if (!string.IsNullOrEmpty(txtSurveyNo.Text.Trim()))
                {
                    char[] SpecialChars = "`~!@#$%^&*()_+-=[{]}".ToCharArray();
                    string txtValue = txtSurveyNo.Text;
                    char[] firstcharofProjectName = txtValue.Substring(0, 1).ToCharArray();
                    int indexof = firstcharofProjectName[0].ToString().IndexOfAny(SpecialChars);
                    if (indexof != -1)
                    {
                        //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertCode", "alert('Survey No First Character Should not allow Special Characters')", true);
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Survey No First Character Should not allow Special Characters','error');", true);
                        txtSurveyNo.Focus();
                        validationflag = true;
                        return;
                    }
                }
                if (string.IsNullOrEmpty(txtExtent.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter Extent (in Acres)','error');", true);
                    txtExtent.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtNatureofLandUse.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter Nature of Land use','error');", true);
                    txtNatureofLandUse.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtRegDate.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please select Reg Date','error');", true);
                    txtRegDate.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtDocNoYear.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter Doc.No / Year','error');", true);
                    txtDocNoYear.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtSROName.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter SRO Name','error');", true);
                    txtSROName.Focus();
                    validationflag = true;
                    return;
                }
                else if (!string.IsNullOrEmpty(txtSROName.Text.Trim()))
                {
                    char[] SpecialChars = "`~!@#$%^&*()_+-=[{]}".ToCharArray();
                    string txtValue = txtSROName.Text;
                    char[] firstcharofProjectName = txtValue.Substring(0, 1).ToCharArray();
                    int indexof = firstcharofProjectName[0].ToString().IndexOfAny(SpecialChars);
                    if (indexof != -1)
                    {
                        //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertCode", "alert('Survey No First Character Should not allow Special Characters')", true);
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','SRO Name First Character Should not allow Special Characters','error');", true);
                        txtSROName.Focus();
                        validationflag = true;
                        return;
                    }
                }

                if (string.IsNullOrEmpty(txtDocType.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter Doc Type','error');", true);
                    txtDocType.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtSaleExtent.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter Sale Extent (in Acres)','error');", true);
                    txtSaleExtent.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtSaleValue.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter Sale Value (in Rs.)','error');", true);
                    txtSaleValue.Focus();
                    validationflag = true;
                    return;
                }

                if (ddlAD.SelectedIndex == 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Accepted / Discounted','error');", true);
                    ddlAD.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlAD.SelectedIndex > 0 && ddlAD.SelectedItem.Value.Trim() == "D")
                {
                    if (string.IsNullOrEmpty(txtRemarks.Text.Trim()))
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please enter Remarks','error');", true);
                        txtRemarks.Focus();
                        validationflag = true;
                        return;
                    }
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
                                if (dt.Rows[intdex]["SurveyNo"].ToString().Trim().ToUpper() == txtSurveyNo.Text.Trim().ToUpper()
                                    && dt.Rows[intdex]["Extent"].ToString().Trim().ToUpper() == txtExtent.Text.Trim().ToUpper()
                                    && dt.Rows[intdex]["DocNoYear"].ToString().Trim().ToUpper() == txtDocNoYear.Text.Trim().ToUpper()
                                   )
                                {
                                    itemExists = true;
                                    break;
                                }
                            }


                        }

                        if (itemExists)
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Entered Details already added','error');", true);
                            txtSurveyNo.Focus();
                        }
                        else
                        {
                            dtAGbody.Rows.Add(ddlMandalGrd.SelectedValue, ddlMandalGrd.SelectedItem.Text,
                                ddlVillageGrd.SelectedValue, ddlVillageGrd.SelectedItem.Text,
                                txtSurveyNo.Text, txtExtent.Text,
                                txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                                txtNatureofLandUse.Text,
                                txtRegDate.Text, txtDocNoYear.Text, txtSROName.Text, txtDocType.Text, txtSaleExtent.Text, txtSaleValue.Text,
                                ddlAD.SelectedItem.Text, txtRemarks.Text); //
                            ViewState["AGbody"] = dtAGbody;

                            //gvAGFinal.DataSource = dtAGbody;
                            //gvAGFinal.DataBind();
                        }

                    }
                    else
                    {
                        dtAGbody.Columns.AddRange(new DataColumn[17] {
                                new DataColumn("MandalID"),new DataColumn("MandalName"),
                                new DataColumn("VillageID"),new DataColumn("VillageName"),
                                new DataColumn("SurveyNo"), new DataColumn("Extent"),

                                new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),

                                new DataColumn("NatureofLanduse"),new DataColumn("RegDate"),
                                new DataColumn("DocNoYear"),new DataColumn("SROName"),
                                new DataColumn("DocType"),new DataColumn("SaleExtent"),
                                new DataColumn("SaleValue"),new DataColumn("AcceptDiscount"), new DataColumn("Remarks")
                            });




                        dtAGbody.Rows.Add(ddlMandalGrd.SelectedValue, ddlMandalGrd.SelectedItem.Text,
                                 ddlVillageGrd.SelectedValue, ddlVillageGrd.SelectedItem.Text,
                                 txtSurveyNo.Text, txtExtent.Text,

                                 txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,

                                 txtNatureofLandUse.Text,
                                 txtRegDate.Text, txtDocNoYear.Text, txtSROName.Text, txtDocType.Text, txtSaleExtent.Text, txtSaleValue.Text,
                                 ddlAD.SelectedItem.Text, txtRemarks.Text); //

                        ViewState["AGbody"] = dtAGbody;
                        //gvAGFinal.DataSource = dtAGbody;
                        //gvAGFinal.DataBind();
                    }



                    GetData();

                }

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
                UsersBAL objUbal = new UsersBAL();

                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    DropDownList ddlMandalGrd = e.Row.FindControl("ddlMandalGrd") as DropDownList;
                    DropDownList ddlVillageGrd = e.Row.FindControl("ddlVillageGrd") as DropDownList;



                    DataTable dtMandal = new DataTable();

                    dtMandal = objUbal.Get_Mandal(ViewState["DistID"].ToString().Trim());
                    //dtMandal.Columns.AddRange(new DataColumn[2] { new DataColumn("MandalID"), new DataColumn("MandalName") }); //
                    //dtMandal.Rows.Add(ddlMandal.SelectedItem.Value, ddlMandal.SelectedItem.Text);
                    if (dtMandal.Rows.Count > 0)
                    {
                        ddlMandalGrd.DataSource = dtMandal;
                        ddlMandalGrd.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                        ddlMandalGrd.DataValueField = "MandalID";
                        ddlMandalGrd.DataBind();
                    }
                    ddlMandalGrd.Items.Insert(0, new ListItem("Select", ""));

                    //DataTable dtvill = new DataTable();

                    //dtvill.Columns.AddRange(new DataColumn[2] { new DataColumn("VillageID"), new DataColumn("VillageName") }); //
                    ////dtvill.Rows.Add(ddlVillage.SelectedItem.Value, ddlVillage.SelectedItem.Text);

                    //ddlVillageGrd.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    //ddlVillageGrd.DataTextField = "VillageName";
                    //ddlVillageGrd.DataValueField = "VillageID";
                    //ddlVillageGrd.DataBind();




                }
                if (e.Row.RowType == DataControlRowType.Footer)
                {
                    //DropDownList ddlMandalF = e.Row.FindControl("ddlMandalF") as DropDownList;
                    //DropDownList ddlVillageF = e.Row.FindControl("ddlVillageF") as DropDownList;

                    //UsersBAL objUbal = new UsersBAL();


                    //#region " Mandal "
                    //DataTable dtMandal = new DataTable();
                    //dtMandal = objUbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                    //ddlMandalF.Items.Clear();
                    //if (dtMandal.Rows.Count > 0)
                    //{
                    //    ddlMandalF.DataSource = dtMandal;
                    //    ddlMandalF.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    //    ddlMandalF.DataValueField = "MandalID";
                    //    ddlMandalF.DataBind();
                    //}
                    //ddlMandalF.Items.Insert(0, new ListItem("Select", ""));


                    //#endregion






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
                DataTable dtvill = objbal.Get_Village(ViewState["DistID"].ToString().Trim(), ddlMandalF.SelectedValue.ToString().Trim());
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


        protected void gvAGData_PreRender(object sender, EventArgs e)
        {
            try
            {
                //if (gvAGData.Rows.Count > 0)
                //{
                gvAGData.UseAccessibleHeader = true;
                gvAGData.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvAGData.FooterRow.TableSection = TableRowSection.TableFooter;
                //}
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
                //if (gvAGFinal.Rows.Count > 0)
                //{
                //    gvAGFinal.UseAccessibleHeader = true;
                //    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                //    gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
                //}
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
                //gvAGFinal.DataSource = dt;
                //gvAGFinal.DataBind();

                //BindAGFinalData();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        //decimal TotAreaUnderRequisition = 0;
        protected void gvAGFinal_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    //Label lblExtentSelection = e.Row.FindControl("lblExtentSelection") as Label;

                    //Label lblAreaunderRequisition = e.Row.FindControl("lblAreaunderRequisition") as Label;


                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }



        protected void ddlMandalGrd_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                //Appendix1Bal objbal = new Appendix1Bal();
                DropDownList ddlMandalGrd = (DropDownList)sender;
                GridViewRow row = (GridViewRow)ddlMandalGrd.Parent.Parent;
                //Label lblSubType = row.FindControl("lblSubType") as Label;
                DropDownList ddlVillageGrd = row.FindControl("ddlVillageGrd") as DropDownList;
                #region " Village  "
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ViewState["DistID"].ToString().Trim(), ddlMandalGrd.SelectedValue.ToString().Trim());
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

        protected void ddlVillageGrd_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                DropDownList ddlVillageGrd = (DropDownList)sender;
                GridViewRow row = (GridViewRow)ddlVillageGrd.Parent.Parent;
                //Label lblSubType = row.FindControl("lblSubType") as Label;
                DropDownList ddlMandalGrd = row.FindControl("ddlMandalGrd") as DropDownList;
                DropDownList ddlSurveyNo = row.FindControl("ddlSurveyNo") as DropDownList;
                SurveyNoDetails snd = new SurveyNoDetails();
                List<ListItem> surveylist = new List<ListItem>();
                if (ViewState["DistID"].ToString() != "" && ddlMandalGrd.SelectedValue.ToString() != "" && ddlVillageGrd.SelectedValue.ToString() != "")
                {
                    List<string> lstsurvey = snd.PopulateSurveyNumber(ViewState["DistID"].ToString(), ddlMandalGrd.SelectedValue.ToString(), ddlVillageGrd.SelectedValue.ToString());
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
                        ddlSurveyNo.Items.Clear();
                        if (dt.Rows.Count > 0)
                        {
                            ddlSurveyNo.DataSource = dt;
                            ddlSurveyNo.DataTextField = "Text";
                            ddlSurveyNo.DataValueField = "Value";
                            ddlSurveyNo.DataBind();
                        }
                        ddlSurveyNo.Items.Insert(ddlSurveyNo.Items.Count, new ListItem("Others", "Others"));
                    }
                    else
                    {
                        //We are unbale to fetch the details form Webland
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','We are unbale to fetch the details from Webland','error');", true);
                    }

                    ddlSurveyNo.Items.Insert(0, new ListItem("Select", "00"));

                }


            }
            catch (Exception)
            {

                throw;
            }
        }


        protected void ddlSurveyNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {

                DropDownList ddlSurveyNo = (DropDownList)sender;
                GridViewRow row = (GridViewRow)ddlSurveyNo.Parent.Parent;
                DropDownList ddlMandalGrd = row.FindControl("ddlMandalGrd") as DropDownList;
                DropDownList ddlVillageGrd = row.FindControl("ddlVillageGrd") as DropDownList;
                TextBox txtRegDate = row.FindControl("txtRegDate") as TextBox;

                //

                if (ViewState["CurrentTable"] != null)
                {
                    DataTable dt = ViewState["CurrentTable"] as DataTable;
                    //foreach (GridViewRow row1 in gvAGData.Rows)
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {

                        //DropDownList ddlVillGrd = row1.FindControl("ddlVillageGrd") as DropDownList;
                        //DropDownList ddlSurNo = row1.FindControl("ddlSurveyNo") as DropDownList; VillageID,SurveyNo
                        if (ddlSurveyNo.SelectedItem.Text.Trim() == dt.Rows[i]["SurveyNo"].ToString().Trim() &&
                            ddlVillageGrd.SelectedItem.Value.Trim() == dt.Rows[i]["VillageID"].ToString().Trim() &&
                            txtRegDate.Text.Trim() == dt.Rows[i]["RegDate"].ToString().Trim()
                            )
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Selected Survey No & Village Details already exists','error');", true);
                            ddlSurveyNo.ClearSelection();
                            return;
                        }
                    }
                }


                TextBox txtSurveyNo = row.FindControl("txtSurveyNo") as TextBox;
                TextBox txtExtent = row.FindControl("txtExtent") as TextBox;
                TextBox txtRSRSubDivision = row.FindControl("txtRSRSubDivision") as TextBox;
                TextBox txtRSRSubDivExtent = row.FindControl("txtRSRSubDivExtent") as TextBox;
                TextBox txtNatureofLandUse = row.FindControl("txtNatureofLandUse") as TextBox;


                txtSurveyNo.Text = "";
                txtExtent.Text = "";
                txtRSRSubDivision.Text = "";
                txtRSRSubDivExtent.Text = ""; //ls.pTotal_Extent.ToString();
                txtNatureofLandUse.Text = "";

                SurveyNoDetails snd = new SurveyNoDetails();
                List<APRR.SurveyService.pahani> lstphani = snd.PopulateSurveyDetails(ViewState["DistID"].ToString(), ddlMandalGrd.SelectedValue.ToString(),
                    ddlVillageGrd.SelectedValue.ToString(), ddlSurveyNo.SelectedValue.ToString());

                if (lstphani.Count > 0 && ddlSurveyNo.SelectedValue.Trim().ToLower() != "others")
                {
                    //DataTable ssdt = snd.ToDataTable(lstphani);
                    int count = 0;
                    foreach (APRR.SurveyService.pahani ls in lstphani)
                    {
                        if (count == 1)
                        {
                            return;
                        }

                        txtSurveyNo.Text = ls.pBase_Survey_No.ToString();
                        txtExtent.Text = ls.pTotal_Extent.ToString();
                        txtRSRSubDivision.Text = ls.pSurvey_no.ToString();
                        txtRSRSubDivExtent.Text = ls.pOccupant_Extent.ToString(); //ls.pTotal_Extent.ToString();
                        txtNatureofLandUse.Text = ls.pLand_Classification.ToString();
                        count = count + 1;

                        //, ls.pBase_Survey_No, ls.pTotal_Extent, ls.pSurvey_no, ls.pTotal_Extent,
                        //    ls.pLand_Classification, ls.pLand_Classification);
                    }


                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        #endregion

        protected void ddlYesNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                GetData();
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void GetData()
        {
            try
            {
                #region " Validations "
                bool validationflag = false;
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to Deputy Tahsildar','success');", true);
                //if (ddlDistrict.SelectedIndex == 0)
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error!','Please select District','error');", true);
                //    ddlDistrict.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (ddlMandal.SelectedValue == "")
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Mandal','error');", true);
                //    ddlMandal.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (ddlVillage.SelectedValue == "")
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Village','error');", true);
                //    ddlVillage.Focus();
                //    validationflag = true;
                //    return;
                //}

                //if (ddlSurveyNo.SelectedValue == "")
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Survey No.','error');", true);
                //    ddlSurveyNo.Focus();
                //    validationflag = true;
                //    return;
                //}

                #endregion

                if (validationflag == false)
                {
                    //divdetails.Visible = false;
                    //if (ddlYesNo.SelectedValue.Trim().ToUpper() == "YES")
                    //{
                    //divdetails.Visible = true;
                    BindAgricultureData();
                    //}
                }
            }
            catch (Exception)
            {

                throw;
            }
        }


        protected void ddlMV_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                divGroup.Visible = false;
                ddlLandParcel.Visible = false;
                lstLandPacel.Visible = false;
                ddlLandParcel.ClearSelection();
                lstLandPacel.ClearSelection();
                ddlLandParcel.Items.Clear();
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {


                    if (rbtnlstAGNonAG.SelectedValue.Trim() == "1")
                    {
                        dtDist = objbal.GetSurveyNoAward("", ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                            ddlPN.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim());
                    }
                    else if (rbtnlstAGNonAG.SelectedValue.Trim() == "2")
                    {
                        dtDist = objbal.GetSurveyNoAwardNonAG("", ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                            ddlPN.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim());
                    }
                    //if (dtDist.Rows.Count > 0)
                    //{
                    if (ddlMV.SelectedValue == "1")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                    {
                        ddlLandParcel.Visible = true;

                        ddlLandParcel.DataSource = dtDist;
                        ddlLandParcel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                        ddlLandParcel.DataValueField = "RSR_SurveyNo";
                        //ddlLandParcel.DataValueField = "IDK";
                        ddlLandParcel.DataBind();

                        ddlLandParcel.Items.Insert(0, new ListItem("Select", "00"));
                    }
                    if (ddlMV.SelectedValue == "2")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                    {
                        divGroup.Visible = true;
                        lstLandPacel.Visible = true;

                        lstLandPacel.DataSource = dtDist;
                        lstLandPacel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                        lstLandPacel.DataValueField = "RSR_SurveyNo";
                        //lstLandPacel.DataValueField = "IDK";
                        lstLandPacel.DataBind();

                        DataTable dtNatureofLanduse = new DataTable();
                        dtNatureofLanduse = objbal.GetNatureofLandUseAward();

                        ddlGroup.DataSource = dtNatureofLanduse;
                        ddlGroup.DataTextField = "Name"; //ID, Name
                        ddlGroup.DataValueField = "ID";
                        ddlGroup.DataBind();

                        ddlGroup.Items.Insert(0, new ListItem("Select", ""));

                    }
                    //}
                }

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
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
                ddlLandParcel.Items.Clear();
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
                ddlDDID.Items.Clear();
                ddlLandParcel.Items.Clear();
                BindPNID();

                #region " DistID "
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtDist = new DataTable();
                dtDist = objbal.GetDistIDByUserID(ddlReqNo.SelectedValue.Trim());
                ViewState["DistID"] = "";
                if (dtDist.Rows.Count > 0)
                {
                    ViewState["DistID"] = dtDist.Rows[0]["DistrictID"].ToString().Trim();
                }

                #endregion
                

            }
            catch (Exception)
            {


                throw;
            }
        }

        protected void ddlPN_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindDDID();
                BindLandParcel();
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
            string path = ConfigurationManager.AppSettings["AwardDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + filetype + "\\";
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
                System.Threading.Thread.Sleep(5000);

                Appendix1Dal appendix1 = new Appendix1Dal();

                appendix1.LandType = rbtnlstAGNonAG.SelectedItem.Text.Trim();
                appendix1.ProjectID = ddlProjectName.SelectedValue.Trim();
                appendix1.RequisitionNo = ddlReqNo.SelectedValue.Trim();
                appendix1.PNID = ddlPN.SelectedValue.Trim();
                appendix1.DD_Id = ddlDDID.SelectedValue.Trim();

                appendix1.DeterminationOfMarketValueby = ddlMV.SelectedItem.Text.Trim();

                string LandParcelID = "";
                string LandParcelSurveyNo = "";
                if (Session["PageFrom"] != null && Session["PageFrom"].ToString().Trim() == "new")
                {
                    if (ddlMV.SelectedValue.Trim() == "1")
                    {
                        LandParcelID = ddlLandParcel.SelectedValue.Trim();
                        LandParcelSurveyNo = ddlLandParcel.SelectedItem.Text.Trim();
                    }
                    else if (ddlMV.SelectedValue.Trim() == "2")
                    {
                        foreach (ListItem item in lstLandPacel.Items)
                        {
                            if (item.Selected)
                            {
                                if (LandParcelID != "")
                                {
                                    LandParcelID += "," + item.Value;
                                    LandParcelSurveyNo += "," + item.Text;
                                }
                                else
                                {
                                    LandParcelID = item.Value;
                                    LandParcelSurveyNo = item.Text;
                                }
                            }
                        }
                    }
                    appendix1.LandParcel = LandParcelID;// ddlLandParcel.SelectedValue.Trim();
                    appendix1.LandParcelSurveyNo = LandParcelSurveyNo;// ddlLandParcel.SelectedItem.Text.Trim();
                }
                else if (Session["PageFrom"] != null && Session["PageFrom"].ToString().Trim() == "grid")
                {
                    appendix1.LandParcel = txtLandParcel.Text;// ddlLandParcel.SelectedValue.Trim();
                    appendix1.LandParcelSurveyNo = txtLandParcel.Text;
                    LandParcelSurveyNo = txtLandParcel.Text;
                }
                appendix1.DistrictID = ViewState["DistID"].ToString().Trim();// ddlDistrict.SelectedValue.Trim();

                string Option1 = rbtnlastOption1.SelectedValue.Trim();
                string Option2 = rbtnlastOption2.SelectedValue.Trim();
                string Option3 = rbtnlastOption3.SelectedValue.Trim();

                string SubmissionFlag = "N";
                #region " Check Submission Flag "
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtDetails = new DataTable();
                string LandTypeID = "";
                if (rbtnlstAGNonAG.SelectedValue.Trim() == "1")
                {
                    LandTypeID = "1";
                }
                else if (rbtnlstAGNonAG.SelectedValue.Trim() == "2")
                {
                    LandTypeID = "2";
                }

                dtDetails = objbal.GetMVSubmissionFlag("", ddlProjectName.SelectedValue.Trim(),
                ddlReqNo.SelectedValue.Trim(), ddlPN.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim(), LandParcelSurveyNo, LandTypeID);


                if (dtDetails.Rows.Count > 0)
                {
                    SubmissionFlag = dtDetails.Rows[0]["Confirmation_Flag"].ToString().Trim();

                }


                #endregion
                if (SubmissionFlag.Trim() == "N")
                {
                    #region " Options "
                    if (Option1 == "Y" || Option2 == "Y" || Option3 == "Y")
                    {
                        appendix1.Sale_Transaction_Manuval = "";
                        appendix1.NatureOfLand = ddlGroup.SelectedValue;
                        appendix1.Option1 = Option1;
                        appendix1.Option2 = Option2;
                        appendix1.Option3 = Option3;
                        appendix1.Final_MarketValue = txtEnterMV.Text;
                        appendix1.Multiplication_Factor = ddlMultiplicationFactor.SelectedValue;
                        if (flOption1Doc.HasFile)
                        {
                            appendix1.Option1_Doc_FilePath = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\MV\\Options", flOption1Doc);
                        }
                        else if (!string.IsNullOrEmpty(hdnOptionFilepath.Value))
                        {
                            appendix1.Option1_Doc_FilePath = hdnOptionFilepath.Value;
                        }

                        appendix1.Create_By = hfuserid.Value.Trim();
                        //Appendix1Bal objbal = new Appendix1Bal();
                        int result = objbal.SaveDeterminationofMVOptionsNew(appendix1);
                        if (result > 0)
                        {
                            ViewState["AGbody"] = null;
                            string MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" +
                                ddlDDID.SelectedValue + "|" + rbtnlstAGNonAG.SelectedItem.Text + "|" + ddlMV.SelectedItem.Text +
                                "|" + appendix1.LandParcelSurveyNo + "|" + "Options";
                            Session["MV"] = MV;

                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Details Saved',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/LandParcelwiseFinalValuation.aspx';
                        });", true);


                        }
                    }

                    #endregion

                    #region " Main "
                    else if (Option1 == "N" && Option2 == "N" && Option3 == "N")
                    {
                        appendix1.Sale_Transaction_Manuval = rbtnlstAM.SelectedValue.Trim();
                        #region " Automatic "

                        if (rbtnlstAM.SelectedValue.Trim() == "A")
                        {
                            string YesNo = "N";

                            appendix1.LandParcelasperAct2013 = "";

                            DataTable dtAGData = new DataTable();
                            dtAGData.Columns.AddRange(new DataColumn[17] {
                            new DataColumn("DistrictID"), new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("SurveyNo"), new DataColumn("ExtentAccres"), new DataColumn("Natureof_LandUse"),
                            new DataColumn("RegDate"), new DataColumn("DocNo_Year"),new DataColumn("SRO_Name"),
                            new DataColumn("DOC_Type"), new DataColumn("Sale_Extent_Accres"),new DataColumn("Sale_Value"),
                            new DataColumn("RSR_SubDivision"), new DataColumn("RSR_SubDivisionExtent"),
                            new DataColumn("AcceptDiscount"),new DataColumn("Remarks"), new DataColumn("SurveyNo_WebLand")

                                });

                            foreach (GridViewRow row in gvAGData.Rows)
                            {
                                DropDownList ddlMandalGrd = (DropDownList)row.FindControl("ddlMandalGrd");
                                DropDownList ddlVillageGrd = (DropDownList)row.FindControl("ddlVillageGrd");
                                DropDownList ddlSurveyNo = (DropDownList)row.FindControl("ddlSurveyNo");
                                TextBox txtSurveyNo = (TextBox)row.FindControl("txtSurveyNo");
                                TextBox txtExtent = (TextBox)row.FindControl("txtExtent");
                                TextBox txtRSRSubDivision = (TextBox)row.FindControl("txtRSRSubDivision");
                                TextBox txtRSRSubDivExtent = (TextBox)row.FindControl("txtRSRSubDivExtent");
                                TextBox txtNatureofLandUse = (TextBox)row.FindControl("txtNatureofLandUse");
                                TextBox txtRegDate = (TextBox)row.FindControl("txtRegDate");
                                TextBox txtDocNoYear = (TextBox)row.FindControl("txtDocNoYear");
                                TextBox txtSROName = (TextBox)row.FindControl("txtSROName");
                                DropDownList ddlDocType = (DropDownList)row.FindControl("ddlDocType");
                                TextBox txtSaleExtent = (TextBox)row.FindControl("txtSaleExtent");
                                TextBox txtSaleValue = (TextBox)row.FindControl("txtSaleValue");
                                DropDownList ddlAD = (DropDownList)row.FindControl("ddlAD");
                                TextBox txtRemarks = (TextBox)row.FindControl("txtRemarks");

                                string RegDate = "";
                                string[] strary = txtRegDate.Text.Split('/');
                                if (strary.Length > 0)
                                {
                                    RegDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                }

                                bool itemExists = false;
                                //if (dtAGData != null && dtAGData.Rows.Count > 0)
                                //{
                                //    for (int intdex = 0; intdex < dtAGData.Rows.Count; intdex++)
                                //    {
                                //        if (dtAGData.Rows[intdex]["SurveyNo"].ToString().Trim().ToUpper() == txtSurveyNo.Text.Trim().ToUpper()
                                //            && dtAGData.Rows[intdex]["VillageID"].ToString().Trim().ToUpper() == ddlVillageGrd.SelectedValue.Trim().ToUpper()

                                //           )
                                //        {
                                //            itemExists = true;
                                //            break;
                                //        }
                                //    }


                                //}

                                //if (itemExists)
                                //{
                                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Entered Survey No & Village Details already exists','error');", true);
                                //    txtSurveyNo.Focus();
                                //}
                                //else
                                //{
                                dtAGData.Rows.Add(
                                  ViewState["DistID"].ToString().Trim(), ddlMandalGrd.SelectedValue, ddlVillageGrd.SelectedValue,
                                  //txtSurveyNo.Text,txtExtent.Text, 
                                  "", DBNull.Value,
                                  txtNatureofLandUse.Text, RegDate, txtDocNoYear.Text, txtSROName.Text, ddlDocType.SelectedValue,
                                  txtSaleExtent.Text, txtSaleValue.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                                  ddlAD.SelectedValue, txtRemarks.Text, ddlSurveyNo.SelectedItem.Text

                                );
                                //}


                            }

                            appendix1.Determinaion_MV_Child = dtAGData;

                            if (flSignedcopy.HasFile)
                            {
                                appendix1.UploadSignCopy = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\MV", flSignedcopy);
                            }
                            else if (!string.IsNullOrEmpty(txtSignedcopyFilepath.Value))
                            {
                                appendix1.UploadSignCopy = txtSignedcopyFilepath.Value;
                            }

                            appendix1.NatureOfLand = ddlGroup.SelectedValue;

                            appendix1.Create_By = hfuserid.Value.Trim();
                            //Appendix1Bal objbal = new Appendix1Bal();
                            DataTable result = objbal.SaveDeterminationofMVNew(appendix1);
                            if (result != null && result.Rows.Count > 0 && result.Rows[0]["ID"].ToString().Trim() == "1")
                            {
                                ViewState["AGbody"] = null;
                                string MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" + ddlDDID.SelectedValue +
                                    "|" + rbtnlstAGNonAG.SelectedItem.Text + "|" + ddlMV.SelectedItem.Text + "|" + appendix1.LandParcelSurveyNo;
                                Session["MV"] = MV;

                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Details Saved',
                            icon: 'success'

                                }).then((value) => {
                                    window.location ='/APRR/Views/LandParcelwiseMV.aspx';
                                });", true);


                            }
                            else if (result != null && result.Rows.Count > 0 && result.Rows[0]["ID"].ToString().Trim() == "0")
                            {
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Details not Saved','error');", true);
                            }
                        }
                        #endregion

                        #region " Manual "
                        else if (rbtnlstAM.SelectedValue.Trim() == "M")
                        {
                            #region " Options "
                            //if (Option1 == "Y" || Option2 == "Y" || Option3 == "Y")
                            //{
                            appendix1.NatureOfLand = ddlGroup.SelectedValue;
                            appendix1.Option1 = Option1;
                            appendix1.Option2 = Option2;
                            appendix1.Option3 = Option3;
                            appendix1.Final_MarketValue = txtEnterMV.Text;
                            appendix1.Multiplication_Factor = ddlMultiplicationFactor.SelectedValue;
                            if (flOption1Doc.HasFile)
                            {
                                appendix1.Option1_Doc_FilePath = savefile(rbtnlstAGNonAG.SelectedItem.Text + "\\MV\\Options", flOption1Doc);
                            }
                            else if (!string.IsNullOrEmpty(hdnOptionFilepath.Value))
                            {
                                appendix1.Option1_Doc_FilePath = hdnOptionFilepath.Value;
                            }

                            appendix1.Create_By = hfuserid.Value.Trim();
                            //Appendix1Bal objbal = new Appendix1Bal();
                            int result = objbal.SaveDeterminationofMVOptionsNew(appendix1);
                            if (result > 0)
                            {
                                ViewState["AGbody"] = null;
                                string MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" +
                                    ddlDDID.SelectedValue + "|" + rbtnlstAGNonAG.SelectedItem.Text + "|" + ddlMV.SelectedItem.Text +
                                    "|" + appendix1.LandParcelSurveyNo + "|" + "Options";
                                Session["MV"] = MV;

                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                            title: 'Success!',
                                            text: 'Details Saved',
                                            icon: 'success'

                                        }).then((value) => {
                                            window.location ='/APRR/Views/LandParcelwiseFinalValuation.aspx';
                                        });", true);


                            }
                            //}

                            #endregion
                        }

                        #endregion
                    }
                    #endregion
                }
                else
                {
                    string MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" + ddlDDID.SelectedValue +
                        "|" + rbtnlstAGNonAG.SelectedItem.Text + "|" + ddlMV.SelectedItem.Text + "|" + appendix1.LandParcelSurveyNo;
                    Session["MV"] = MV;
                    if (Option1 == "Y" || Option2 == "Y" || Option3 == "Y")
                    {
                        MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" +
                                ddlDDID.SelectedValue + "|" + rbtnlstAGNonAG.SelectedItem.Text + "|" + ddlMV.SelectedItem.Text +
                                "|" + appendix1.LandParcelSurveyNo + "|" + "Options";
                        Session["MV"] = MV;
                        Response.Redirect("/APRR/Views/LandParcelwiseFinalValuation.aspx");
                    }
                    else if (Option1 == "N" && Option2 == "N" && Option3 == "N")
                    {
                        if (rbtnlstAM.SelectedItem.Value.Trim() == "A")
                        {
                            Response.Redirect("/APRR/Views/LandParcelwiseMV.aspx");
                        }
                        else
                        {
                            MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" +
                                ddlDDID.SelectedValue + "|" + rbtnlstAGNonAG.SelectedItem.Text + "|" + ddlMV.SelectedItem.Text +
                                "|" + appendix1.LandParcelSurveyNo + "|" + "Options";
                            Session["MV"] = MV;
                            Response.Redirect("/APRR/Views/LandParcelwiseFinalValuation.aspx");
                        }
                    }
                }

            }
            catch (Exception ex)
            {

                throw;
            }
        }






        #region  " New Code "

        private void SetInitialRow()
        {
            try
            {
                DataTable dt = new DataTable();
                DataRow dr = null;
                dt.Columns.Add(new DataColumn("RowNumber", typeof(string)));
                dt.Columns.Add(new DataColumn("MandalID", typeof(string)));
                dt.Columns.Add(new DataColumn("VillageID", typeof(string)));
                dt.Columns.Add(new DataColumn("SurveyNo", typeof(string)));
                dt.Columns.Add(new DataColumn("RSRSurveyNo", typeof(string)));
                dt.Columns.Add(new DataColumn("Extent", typeof(string)));
                dt.Columns.Add(new DataColumn("RSR_SubDivision", typeof(string)));
                dt.Columns.Add(new DataColumn("RSR_SubDivisionExtent", typeof(string)));
                dt.Columns.Add(new DataColumn("NatureofLanduse", typeof(string)));
                dt.Columns.Add(new DataColumn("RegDate", typeof(string)));
                dt.Columns.Add(new DataColumn("DocNoYear", typeof(string)));
                dt.Columns.Add(new DataColumn("SROName", typeof(string)));
                dt.Columns.Add(new DataColumn("DocType", typeof(string)));
                dt.Columns.Add(new DataColumn("SaleExtent", typeof(string)));
                dt.Columns.Add(new DataColumn("SaleValue", typeof(string)));
                dt.Columns.Add(new DataColumn("AcceptDiscount", typeof(string)));
                dt.Columns.Add(new DataColumn("Remarks", typeof(string)));

                dr = dt.NewRow();
                dr["RowNumber"] = (int)ViewState["RowNumber"];
                dr["MandalID"] = string.Empty; dr["VillageID"] = string.Empty; dr["SurveyNo"] = string.Empty;
                dr["RSRSurveyNo"] = string.Empty; dr["Extent"] = string.Empty; dr["RSR_SubDivision"] = string.Empty;
                dr["RSR_SubDivisionExtent"] = string.Empty; dr["NatureofLanduse"] = string.Empty; dr["RegDate"] = string.Empty;
                dr["DocNoYear"] = string.Empty; dr["SROName"] = string.Empty; dr["DocType"] = string.Empty; dr["SaleExtent"] = string.Empty;
                dr["SaleValue"] = string.Empty; dr["AcceptDiscount"] = string.Empty; dr["Remarks"] = string.Empty;

                dt.Rows.Add(dr);
                //dr = dt.NewRow();

                //Store the DataTable in ViewState
                ViewState["CurrentTable"] = dt;

                gvAGData.DataSource = dt;
                gvAGData.DataBind();
            }
            catch (Exception)
            {

                throw;
            }

        }

        private void AddNewRowToGridEdit()
        {
            try
            {
                int rowIndex = 0;
                DataTable dtCurrentTable = new DataTable();
                //if (ViewState["CurrentTable"] != null)
                //{
                //dtCurrentTable = (DataTable)ViewState["CurrentTable"];
                DataRow drCurrentRow = null;
                //if (dtCurrentTable.Rows.Count > 0)
                //{
                dtCurrentTable.Columns.Add(new DataColumn("RowNumber", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("MandalID", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("VillageID", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("SurveyNo", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("RSRSurveyNo", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("Extent", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("RSR_SubDivision", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("RSR_SubDivisionExtent", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("NatureofLanduse", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("RegDate", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("DocNoYear", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("SROName", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("DocType", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("SaleExtent", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("SaleValue", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("AcceptDiscount", typeof(string)));
                dtCurrentTable.Columns.Add(new DataColumn("Remarks", typeof(string)));

                foreach (GridViewRow row in gvAGData.Rows)
                {
                    DropDownList ddlMandalGrd = (DropDownList)row.FindControl("ddlMandalGrd");
                    DropDownList ddlVillageGrd = (DropDownList)row.FindControl("ddlVillageGrd");
                    DropDownList ddlSurveyNo = (DropDownList)row.FindControl("ddlSurveyNo");
                    TextBox txtSurveyNo = (TextBox)row.FindControl("txtSurveyNo");
                    TextBox txtExtent = (TextBox)row.FindControl("txtExtent");
                    TextBox txtRSRSubDivision = (TextBox)row.FindControl("txtRSRSubDivision");
                    TextBox txtRSRSubDivExtent = (TextBox)row.FindControl("txtRSRSubDivExtent");
                    TextBox txtNatureofLandUse = (TextBox)row.FindControl("txtNatureofLandUse");
                    TextBox txtRegDate = (TextBox)row.FindControl("txtRegDate");
                    TextBox txtDocNoYear = (TextBox)row.FindControl("txtDocNoYear");
                    TextBox txtSROName = (TextBox)row.FindControl("txtSROName");
                    DropDownList ddlDocType = (DropDownList)row.FindControl("ddlDocType");
                    TextBox txtSaleExtent = (TextBox)row.FindControl("txtSaleExtent");
                    TextBox txtSaleValue = (TextBox)row.FindControl("txtSaleValue");
                    DropDownList ddlAD = (DropDownList)row.FindControl("ddlAD");
                    TextBox txtRemarks = (TextBox)row.FindControl("txtRemarks");


                    //DataRow drCurrentRow = null;



                    drCurrentRow = dtCurrentTable.NewRow();
                    //VillageID,SurveyNo
                    drCurrentRow["RowNumber"] = (int)ViewState["RowNumber"] + 1;
                    drCurrentRow["MandalID"] = ddlMandalGrd.SelectedValue; drCurrentRow["VillageID"] = ddlVillageGrd.SelectedValue;
                    drCurrentRow["SurveyNo"] = ddlSurveyNo.SelectedValue; drCurrentRow["RSRSurveyNo"] = txtSurveyNo.Text;
                    drCurrentRow["Extent"] = txtExtent.Text; drCurrentRow["RSR_SubDivision"] = txtRSRSubDivision.Text;
                    drCurrentRow["RSR_SubDivisionExtent"] = txtRSRSubDivExtent.Text; drCurrentRow["NatureofLanduse"] = txtNatureofLandUse.Text;
                    drCurrentRow["RegDate"] = txtRegDate.Text; drCurrentRow["DocNoYear"] = txtDocNoYear.Text;
                    drCurrentRow["SROName"] = txtSROName.Text; drCurrentRow["DocType"] = ddlDocType.SelectedValue;
                    drCurrentRow["SaleExtent"] = txtSaleExtent.Text; drCurrentRow["SaleValue"] = txtSaleValue.Text;
                    drCurrentRow["AcceptDiscount"] = ddlAD.SelectedValue; drCurrentRow["Remarks"] = txtRemarks.Text;

                    rowIndex++;

                    dtCurrentTable.Rows.Add(drCurrentRow);
                }


                //drCurrentRow = null;
                ViewState["RowNumber"] = dtCurrentTable.Rows.Count + 1;
                drCurrentRow = dtCurrentTable.NewRow();

                drCurrentRow["RowNumber"] = (int)ViewState["RowNumber"];
                drCurrentRow["MandalID"] = string.Empty; drCurrentRow["VillageID"] = string.Empty; drCurrentRow["SurveyNo"] = string.Empty;
                drCurrentRow["RSRSurveyNo"] = string.Empty; drCurrentRow["Extent"] = string.Empty; drCurrentRow["RSR_SubDivision"] = string.Empty;
                drCurrentRow["RSR_SubDivisionExtent"] = string.Empty; drCurrentRow["NatureofLanduse"] = string.Empty; drCurrentRow["RegDate"] = string.Empty;
                drCurrentRow["DocNoYear"] = string.Empty; drCurrentRow["SROName"] = string.Empty; drCurrentRow["DocType"] = string.Empty; drCurrentRow["SaleExtent"] = string.Empty;
                drCurrentRow["SaleValue"] = string.Empty; drCurrentRow["AcceptDiscount"] = string.Empty; drCurrentRow["Remarks"] = string.Empty;

                dtCurrentTable.Rows.Add(drCurrentRow);



                //DataTable dtFinal = new DataTable();
                //dtFinal = dtCurrentTable.DefaultView.ToTable(true, "RowNumber", "MandalID","VillageID", "SurveyNo",
                //    "RSRSurveyNo", "Extent", "RSR_SubDivision", "RSR_SubDivisionExtent", "NatureofLanduse",
                //    "RegDate", "DocNoYear", "SROName", "DocType", "SaleExtent", "SaleValue", "AcceptDiscount", "Remarks");

                //ViewState["CurrentTable"] = null;

                ViewState["CurrentTable"] = dtCurrentTable;

                gvAGData.DataSource = dtCurrentTable;
                gvAGData.DataBind();
                //}
                //}







                SetPreviousDataEdit();


            }
            catch (Exception ex)
            {

                throw;
            }

        }

        private void AddNewRowToGrid()
        {
            try
            {
                int rowIndex = 0;
                DataTable dtCurrentTable = new DataTable();
                if (ViewState["CurrentTable"] != null)
                {
                    dtCurrentTable = (DataTable)ViewState["CurrentTable"];
                    DataRow drCurrentRow = null;
                    if (dtCurrentTable.Rows.Count > 0)
                    {
                        for (int i = 1; i <= dtCurrentTable.Rows.Count; i++)
                        {
                            //extract the TextBox values
                            DropDownList ddlMandalGrd = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlMandalGrd");
                            DropDownList ddlVillageGrd = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlVillageGrd");
                            DropDownList ddlSurveyNo = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlSurveyNo");
                            TextBox txtSurveyNo = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSurveyNo");
                            TextBox txtExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtExtent");
                            TextBox txtRSRSubDivision = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRSRSubDivision");
                            TextBox txtRSRSubDivExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRSRSubDivExtent");
                            TextBox txtNatureofLandUse = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtNatureofLandUse");
                            TextBox txtRegDate = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRegDate");
                            TextBox txtDocNoYear = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtDocNoYear");
                            TextBox txtSROName = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSROName");
                            DropDownList ddlDocType = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlDocType");
                            TextBox txtSaleExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSaleExtent");
                            TextBox txtSaleValue = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSaleValue");
                            DropDownList ddlAD = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlAD");
                            TextBox txtRemarks = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRemarks");

                            drCurrentRow = dtCurrentTable.NewRow();
                            //VillageID,SurveyNo
                            drCurrentRow["RowNumber"] = (int)ViewState["RowNumber"] + 1;
                            drCurrentRow["MandalID"] = ddlMandalGrd.SelectedValue; drCurrentRow["VillageID"] = ddlVillageGrd.SelectedValue;
                            drCurrentRow["SurveyNo"] = ddlSurveyNo.SelectedValue; drCurrentRow["RSRSurveyNo"] = txtSurveyNo.Text;
                            drCurrentRow["Extent"] = txtExtent.Text; drCurrentRow["RSR_SubDivision"] = txtRSRSubDivision.Text;
                            drCurrentRow["RSR_SubDivisionExtent"] = txtRSRSubDivExtent.Text; drCurrentRow["NatureofLanduse"] = txtNatureofLandUse.Text;
                            drCurrentRow["RegDate"] = txtRegDate.Text; drCurrentRow["DocNoYear"] = txtDocNoYear.Text;
                            drCurrentRow["SROName"] = txtSROName.Text; drCurrentRow["DocType"] = ddlDocType.SelectedValue;
                            drCurrentRow["SaleExtent"] = txtSaleExtent.Text; drCurrentRow["SaleValue"] = txtSaleValue.Text;
                            drCurrentRow["AcceptDiscount"] = ddlAD.SelectedValue; drCurrentRow["Remarks"] = txtRemarks.Text;

                            rowIndex++;
                        }
                        ViewState["RowNumber"] = (int)ViewState["RowNumber"] + 1;




                        dtCurrentTable.Rows.Add(drCurrentRow);


                        //DataTable dtFinal = new DataTable();
                        //dtFinal = dtCurrentTable.DefaultView.ToTable(true, "RowNumber", "MandalID","VillageID", "SurveyNo",
                        //    "RSRSurveyNo", "Extent", "RSR_SubDivision", "RSR_SubDivisionExtent", "NatureofLanduse",
                        //    "RegDate", "DocNoYear", "SROName", "DocType", "SaleExtent", "SaleValue", "AcceptDiscount", "Remarks");

                        //ViewState["CurrentTable"] = null;

                        ViewState["CurrentTable"] = dtCurrentTable;

                        gvAGData.DataSource = dtCurrentTable;
                        gvAGData.DataBind();
                    }
                }
                //else
                //{
                //    Response.Write("ViewState is null");
                //}

                //if (dtCurrentTable != null && dtCurrentTable.Rows.Count > 0)
                //{
                //    for (int i = 0; i < dtCurrentTable.Rows.Count; i++)
                //    {

                //    }
                //}



                //Set Previous Data on Postbacks
                if (lblEdit.Text == "")
                {
                    SetPreviousData();
                }
                else if (lblEdit.Text != "")
                {
                    SetPreviousDataEdit();
                }
                lblEdit.Text = "Edit";
            }
            catch (Exception ex)
            {

                throw;
            }

        }
        private void SetPreviousData()
        {
            try
            {
                int rowIndex = 0;
                if (ViewState["CurrentTable"] != null)
                {
                    DataTable dt = (DataTable)ViewState["CurrentTable"];
                    if (dt.Rows.Count > 0)
                    {
                        int start = 1;
                        //if (!string.IsNullOrEmpty(txtSignedcopyFilepath.Value))
                        //{
                        //    start = 0;
                        //}

                        for (int i = start; i < dt.Rows.Count; i++)
                        {
                            DropDownList ddlMandalGrd = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlMandalGrd");
                            DropDownList ddlVillageGrd = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlVillageGrd");
                            DropDownList ddlSurveyNo = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlSurveyNo");
                            TextBox txtSurveyNo = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSurveyNo");
                            TextBox txtExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtExtent");
                            TextBox txtRSRSubDivision = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRSRSubDivision");
                            TextBox txtRSRSubDivExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRSRSubDivExtent");
                            TextBox txtNatureofLandUse = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtNatureofLandUse");
                            TextBox txtRegDate = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRegDate");
                            TextBox txtDocNoYear = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtDocNoYear");
                            TextBox txtSROName = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSROName");
                            DropDownList ddlDocType = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlDocType");
                            TextBox txtSaleExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSaleExtent");
                            TextBox txtSaleValue = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSaleValue");
                            DropDownList ddlAD = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlAD");
                            TextBox txtRemarks = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRemarks");

                            ddlMandalGrd.ClearSelection();
                            if (!string.IsNullOrEmpty(dt.Rows[i]["MandalID"].ToString()))
                            {
                                ddlMandalGrd.Items.FindByValue(dt.Rows[i]["MandalID"].ToString()).Selected = true;
                            }



                            #region " Village  "
                            UsersBAL objbal = new UsersBAL();
                            DataTable dtvill = objbal.Get_Village(ViewState["DistID"].ToString().Trim(), ddlMandalGrd.SelectedValue.ToString().Trim());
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
                            ddlVillageGrd.ClearSelection();
                            if (!string.IsNullOrEmpty(dt.Rows[i]["VillageID"].ToString()))
                            {
                                ddlVillageGrd.Items.FindByValue(dt.Rows[i]["VillageID"].ToString()).Selected = true;
                            }

                            #region " Survey No "
                            SurveyNoDetails snd = new SurveyNoDetails();
                            List<ListItem> surveylist = new List<ListItem>();
                            if (ViewState["DistID"].ToString() != "" && ddlMandalGrd.SelectedValue.ToString() != "" && ddlVillageGrd.SelectedValue.ToString() != "")
                            {
                                List<string> lstsurvey = snd.PopulateSurveyNumber(ViewState["DistID"].ToString(), ddlMandalGrd.SelectedValue.ToString(), ddlVillageGrd.SelectedValue.ToString());

                                if (lstsurvey != null && lstsurvey.Count > 0)
                                {
                                    for (int id = 0; id < lstsurvey.Count; id++)
                                    {
                                        ListItem li = new ListItem();
                                        li.Value = lstsurvey[id].ToString();
                                        li.Text = lstsurvey[id].ToString();
                                        surveylist.Add(li);

                                    }
                                    DataTable dtSur = snd.ToDataTable(surveylist);
                                    ddlSurveyNo.Items.Clear();
                                    if (dtSur.Rows.Count > 0)
                                    {
                                        ddlSurveyNo.DataSource = dtSur;
                                        ddlSurveyNo.DataTextField = "Text";
                                        ddlSurveyNo.DataValueField = "Value";
                                        ddlSurveyNo.DataBind();
                                    }
                                }
                                else
                                {
                                    //We are unbale to fetch the details form Webland
                                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','We are unbale to fetch the details from Webland','error');", true);
                                }
                                ddlSurveyNo.Items.Insert(0, new ListItem("Select", ""));
                            }

                            #endregion
                            ddlSurveyNo.ClearSelection();
                            if (!string.IsNullOrEmpty(dt.Rows[i]["SurveyNo"].ToString()))
                            {
                                ddlSurveyNo.Items.FindByValue(dt.Rows[i]["SurveyNo"].ToString()).Selected = true;
                            }

                            txtSurveyNo.Text = dt.Rows[i]["RSRSurveyNo"].ToString();
                            txtExtent.Text = dt.Rows[i]["Extent"].ToString();
                            txtRSRSubDivision.Text = dt.Rows[i]["RSR_SubDivision"].ToString();
                            txtRSRSubDivExtent.Text = dt.Rows[i]["RSR_SubDivisionExtent"].ToString();
                            txtNatureofLandUse.Text = dt.Rows[i]["NatureofLanduse"].ToString();
                            txtRegDate.Text = dt.Rows[i]["RegDate"].ToString();
                            txtDocNoYear.Text = dt.Rows[i]["DocNoYear"].ToString();
                            txtSROName.Text = dt.Rows[i]["SROName"].ToString();
                            ddlDocType.ClearSelection();
                            ddlDocType.Items.FindByValue(dt.Rows[i]["DocType"].ToString()).Selected = true;
                            txtSaleExtent.Text = dt.Rows[i]["SaleExtent"].ToString();
                            txtSaleValue.Text = dt.Rows[i]["SaleValue"].ToString();
                            ddlAD.ClearSelection();
                            ddlAD.Items.FindByValue(dt.Rows[i]["AcceptDiscount"].ToString()).Selected = true;
                            txtRemarks.Text = dt.Rows[i]["Remarks"].ToString();

                            rowIndex++;

                        }
                    }
                    // ViewState["CurrentTable"] = dt;

                }
            }
            catch (Exception ex)
            {

                throw;
            }

        }

        private void SetPreviousDataEdit()
        {
            try
            {
                int rowIndex = 0;
                if (ViewState["CurrentTable"] != null)
                {
                    DataTable dt = (DataTable)ViewState["CurrentTable"];
                    if (dt.Rows.Count > 0)
                    {
                        int start = 0;
                        //if (!string.IsNullOrEmpty(txtSignedcopyFilepath.Value))
                        //{
                        //    start = 0;
                        //}

                        for (int i = start; i < dt.Rows.Count; i++)
                        {
                            if (!string.IsNullOrEmpty(dt.Rows[i]["SurveyNo"].ToString()))
                            {
                                DropDownList ddlMandalGrd = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlMandalGrd");
                                DropDownList ddlVillageGrd = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlVillageGrd");
                                DropDownList ddlSurveyNo = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlSurveyNo");
                                TextBox txtSurveyNo = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSurveyNo");
                                TextBox txtExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtExtent");
                                TextBox txtRSRSubDivision = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRSRSubDivision");
                                TextBox txtRSRSubDivExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRSRSubDivExtent");
                                TextBox txtNatureofLandUse = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtNatureofLandUse");
                                TextBox txtRegDate = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRegDate");
                                TextBox txtDocNoYear = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtDocNoYear");
                                TextBox txtSROName = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSROName");
                                DropDownList ddlDocType = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlDocType");
                                TextBox txtSaleExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSaleExtent");
                                TextBox txtSaleValue = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSaleValue");
                                DropDownList ddlAD = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlAD");
                                TextBox txtRemarks = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRemarks");

                                ddlMandalGrd.ClearSelection();
                                ddlMandalGrd.Items.FindByValue(dt.Rows[i]["MandalID"].ToString()).Selected = true;


                                #region " Village  "
                                UsersBAL objbal = new UsersBAL();
                                DataTable dtvill = objbal.Get_Village(ViewState["DistID"].ToString().Trim(), ddlMandalGrd.SelectedValue.ToString().Trim());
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
                                ddlVillageGrd.ClearSelection();
                                ddlVillageGrd.Items.FindByValue(dt.Rows[i]["VillageID"].ToString()).Selected = true;

                                #region " Survey No "
                                SurveyNoDetails snd = new SurveyNoDetails();
                                List<ListItem> surveylist = new List<ListItem>();
                                if (ViewState["DistID"].ToString() != "" && ddlMandalGrd.SelectedValue.ToString() != "" && ddlVillageGrd.SelectedValue.ToString() != "")
                                {
                                    List<string> lstsurvey = snd.PopulateSurveyNumber(ViewState["DistID"].ToString(), ddlMandalGrd.SelectedValue.ToString(), ddlVillageGrd.SelectedValue.ToString());
                                    if (lstsurvey != null && lstsurvey.Count > 0)
                                    {
                                        for (int id = 0; id < lstsurvey.Count; id++)
                                        {
                                            ListItem li = new ListItem();
                                            li.Value = lstsurvey[id].ToString();
                                            li.Text = lstsurvey[id].ToString();
                                            surveylist.Add(li);

                                        }
                                        DataTable dtSur = snd.ToDataTable(surveylist);
                                        ddlSurveyNo.Items.Clear();
                                        if (dtSur.Rows.Count > 0)
                                        {
                                            ddlSurveyNo.DataSource = dtSur;
                                            ddlSurveyNo.DataTextField = "Text";
                                            ddlSurveyNo.DataValueField = "Value";
                                            ddlSurveyNo.DataBind();
                                        }
                                    }
                                    else
                                    {
                                        //We are unbale to fetch the details form Webland
                                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','We are unbale to fetch the details from Webland','error');", true);
                                    }
                                    ddlSurveyNo.Items.Insert(0, new ListItem("Select", ""));
                                }

                                #endregion
                                ddlSurveyNo.ClearSelection();
                                ddlSurveyNo.Items.FindByValue(dt.Rows[i]["SurveyNo"].ToString()).Selected = true;

                                txtSurveyNo.Text = dt.Rows[i]["RSRSurveyNo"].ToString();
                                txtExtent.Text = dt.Rows[i]["Extent"].ToString();
                                txtRSRSubDivision.Text = dt.Rows[i]["RSR_SubDivision"].ToString();
                                txtRSRSubDivExtent.Text = dt.Rows[i]["RSR_SubDivisionExtent"].ToString();
                                txtNatureofLandUse.Text = dt.Rows[i]["NatureofLanduse"].ToString();
                                txtRegDate.Text = dt.Rows[i]["RegDate"].ToString();
                                txtDocNoYear.Text = dt.Rows[i]["DocNoYear"].ToString();
                                txtSROName.Text = dt.Rows[i]["SROName"].ToString();
                                ddlDocType.ClearSelection();
                                ddlDocType.Items.FindByValue(dt.Rows[i]["DocType"].ToString()).Selected = true;
                                txtSaleExtent.Text = dt.Rows[i]["SaleExtent"].ToString();
                                txtSaleValue.Text = dt.Rows[i]["SaleValue"].ToString();
                                ddlAD.ClearSelection();
                                ddlAD.Items.FindByValue(dt.Rows[i]["AcceptDiscount"].ToString()).Selected = true;
                                txtRemarks.Text = dt.Rows[i]["Remarks"].ToString();

                                rowIndex++;
                            }
                        }
                    }
                    // ViewState["CurrentTable"] = dt;

                }
            }
            catch (Exception ex)
            {

                throw;
            }

        }
        protected void btnAddrow_Click(object sender, EventArgs e)
        {
            try
            {
                if (lblEdit.Text == "")
                {
                    AddNewRowToGrid();
                }
                else if (lblEdit.Text != "")
                {
                    AddNewRowToGridEdit();
                }

            }
            catch (Exception ex)
            {

                throw;
            }
        }

        // Hide the Remove Button at the last row of the GridView
        protected void gvAGData_RowCreated(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    DataTable dt = (DataTable)ViewState["CurrentTable"];
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkbtnDelete");
                    //if (lb != null)
                    //{
                    //    if (dt.Rows.Count > 1)
                    //    {
                    //        if (e.Row.RowIndex == dt.Rows.Count - 1)
                    //        {
                    //            lb.Visible = false;
                    //        }
                    //    }
                    //    else
                    //    {
                    //        lb.Visible = false;
                    //    }
                    //}
                }
            }
            catch (Exception ex)
            {

                throw;
            }

        }

        protected void lnkbtnDelete_Click(object sender, EventArgs e)
        {
            try
            {
                LinkButton lb = (LinkButton)sender;
                GridViewRow gvRow = (GridViewRow)lb.NamingContainer;
                int rowID = gvRow.RowIndex;// + 1;

                #region " Grid "
                int rownum = 0;
                DataTable dtGrd = new DataTable();
                dtGrd.Columns.AddRange(new DataColumn[17] {
                            new DataColumn("RowNumber"), new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("SurveyNo"),new DataColumn("RSRSurveyNo"), new DataColumn("Extent"),
                            new DataColumn("RSR_SubDivision"), new DataColumn("RSR_SubDivisionExtent"),new DataColumn("NatureofLanduse"),
                            new DataColumn("RegDate"), new DataColumn("DocNoYear"),new DataColumn("SROName"),
                            new DataColumn("DOCType"), new DataColumn("SaleExtent"),new DataColumn("SaleValue"),
                            new DataColumn("AcceptDiscount"),new DataColumn("Remarks")

                });

                foreach (GridViewRow row in gvAGData.Rows)
                {
                    rownum = rownum + 1;
                    DropDownList ddlMandalGrd = (DropDownList)row.FindControl("ddlMandalGrd");
                    DropDownList ddlVillageGrd = (DropDownList)row.FindControl("ddlVillageGrd");
                    DropDownList ddlSurveyNo = (DropDownList)row.FindControl("ddlSurveyNo");
                    TextBox txtSurveyNo = (TextBox)row.FindControl("txtSurveyNo");
                    TextBox txtExtent = (TextBox)row.FindControl("txtExtent");
                    TextBox txtRSRSubDivision = (TextBox)row.FindControl("txtRSRSubDivision");
                    TextBox txtRSRSubDivExtent = (TextBox)row.FindControl("txtRSRSubDivExtent");
                    TextBox txtNatureofLandUse = (TextBox)row.FindControl("txtNatureofLandUse");
                    TextBox txtRegDate = (TextBox)row.FindControl("txtRegDate");
                    TextBox txtDocNoYear = (TextBox)row.FindControl("txtDocNoYear");
                    TextBox txtSROName = (TextBox)row.FindControl("txtSROName");
                    DropDownList ddlDocType = (DropDownList)row.FindControl("ddlDocType");
                    TextBox txtSaleExtent = (TextBox)row.FindControl("txtSaleExtent");
                    TextBox txtSaleValue = (TextBox)row.FindControl("txtSaleValue");
                    DropDownList ddlAD = (DropDownList)row.FindControl("ddlAD");
                    TextBox txtRemarks = (TextBox)row.FindControl("txtRemarks");

                    string Remarks = "";
                    if (!string.IsNullOrEmpty(txtRemarks.Text))
                    {
                        Remarks = txtRemarks.Text;
                    }
                    if (ddlMandalGrd.SelectedIndex > 0 && ddlVillageGrd.SelectedIndex > 0 && ddlSurveyNo.SelectedIndex > 0 &&
                        //!string.IsNullOrEmpty(txtSurveyNo.Text) && !string.IsNullOrEmpty(txtExtent.Text) && !string.IsNullOrEmpty(txtRSRSubDivision.Text) && 
                        !string.IsNullOrEmpty(txtRSRSubDivExtent.Text) && !string.IsNullOrEmpty(txtNatureofLandUse.Text) && !string.IsNullOrEmpty(txtRegDate.Text) &&
                        !string.IsNullOrEmpty(txtDocNoYear.Text) && !string.IsNullOrEmpty(txtSROName.Text) && !string.IsNullOrEmpty(ddlDocType.SelectedValue) &&
                        !string.IsNullOrEmpty(txtSaleExtent.Text) && !string.IsNullOrEmpty(txtSaleValue.Text) && !string.IsNullOrEmpty(ddlAD.SelectedValue)
                        )
                    {

                        dtGrd.Rows.Add(rownum, ddlMandalGrd.SelectedValue, ddlVillageGrd.SelectedValue,
                             ddlSurveyNo.SelectedItem.Value, txtSurveyNo.Text, txtExtent.Text, txtRSRSubDivision.Text, txtRSRSubDivExtent.Text,
                             txtNatureofLandUse.Text, txtRegDate.Text, txtDocNoYear.Text, txtSROName.Text, ddlDocType.SelectedValue,
                             txtSaleExtent.Text, txtSaleValue.Text, ddlAD.SelectedValue, Remarks

                         );

                    }
                    else
                    {

                        dtGrd.Rows.Add(rownum, "", "",
                             "", "", "", "", "",
                             "", "", "", "", "",
                             "", "", "", Remarks

                         );
                    }


                }

                ViewState["CurrentTable"] = dtGrd;

                #endregion


                //if (ViewState["CurrentTable"] != null)
                //{
                DataTable dt = (DataTable)ViewState["CurrentTable"];
                //if (dt.Rows.Count > 1)
                //{
                //    if (gvRow.RowIndex < dt.Rows.Count - 1)
                //    {
                //Remove the Selected Row data
                dt.Rows.Remove(dt.Rows[rowID]);
                //}
                //}
                //Store the current data in ViewState for future reference
                ViewState["CurrentTable"] = dt;
                //Re bind the GridView for the updated data
                gvAGData.DataSource = dt;
                gvAGData.DataBind();
                //}

                if (dt.Rows.Count > 0)
                {
                    if (lblEdit.Text == "")
                    {
                        //Set Previous Data on Postbacks
                        SetPreviousData();
                    }
                    else if (lblEdit.Text != "")
                    {
                        SetPreviousDataEdit();
                    }
                }


            }
            catch (Exception ex)
            {

                throw;
            }

        }


        private void BindMVData(string MVBy, string LandParcelSurveyno, string LandType)
        {
            try
            {

                //                DistrictID DistName    LandType ProjectID   RequisitionNo PIN DD_Id Extent  PN_Date DeterminationOfMarketValueBy    Land_Parcel 
                //                    Land_Parcel_SurveyNo
                //Land_Parcel_as_per 26(1)LA R_R_Act_2013 Upload_Sign_Copy MV_Flag1    MV_Flag2 MV_Flag3    AverageSalePrice MarketValueSpecified    Consent_Flag
                //Consent_Amount  Finel_Market_Value Multiplication_Factor   Multiplication_Factor_Name



                //DistrictID  DistName MandalID    MandalName VillageID   VillageName ProjectID   RequisitionNo PIN DD_Id SurveyNo    ExtentAccres 
                //Natureof_LandUse
                //Land_Parcel Land_Parcel_SurveyNo    RegDate DocNo_Year  SRO_Name DOC_Type    Sale_Extent_Accres Sale_Value_Per_Acre Sale_Value Status  
                //RSR_SubDivision
                //RSR_SubDivisionExtent   AcceptDiscount Remarks SurveyNo_WebLand

                lblEdit.Text = "";
                hlSignedcopy.Visible = false;
                //txtSignedcopyFilepath.Value = "";

                Appendix1Bal obj = new Appendix1Bal();
                DataSet dsMV = new DataSet();
                DataTable dtMV = new DataTable();
                DataTable dtMVChild = new DataTable();
                dsMV = obj.GetDeterminationofMVDetailsAward(ViewState["DistID"].ToString().Trim(), ddlProjectName.SelectedValue.Trim(),
                    ddlReqNo.SelectedValue.Trim(), ddlPN.SelectedValue.Trim(), ddlDDID.SelectedValue.ToString().Trim(),
                   MVBy.Trim(), LandParcelSurveyno, LandType);
                if (dsMV.Tables.Count > 0)
                {
                    dtMV = dsMV.Tables[0];
                }
                if (dsMV.Tables.Count > 1)
                {
                    dtMVChild = dsMV.Tables[1];
                }

                string Option1 = "";
                string Option2 = "";
                string Option3 = "";
                divdetails.Visible = false;
                divMV.Visible = false;
                txtEnterMV.Text = "";

                if (dtMV.Rows.Count > 0)
                {
                    //rbtnlstAGNonAG.ClearSelection();
                    ////LandType
                    //if (!string.IsNullOrEmpty(dtMV.Rows[0]["LandType"].ToString()))
                    //{
                    //    rbtnlstAGNonAG.Items.FindByText(dtMV.Rows[0]["LandType"].ToString().Trim()).Selected = true;
                    //}

                    ddlMV.ClearSelection();
                    ddlMV.Items.FindByText(dtMV.Rows[0]["DeterminationOfMarketValueBy"].ToString()).Selected = true;

                    BindLandParcel();

                    //Nature_of_Land,Land_Parcel_SurveyNo,Land_Parcel
                    ddlLandParcel.Visible = false;
                    lstLandPacel.Visible = false;
                    divGroup.Visible = false;




                    if (ddlMV.SelectedValue == "1")
                    {
                        ddlLandParcel.Visible = true;
                        ddlLandParcel.ClearSelection();
                        if (Session["PageFrom"] != null && Session["PageFrom"].ToString().Trim() == "new")
                        {
                            ddlLandParcel.Items.FindByValue(dtMV.Rows[0]["Land_Parcel_SurveyNo"].ToString()).Selected = true;
                            ddlLandParcel.Enabled = false;
                        }
                    }
                    else if (ddlMV.SelectedValue == "2")
                    {
                        divGroup.Visible = true;
                        lstLandPacel.Visible = true;
                        if (Session["PageFrom"] != null && Session["PageFrom"].ToString().Trim() == "new")
                        {
                            foreach (ListItem item in lstLandPacel.Items)
                            {
                                string[] ary = dtMV.Rows[0]["Land_Parcel_SurveyNo"].ToString().Trim().Split(',');
                                for (int i = 0; i < ary.Length; i++)
                                {
                                    if (item.Value.Trim() == ary[i].Trim())
                                    {
                                        item.Selected = true;
                                    }
                                }

                            }
                        }
                        lstLandPacel.Enabled = false;

                        DataTable dtNatureofLanduse = new DataTable();
                        dtNatureofLanduse = obj.GetNatureofLandUseAward();

                        ddlGroup.DataSource = dtNatureofLanduse;
                        ddlGroup.DataTextField = "Name"; //ID, Name
                        ddlGroup.DataValueField = "ID";
                        ddlGroup.DataBind();

                        ddlGroup.Items.Insert(0, new ListItem("Select", ""));
                        ddlGroup.ClearSelection();
                        ddlGroup.Items.FindByValue(dtMV.Rows[0]["Nature_of_Land"].ToString()).Selected = true;

                    }

                    if (!string.IsNullOrEmpty(dtMV.Rows[0]["Upload_Sign_Copy"].ToString()))
                    {
                        hlSignedcopy.Visible = true;
                        txtSignedcopyFilepath.Value = dtMV.Rows[0]["Upload_Sign_Copy"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtMV.Rows[0]["Upload_Sign_Copy"].ToString().Trim());

                        hlSignedcopy.NavigateUrl = url1;
                    }

                    //Option1_Doc_FilePath,Option1,Option2,Option3


                    rbtnlastOption1.ClearSelection();
                    rbtnlastOption1.Items.FindByValue(dtMV.Rows[0]["Option1"].ToString().Trim()).Selected = true;
                    rbtnlastOption2.ClearSelection();
                    rbtnlastOption2.Items.FindByValue(dtMV.Rows[0]["Option2"].ToString().Trim()).Selected = true;
                    rbtnlastOption3.ClearSelection();
                    rbtnlastOption3.Items.FindByValue(dtMV.Rows[0]["Option3"].ToString().Trim()).Selected = true;

                    Option1 = rbtnlastOption1.SelectedValue.Trim();
                    Option2 = rbtnlastOption2.SelectedValue.Trim();
                    Option3 = rbtnlastOption3.SelectedValue.Trim();

                    if (Option1 != "" && Option2 != "" && Option3 != "")
                    {
                        if (Option1 == "Y" || Option2 == "Y" || Option3 == "Y")
                        {
                            divMV.Visible = true;

                            txtEnterMV.Text = dtMV.Rows[0]["Finel_Market_Value"].ToString();
                            BindMultFactor();
                            ddlMultiplicationFactor.ClearSelection();
                            if (!string.IsNullOrEmpty(dtMV.Rows[0]["Multiplication_Factor"].ToString()))
                            {
                                ddlMultiplicationFactor.Items.FindByValue(dtMV.Rows[0]["Multiplication_Factor"].ToString().Trim()).Selected = true;
                            }
                            //

                            if (!string.IsNullOrEmpty(dtMV.Rows[0]["Option1_Doc_FilePath"].ToString()))
                            {
                                hlOptionFilepath.Visible = true;
                                hdnOptionFilepath.Value = dtMV.Rows[0]["Option1_Doc_FilePath"].ToString();
                                string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtMV.Rows[0]["Option1_Doc_FilePath"].ToString().Trim());

                                hlOptionFilepath.NavigateUrl = url1;
                            }
                        }
                    }


                    lblEdit.Text = "Edit";

                }
                if (Option1 == "N" && Option2 == "N" && Option3 == "N")
                {
                    divAM.Visible = true;
                    rbtnlstAM.ClearSelection();
                    if (!string.IsNullOrEmpty(dtMV.Rows[0]["Sale_Transaction_Manuval"].ToString()))
                    {
                        rbtnlstAM.Items.FindByValue(dtMV.Rows[0]["Sale_Transaction_Manuval"].ToString().Trim()).Selected = true;
                    }
                    if (rbtnlstAM.SelectedValue.Trim() == "A")
                    {
                        divdetails.Visible = true;
                        DataTable dtDB = new DataTable();
                        if (dtMVChild.Rows.Count > 0)
                        {
                            dtDB.Columns.AddRange(new DataColumn[17] {
                            new DataColumn("RowNumber"), new DataColumn("MandalID"),new DataColumn("VillageID"),
                            new DataColumn("SurveyNo"),new DataColumn("RSRSurveyNo"), new DataColumn("Extent"),
                            new DataColumn("RSR_SubDivision"), new DataColumn("RSR_SubDivisionExtent"),new DataColumn("NatureofLanduse"),
                            new DataColumn("RegDate"), new DataColumn("DocNoYear"),new DataColumn("SROName"),
                            new DataColumn("DOCType"), new DataColumn("SaleExtent"),new DataColumn("SaleValue"),
                            new DataColumn("AcceptDiscount"),new DataColumn("Remarks")

                        });
                            //DistrictID  DistName MandalID    MandalName VillageID   VillageName ProjectID   RequisitionNo PIN DD_Id SurveyNo    ExtentAccres 
                            //Natureof_LandUse
                            //Land_Parcel Land_Parcel_SurveyNo    RegDate DocNo_Year  SRO_Name DOC_Type    Sale_Extent_Accres Sale_Value_Per_Acre Sale_Value Status  
                            //RSR_SubDivision
                            //RSR_SubDivisionExtent   AcceptDiscount Remarks SurveyNo_WebLand

                            for (int i = 0; i < dtMVChild.Rows.Count; i++)
                            {
                                int rownumber = i + 1;
                                dtDB.Rows.Add(
                                  rownumber, dtMVChild.Rows[i]["MandalID"].ToString(), dtMVChild.Rows[i]["VillageID"].ToString(),
                                  dtMVChild.Rows[i]["SurveyNo_WebLand"].ToString(), dtMVChild.Rows[i]["SurveyNo"].ToString(),
                                  dtMVChild.Rows[i]["ExtentAccres"].ToString(), dtMVChild.Rows[i]["RSR_SubDivision"].ToString(),
                                  dtMVChild.Rows[i]["RSR_SubDivisionExtent"].ToString(), dtMVChild.Rows[i]["Natureof_LandUse"].ToString(),
                                  dtMVChild.Rows[i]["RegDate"].ToString(), dtMVChild.Rows[i]["DocNo_Year"].ToString(),
                                  dtMVChild.Rows[i]["SRO_Name"].ToString(), dtMVChild.Rows[i]["DOC_Type"].ToString(),
                                  dtMVChild.Rows[i]["Sale_Extent_Accres"].ToString(), dtMVChild.Rows[i]["Sale_Value"].ToString(),
                                  dtMVChild.Rows[i]["AcceptDiscount"].ToString(), dtMVChild.Rows[i]["Remarks"].ToString()

                                );
                            }

                            //Store the DataTable in ViewState
                            ViewState["CurrentTable"] = dtDB;
                            gvAGData.DataSource = dtDB;
                            gvAGData.DataBind();

                            int rowIndex = 0;
                            if (ViewState["CurrentTable"] != null)
                            {
                                DataTable dt = (DataTable)ViewState["CurrentTable"];
                                if (dt.Rows.Count > 0)
                                {
                                    DataTable dtSur = new DataTable();
                                    for (int i = 0; i < dt.Rows.Count; i++)
                                    {
                                        DropDownList ddlMandalGrd = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlMandalGrd");
                                        DropDownList ddlVillageGrd = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlVillageGrd");
                                        DropDownList ddlSurveyNo = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlSurveyNo");
                                        TextBox txtSurveyNo = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSurveyNo");
                                        TextBox txtExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtExtent");
                                        TextBox txtRSRSubDivision = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRSRSubDivision");
                                        TextBox txtRSRSubDivExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRSRSubDivExtent");
                                        TextBox txtNatureofLandUse = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtNatureofLandUse");
                                        TextBox txtRegDate = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRegDate");
                                        TextBox txtDocNoYear = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtDocNoYear");
                                        TextBox txtSROName = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSROName");
                                        DropDownList ddlDocType = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlDocType");
                                        TextBox txtSaleExtent = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSaleExtent");
                                        TextBox txtSaleValue = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtSaleValue");
                                        DropDownList ddlAD = (DropDownList)gvAGData.Rows[rowIndex].FindControl("ddlAD");
                                        TextBox txtRemarks = (TextBox)gvAGData.Rows[rowIndex].FindControl("txtRemarks");

                                        ddlMandalGrd.ClearSelection();
                                        ddlMandalGrd.Items.FindByValue(dt.Rows[i]["MandalID"].ToString()).Selected = true;


                                        #region " Village  "
                                        UsersBAL objbal = new UsersBAL();
                                        DataTable dtvill = objbal.Get_Village(ViewState["DistID"].ToString().Trim(), ddlMandalGrd.SelectedValue.ToString().Trim());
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
                                        ddlVillageGrd.ClearSelection();
                                        ddlVillageGrd.Items.FindByValue(dt.Rows[i]["VillageID"].ToString()).Selected = true;

                                        #region " Survey No "



                                        SurveyNoDetails snd = new SurveyNoDetails();
                                        List<ListItem> surveylist = new List<ListItem>();
                                        if (ViewState["DistID"].ToString() != "" && ddlMandalGrd.SelectedValue.ToString() != "" && ddlVillageGrd.SelectedValue.ToString() != "")
                                        {
                                            List<string> lstsurvey = snd.PopulateSurveyNumber(ViewState["DistID"].ToString(), ddlMandalGrd.SelectedValue.ToString(), ddlVillageGrd.SelectedValue.ToString());
                                            if (lstsurvey != null && lstsurvey.Count > 0)
                                            {
                                                for (int id = 0; id < lstsurvey.Count; id++)
                                                {
                                                    ListItem li = new ListItem();
                                                    li.Value = lstsurvey[id].ToString();
                                                    li.Text = lstsurvey[id].ToString();
                                                    surveylist.Add(li);

                                                }
                                                dtSur = snd.ToDataTable(surveylist);
                                                ddlSurveyNo.Items.Clear();
                                                if (dtSur.Rows.Count > 0)
                                                {
                                                    ddlSurveyNo.DataSource = dtSur;
                                                    ddlSurveyNo.DataTextField = "Text";
                                                    ddlSurveyNo.DataValueField = "Value";
                                                    ddlSurveyNo.DataBind();
                                                }
                                                ddlSurveyNo.Items.Insert(0, new ListItem("Select", ""));
                                                ddlSurveyNo.Items.Insert(ddlSurveyNo.Items.Count, new ListItem("Others", "Others"));
                                            }

                                        }

                                        #endregion
                                        ddlSurveyNo.ClearSelection();
                                        if (dtSur.Rows.Count > 0)
                                        {
                                            ddlSurveyNo.Items.FindByValue(dt.Rows[i]["SurveyNo"].ToString()).Selected = true; //SurveyNo_WebLand
                                        }


                                        txtSurveyNo.Text = dt.Rows[i]["RSRSurveyNo"].ToString();
                                        txtExtent.Text = dt.Rows[i]["Extent"].ToString();
                                        txtRSRSubDivision.Text = dt.Rows[i]["RSR_SubDivision"].ToString();
                                        txtRSRSubDivExtent.Text = dt.Rows[i]["RSR_SubDivisionExtent"].ToString();
                                        txtNatureofLandUse.Text = dt.Rows[i]["NatureofLanduse"].ToString();
                                        txtRegDate.Text = dt.Rows[i]["RegDate"].ToString();
                                        txtDocNoYear.Text = dt.Rows[i]["DocNoYear"].ToString();
                                        txtSROName.Text = dt.Rows[i]["SROName"].ToString();
                                        ddlDocType.ClearSelection();
                                        ddlDocType.Items.FindByValue(dt.Rows[i]["DocType"].ToString()).Selected = true;
                                        txtSaleExtent.Text = dt.Rows[i]["SaleExtent"].ToString();
                                        txtSaleValue.Text = dt.Rows[i]["SaleValue"].ToString();
                                        ddlAD.ClearSelection();
                                        ddlAD.Items.FindByValue(dt.Rows[i]["AcceptDiscount"].ToString()).Selected = true;
                                        txtRemarks.Text = dt.Rows[i]["Remarks"].ToString();

                                        rowIndex++;

                                    }

                                    if (dtSur.Rows.Count == 0)
                                    {
                                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','We are unbale to fetch the details from Webland','error');", true);
                                    }
                                }
                                // ViewState["CurrentTable"] = dt;
                                ViewState["RowNumber"] = dt.Rows.Count;
                            }
                        }
                        else
                        {
                            ViewState["RowNumber"] = 1;
                            SetInitialRow();
                        }

                    }
                    else if (rbtnlstAM.SelectedValue.Trim() == "M")
                    {
                        divMV.Visible = true;

                        txtEnterMV.Text = dtMV.Rows[0]["Finel_Market_Value"].ToString();
                        BindMultFactor();
                        ddlMultiplicationFactor.ClearSelection();
                        if (!string.IsNullOrEmpty(dtMV.Rows[0]["Multiplication_Factor"].ToString()))
                        {
                            ddlMultiplicationFactor.Items.FindByValue(dtMV.Rows[0]["Multiplication_Factor"].ToString().Trim()).Selected = true;
                        }
                        //

                        if (!string.IsNullOrEmpty(dtMV.Rows[0]["Option1_Doc_FilePath"].ToString()))
                        {
                            hlOptionFilepath.Visible = true;
                            hdnOptionFilepath.Value = dtMV.Rows[0]["Option1_Doc_FilePath"].ToString();
                            string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtMV.Rows[0]["Option1_Doc_FilePath"].ToString().Trim());

                            hlOptionFilepath.NavigateUrl = url1;
                        }
                    }
                }
            }
            catch (Exception ex)
            {

                throw;
            }

        }

        #endregion

        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                //divdetails.Visible = true;
                //ddlMV.ClearSelection();
                BindLandParcel();
                //BindMVData();
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void rbtnlastOption1_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ShowHideGrid();
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void rbtnlastOption2_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ShowHideGrid();
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void rbtnlastOption3_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ShowHideGrid();
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void ShowHideGrid()
        {
            try
            {
                divdetails.Visible = false;
                divMV.Visible = false;
                txtEnterMV.Text = "";
                divAM.Visible = false;
                string Option1 = rbtnlastOption1.SelectedValue.Trim();
                string Option2 = rbtnlastOption2.SelectedValue.Trim();
                string Option3 = rbtnlastOption3.SelectedValue.Trim();
                if (Option1 != "" && Option2 != "" && Option3 != "")
                {
                    if (Option1 == "N" && Option2 == "N" && Option3 == "N")
                    {
                        divdetails.Visible = true;
                        divAM.Visible = true;
                        rbtnlstAM.ClearSelection();
                        rbtnlstAM.Items.FindByValue("A").Selected = true;
                        ViewState["RowNumber"] = 1;
                        SetInitialRow();
                    }
                    else if (Option1 == "Y" || Option2 == "Y" || Option3 == "Y")
                    {
                        divMV.Visible = true;
                        BindMultFactor();
                    }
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
                ddlMV.ClearSelection();
                ddlReqNo.Items.Clear();
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
                ddlLandParcel.Items.Clear();
                lstLandPacel.Items.Clear();
            }
            catch (Exception ex)
            {

                throw;
            }
        }


        #region " Manuual "
        protected void rbtnlstAM_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                divMV.Visible = false;
                txtEnterMV.Text = "";
                divdetails.Visible = false;
                if (rbtnlstAM.SelectedValue.Trim() == "A")
                {

                    divdetails.Visible = true;

                    ViewState["RowNumber"] = 1;
                    SetInitialRow();
                }
                else
                {
                    divMV.Visible = true;
                    BindMultFactor();

                }

            }
            catch (Exception ex)
            {

                throw;
            }
        }

        #endregion


    }
}