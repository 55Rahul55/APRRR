using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class LAProceedings : System.Web.UI.Page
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

                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string ProjectID = "", DistID = "";

                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";


                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }
                        BindProjects();
                        BindReports("PN202212120095");
                        BindLAOReports("CRR00048", "5", "PN202212120095", "", "DD202212120020");
                        BindCalc("5", "CRR00048", "202212000073", "PN202212120095", "DD202212120020");
                        BindValu("5", "CRR00048", "202212000073", "PN202212120095", "DD202212120020");



                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
         
        }
        public void BindCalc(string Distid, string projectid, string Appid, string PIN, string DDID)
        {
            UsersBAL objbal = new UsersBAL();
            DataSet ds=  objbal.GetCalc(Distid, projectid, Appid, PIN, DDID);
            if (ds.Tables[0].Rows.Count>0)
            {
                Grdcalc.DataSource = ds.Tables[0];
                Grdcalc.DataBind();
            }
        }

        public void BindValu(string Distid, string projectid, string Appid, string PIN, string DDID)
        {
            UsersBAL objbal = new UsersBAL();
            DataSet ds = objbal.GetVal(Distid, projectid, Appid, PIN, DDID);
            if (ds.Tables[0].Rows.Count > 0)
            {
                GrdVal.DataSource = ds.Tables[0];
                GrdVal.DataBind();
            }
        }
        public void BindReports(string pnid)
        {
            try
            {

                UsersBAL objbal = new UsersBAL();
                DataSet ds = new DataSet();

                ds = objbal.GetPNData(pnid);
                //if (dtData.Tables[0].Rows.Count > 0)
                //{
                //    //divAG1.Visible = true;
                //    gvAgri1.DataSource = dtData.Tables[0];
                //    gvAgri1.DataBind();
                //}
                //else
                //{
                //    gvAgri1.Visible = false;
                //}



                #region " AG "

                DataTable dt1 = new DataTable();
                DataTable dt2 = new DataTable();
                DataTable dt3 = new DataTable();
                DataTable dt4 = new DataTable();
                DataTable dt5 = new DataTable();

                //AG1.Visible = false;
                //AG2.Visible = false;
                //AG3.Visible = false;
                //AG4.Visible = false;
                //AG5.Visible = false;

                if (ds.Tables.Count > 4)
                {
                    dt1 = ds.Tables[0];
                    dt2 = ds.Tables[1];
                    dt3 = ds.Tables[2];
                    dt4 = ds.Tables[3];
                    dt5 = ds.Tables[4];
                    //if (dt2.Rows.Count > 0)
                    //{
                    //    AG1.Visible = true;
                    //}
                    //if (dt3.Rows.Count > 0)
                    //{
                    //    AG2.Visible = true;
                    //}
                    //if (dt4.Rows.Count > 0)
                    //{
                    //    AG3.Visible = true;
                    //}
                    //if (dt5.Rows.Count > 0)
                    //{
                    //    AG4.Visible = true;
                    //}

                    BindAgriculture(dt1, dt2, dt3, dt4, dt5);
                }
                #endregion

                #region " Non AG "

                DataTable dtNonAG1 = new DataTable();
                DataTable dtNonAG2 = new DataTable();
                DataTable dtNonAG3 = new DataTable();
                DataTable dtNonAG4 = new DataTable();
                DataTable dtNonAG5 = new DataTable();

                //NAG1.Visible = false;
                //NAG2.Visible = false;
                //NAG3.Visible = false;
                //NAG4.Visible = false;

                if (ds.Tables.Count > 9)
                {
                    dtNonAG1 = ds.Tables[5];
                    dtNonAG2 = ds.Tables[6];
                    dtNonAG3 = ds.Tables[7];
                    dtNonAG4 = ds.Tables[8];
                    dtNonAG5 = ds.Tables[9];

                    //if (dtNonAG1.Rows.Count > 0)
                    //{
                    //    AG5.Visible = true;
                    //}
                    //if (dtNonAG2.Rows.Count > 0)
                    //{
                    //    NAG1.Visible = true;
                    //}
                    //if (dtNonAG3.Rows.Count > 0)
                    //{
                    //    NAG2.Visible = true;
                    //}
                    //if (dtNonAG4.Rows.Count > 0)
                    //{
                    //    NAG3.Visible = true;
                    //}
                    //if (dtNonAG5.Rows.Count > 0)
                    //{
                    //    NAG4.Visible = true;
                    //}

                    //if (dtNonAG1.Rows.Count > 0)
                    //{
                    //    trNonAG1.Visible = true;
                    //    trNonAG2.Visible = true;
                    //}
                    BindNonAgriculture(dtNonAG1, dtNonAG2, dtNonAG3, dtNonAG4, dtNonAG5);
                }
                #endregion



            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }


        private void BindAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        {
            try
            {
                #region " AG1 "
                if (dt1.Rows.Count > 0)
                {
                   // divAG1.Visible = true;
                    gvAgri1.DataSource = dt1;
                    gvAgri1.DataBind();
                }
                else
                {
                    gvAgri1.DataSource = null;
                    gvAgri1.DataBind();
                  //  divAG1.Visible = false;
                }

                #endregion

                //#region " AG2 "
                //if (dt2.Rows.Count > 0)
                //{
                //    divAG2.Visible = true;
                //    gvAgri2.DataSource = dt2;
                //    gvAgri2.DataBind();
                //}
                //else
                //{
                //    gvAgri2.DataSource = null;
                //    gvAgri2.DataBind();
                //    divAG2.Visible = false;
                //}

                //#endregion

                //#region " AG3 "
                //if (dt3.Rows.Count > 0)
                //{
                //    divAG3.Visible = true;
                //    gvAgri3.DataSource = dt3;
                //    gvAgri3.DataBind();
                //}
                //else
                //{
                //    gvAgri3.DataSource = null;
                //    gvAgri3.DataBind();
                //    divAG3.Visible = false;
                //}

                //#endregion

                //#region " AG4 "
                //if (dt4.Rows.Count > 0)
                //{
                //    divAG4.Visible = true;
                //    gvAgri4.DataSource = dt4;
                //    gvAgri4.DataBind();
                //}
                //else
                //{
                //    gvAgri4.DataSource = null;
                //    gvAgri4.DataBind();
                //    divAG4.Visible = false;
                //}

                //#endregion

                //#region " AG5 "
                //if (dt5.Rows.Count > 0)
                //{
                //    divAG5.Visible = true;
                //    gvAgri5.DataSource = dt5;
                //    gvAgri5.DataBind();
                //}
                //else
                //{
                //    gvAgri5.DataSource = null;
                //    gvAgri5.DataBind();
                //    divAG5.Visible = false;
                //}

                //#endregion
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindNonAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        {
            try
            {
                #region " Non AG1 "
                if (dt1.Rows.Count > 0)
                {
                    //divNonAG1.Visible = true;
                    //gvNonAgri1.DataSource = dt1;
                    //gvNonAgri1.DataBind();
                }
                else
                {
                    //gvNonAgri1.DataSource = null;
                    //gvNonAgri1.DataBind();
                    //divNonAG1.Visible = false;
                }

                #endregion

                #region " Non AG2 "
                if (dt2.Rows.Count > 0)
                {
                    //divNonAG2.Visible = true;
                    //gvNonAgri2.DataSource = dt2;
                    //gvNonAgri2.DataBind();
                }
                else
                {
                    //gvNonAgri2.DataSource = null;
                    //gvNonAgri2.DataBind();
                    //divNonAG2.Visible = false;
                }

                #endregion

                #region " Non AG3 "
                if (dt3.Rows.Count > 0)
                {
                    //divNonAG3.Visible = true;
                    //gvNonAgri3.DataSource = dt3;
                    //gvNonAgri3.DataBind();
                }
                else
                {
                    //gvNonAgri3.DataSource = null;
                    //gvNonAgri3.DataBind();
                    //divNonAG3.Visible = false;
                }

                #endregion

                #region " Non AG4 "
                if (dt4.Rows.Count > 0)
                {
                    //divNonAG4.Visible = true;
                    //gvNonAgri4.DataSource = dt4;
                    //gvNonAgri4.DataBind();
                }
                else
                {
                    //gvNonAgri4.DataSource = null;
                    //gvNonAgri4.DataBind();
                    //divNonAG4.Visible = false;
                }

                #endregion

                #region " Non AG5 "
                if (dt5.Rows.Count > 0)
                {
                    //divNonAG5.Visible = true;
                    //gvNonAgri5.DataSource = dt5;
                    //gvNonAgri5.DataBind();
                }
                else
                {
                    //gvNonAgri5.DataSource = null;
                    //gvNonAgri5.DataBind();
                    //divNonAG5.Visible = false;
                }

                #endregion
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindLAOReports(string ProjectID, string DistId, string pnid, string idk, string Autoddid)

        {
            try
            {
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
               
              

                ds = ubal.GetAppendixReportsDataLAO(ProjectID, DistId, pnid, Autoddid);
              

                #region " AG "

                DataTable dt1 = new DataTable();
                DataTable dt2 = new DataTable();
                DataTable dt3 = new DataTable();
                DataTable dt4 = new DataTable();
                DataTable dt5 = new DataTable();

             
                if (ds.Tables.Count > 7)
                {
                    dt1 = ds.Tables[7];
                    dt2 = ds.Tables[8];
                    dt3 = ds.Tables[9];
                    dt4 = ds.Tables[10];
                    dt5 = ds.Tables[11];
                  

                    BindAgricultureDD(dt1, dt2, dt3, dt4, dt5);
                }
                #endregion

                #region " Non AG "

                DataTable dtNonAG1 = new DataTable();
                DataTable dtNonAG2 = new DataTable();
                DataTable dtNonAG3 = new DataTable();
                DataTable dtNonAG4 = new DataTable();
                DataTable dtNonAG5 = new DataTable();

               // NAG1div.Visible = false;
                //NAG2div.Visible = false;
                //NAG3div.Visible = false;
                //NAG4div.Visible = false;
                //NAG5div.Visible = false;

                if (ds.Tables.Count > 11)
                {
                    dtNonAG1 = ds.Tables[12];
                    dtNonAG2 = ds.Tables[13];
                    dtNonAG3 = ds.Tables[14];
                    dtNonAG4 = ds.Tables[15];
                    dtNonAG5 = ds.Tables[16];

                    //if (dtNonAG1.Rows.Count > 0)
                    //{
                    //    NAG1div.Visible = true;
                    //    divNonAG1.Visible = true;
                    //}
                    //if (dtNonAG2.Rows.Count > 0)
                    //{
                    //    NAG2div.Visible = true;
                    //    divNonAG2.Visible = true;
                    //}
                    //if (dtNonAG3.Rows.Count > 0)
                    //{
                    //    NAG3div.Visible = true;
                    //    divNonAG3.Visible = true;
                    //}
                    //if (dtNonAG4.Rows.Count > 0)
                    //{
                    //    NAG4div.Visible = true;
                    //    divNonAG4.Visible = true;
                    //}
                    //if (dtNonAG5.Rows.Count > 0)
                    //{
                    //    NAG5div.Visible = true;
                    //    divNonAG5.Visible = true;
                    //}


                    BindNonAgriculture(dtNonAG1, dtNonAG2, dtNonAG3, dtNonAG4, dtNonAG5);
                }
                #endregion
                #region " Abstract Report "


                if (ds.Tables[17].Rows.Count > 0)
                {
                    //Abstractdiv.Visible = true;
                    //divgvAbstract.Visible = true;
                    //gvAbstract.DataSource = ds.Tables[17];
                    //gvAbstract.DataBind();
                    //lblDistrictCol1.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                    //lblMandal.Text = ds.Tables[17].Rows[0]["MandalName"].ToString();
                    //lblVillage.Text = ds.Tables[17].Rows[0]["VillageName"].ToString();
                    //lblDistrictCol2.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                    //lblDistrictColname.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                    //lblDistrictName.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                    //lblDistrict2.Text = ds.Tables[17].Rows[0]["DistName"].ToString();

                }
                else
                {
                    //gvAbstract.Visible = false;
                    ////Abstractdiv.Visible = false;
                    ////divgvAbstract.Visible = false;
                    //gvAbstract.DataSource = null;
                    //gvAbstract.DataBind();
                }
                #endregion




            }
            catch (Exception)
            {

                throw;
            }

        }

        private void BindAgricultureDD(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        {
            try
            {
                #region " AG1 "
                if (dt1.Rows.Count > 0)
                {

                    grdDD.DataSource = dt1;
                    grdDD.DataBind();
                }
                else
                {
                    grdDD.DataSource = null;
                    grdDD.DataBind();
                 
                }

                #endregion

                #region " AG2 "
               

                #endregion

            
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindNonAgricultureDD(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        {
            try
            {
                //#region " Non AG1 "
                //if (dt1.Rows.Count > 0)
                //{
                //    divNonAG1.Visible = true;
                //    gvNonAgri1.DataSource = dt1;
                //    gvNonAgri1.DataBind();
                //}
                //else
                //{
                //    gvNonAgri1.DataSource = null;
                //    gvNonAgri1.DataBind();
                //    divNonAG1.Visible = false;
                //}

                //#endregion

                //#region " Non AG2 "
                //if (dt2.Rows.Count > 0)
                //{
                //    divNonAG2.Visible = true;
                //    gvNonAgri2.DataSource = dt2;
                //    gvNonAgri2.DataBind();
                //}
                //else
                //{
                //    gvNonAgri2.DataSource = null;
                //    gvNonAgri2.DataBind();
                //    divNonAG2.Visible = false;
                //}

                //#endregion

                //#region " Non AG3 "
                //if (dt3.Rows.Count > 0)
                //{
                //    divNonAG3.Visible = true;
                //    gvNonAgri3.DataSource = dt3;
                //    gvNonAgri3.DataBind();
                //}
                //else
                //{
                //    gvNonAgri3.DataSource = null;
                //    gvNonAgri3.DataBind();
                //    divNonAG3.Visible = false;
                //}

                //#endregion

                //#region " Non AG4 "
                //if (dt4.Rows.Count > 0)
                //{
                //    divNonAG4.Visible = true;
                //    gvNonAgri4.DataSource = dt4;
                //    gvNonAgri4.DataBind();
                //}
                //else
                //{
                //    gvNonAgri4.DataSource = null;
                //    gvNonAgri4.DataBind();
                //    divNonAG4.Visible = false;
                //}

                //#endregion

                //#region " Non AG5 "
                //if (dt5.Rows.Count > 0)
                //{
                //    divNonAG5.Visible = true;
                //    gvNonAgri5.DataSource = dt5;
                //    gvNonAgri5.DataBind();
                //}
                //else
                //{
                //    gvNonAgri5.DataSource = null;
                //    gvNonAgri5.DataBind();
                //    divNonAG5.Visible = false;
                //}

              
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

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetProjectsAwardFormIX(hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlProjectName.DataValueField = "ProjectID";
                        ddlProjectName.DataBind();
                    }
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));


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
                    dtDist = objbal.GetRequisitionNoAwardFormIX(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlReqNo.DataSource = dtDist;
                        ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlReqNo.DataValueField = "Registration_ID";
                        ddlReqNo.DataBind();
                    }
                }
                ddlReqNo.Items.Insert(0, new ListItem("Select", "00"));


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
                    dtDist = objbal.GetPNIDAwardFormIX(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlPN.DataSource = dtDist;
                        ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlPN.DataValueField = "PNID";
                        ddlPN.DataBind();
                    }
                }
                ddlPN.Items.Insert(0, new ListItem("Select", "00"));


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
                    dtDist = objbal.GetDDProceedings(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                        ddlPN.SelectedValue.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlDDID.DataSource = dtDist;
                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlDDID.DataValueField = "DDID";
                        ddlDDID.DataBind();
                    }
                }
                ddlDDID.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindReqNo();
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
            }
            else
            {
                ddlReqNo.Items.Clear();
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
            }

        }

        protected void ddlReqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00")
            {
                BindPNID();
                ddlDDID.Items.Clear();
            }
        }

        protected void ddlPN_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00")
            {
                BindDDID();

            }
        }

        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString()!="00")
            {
                //BindReports("PN202212120095");
                //BindLAOReports("CRR00048", "5", "PN202212120095", "", "DD202212120020");
                //BindCalc("5", "CRR00048", "202212000073", "PN202212120095", "DD202212120020");
                //BindValu("5", "CRR00048", "202212000073", "PN202212120095", "DD202212120020");


            }
        }
    }
}