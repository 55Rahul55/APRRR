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
    public partial class Form1 : System.Web.UI.Page
    {
        //string ProjectId = "CRR0006";
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                //if (Session["LoginUserName"] == null)
                //{
                //    Response.Redirect("/APRR/Views/Login.aspx");
                //}
                //else
                //{
                if (!IsPostBack)
                {
                    if (Request.QueryString["t"] != "")
                    {
                        string ProjectId = Request.QueryString["t"];

                        divAG1.Visible = false;
                        divAG2.Visible = false;
                        divAG3.Visible = false;
                        divAG4.Visible = false;
                        divAG5.Visible = false;
                        divAG6.Visible = false;
                        divAG7.Visible = false;
                        divAG8.Visible = false;

                        divNonAG1.Visible = false;
                        divNonAG2.Visible = false;
                        divNonAG3.Visible = false;
                        divNonAG4.Visible = false;
                        divNonAG5.Visible = false;
                        divNonAG6.Visible = false;
                        divNonAG7.Visible = false;
                        divNonAG8.Visible = false;

                        trNonAG1.Visible = false;
                        trNonAG2.Visible = false;

                        BindReports(ProjectId);
                        lblFProjectId.Text = ProjectId;
                        lblAProjectId.Text = ProjectId;
                        lblA2ProjectId.Text = ProjectId;
                        lblA3ProjectId.Text = ProjectId;

                        lblProjectIDAG1.Text = ProjectId;
                        lblProjectIDAG2.Text = ProjectId;
                        lblProjectIDAG3.Text = ProjectId;
                        lblProjectIDAG4.Text = ProjectId;
                        lblProjectIDAG5.Text = ProjectId;

                        lblProjectIDAG6.Text = ProjectId;
                        lblProjectIDAG7.Text = ProjectId;
                        lblProjectIDAG8.Text = ProjectId;

                        lblProjectIDNAG1.Text = ProjectId;
                        lblProjectIDNAG2.Text = ProjectId;
                        lblProjectIDNAG3.Text = ProjectId;
                        lblProjectIDNAG4.Text = ProjectId;
                        lblProjectIDNAG5.Text = ProjectId;

                        lblProjectIDNAG6.Text = ProjectId;
                        lblProjectIDNAG7.Text = ProjectId;
                        lblProjectIDNAG8.Text = ProjectId;


                        // }
                    }
                }
            }

            catch (Exception)
            {

                throw;

            }
        }
        public void BindReports(string ProjectId)
        {
            try
            {
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                ds = ubal.GetAppendixReportsData(ProjectId);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    // lblName.Text = "నవీన్";
                    lblName.Text = ds.Tables[0].Rows[0]["DeptName"].ToString();
                    //lblName.Text = "";
                    lblDesignationName.Text = ds.Tables[0].Rows[0]["Designation"].ToString();
                    lblDistrict.Text = ds.Tables[0].Rows[0]["DistName"].ToString();
                    lblAcquire.Text = ds.Tables[0].Rows[0]["Acres"].ToString();
                    lblProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblFProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblAProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblA2ProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblA3ProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblNameproject.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();

                    lblProjecNameAG1.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblProjecNameAG2.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();

                    lblProjecNameAG3.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblProjecNameAG4.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblProjecNameAG5.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();

                    lblProjecNameNAG1.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblProjecNameNAG2.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblProjecNameNAG3.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblProjecNameNAG4.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblProjecNameNAG5.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();

                }
                if (ds.Tables[1].Rows.Count > 0)
                {
                    lblProject.Text = ds.Tables[1].Rows[0]["Project_Name"].ToString();
                    lblDistricName.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                    lblMandalName.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                    lblVillageName.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                    lblAreaAgri.Text = ds.Tables[1].Rows[0]["Area_Agri_Land"].ToString();
                    lblReason.Text = ds.Tables[1].Rows[0]["Reason_Agri"].ToString();
                }
                if (ds.Tables[3].Rows.Count > 0)
                {
                    lblReason2.Text = ds.Tables[3].Rows[0]["Reason_NonAgri"].ToString();
                }
                if (ds.Tables[5].Rows.Count > 0)
                {
                    lblNameOfProject.Text = ds.Tables[5].Rows[0]["NameOfProject"].ToString();
                    lblDepartment.Text = ds.Tables[5].Rows[0]["NameOfDept"].ToString();
                    lblDesignation.Text = ds.Tables[5].Rows[0]["Designation"].ToString();
                    lblPurpose.Text = ds.Tables[5].Rows[0]["PurposeOfAcquisition"].ToString();
                    lblReq1.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(1) of the Act by the GovDepartment"].ToString();
                    lblReq2.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(1)(a) to 2(1) (f) of the Act"].ToString();
                    lblReq3.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(2) (a) or (b) of the Act"].ToString();
                    lblFamilies.Text = ds.Tables[5].Rows[0]["How many families are affected as described u/s 3(c)(i) to (vi) of the Act"].ToString();
                    lblReq4.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 40 of the Act"].ToString();
                    lblGround.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 40 of the Act on what ground"].ToString();
                    lblLandacquired.Text = ds.Tables[5].Rows[0]["land to be acquired already been taken over form the owners by private negotiation"].ToString();
                    lblDate.Text = ds.Tables[5].Rows[0]["what date and on what terms"].ToString();
                    lblDateofissue.Text = ds.Tables[5].Rows[0]["Date of issue of administrative approval for the project"].ToString();
                    lblDelayReason.Text = ds.Tables[5].Rows[0]["Reasons for delay in filing requisition"].ToString();
                    lblpossession.Text = ds.Tables[5].Rows[0]["By what time possession of the land is required"].ToString();
                }

                if (ds.Tables[6].Rows.Count > 0)
                {
                    lblDeparmentLetter.Text = ds.Tables[6].Rows[0]["DeptLetterNo"].ToString();
                    lblDeptDate.Text = ds.Tables[6].Rows[0]["Dated"].ToString();
                    lblEstimateCost.Text = ds.Tables[6].Rows[0]["EstimatedCostOfProject"].ToString();
                }


                #region " AG "

                DataTable dt1 = new DataTable();
                DataTable dt2 = new DataTable();
                DataTable dt3 = new DataTable();
                DataTable dt4 = new DataTable();
                DataTable dt5 = new DataTable();
                DataTable dt6 = new DataTable();
                DataTable dt7 = new DataTable();
                DataTable dt8 = new DataTable();

                AG1.Visible = false;
                AG2.Visible = false;
                AG3.Visible = false;
                AG4.Visible = false;
                AG5.Visible = false;

                AG6.Visible = false;
                AG7.Visible = false;
                AG8.Visible = false;

                if (ds.Tables.Count > 7)  
                {
                    dt1 = ds.Tables[7];
                    dt2 = ds.Tables[8];
                    dt3 = ds.Tables[9];
                    dt4 = ds.Tables[10];
                    dt5 = ds.Tables[11];   //  12,13,14
                    dt6 = ds.Tables[12];
                    dt7 = ds.Tables[13];
                    dt8 = ds.Tables[14];
                    if (dt2.Rows.Count > 0)
                    {
                        AG1.Visible = true;
                    }
                    if (dt3.Rows.Count > 0)
                    {
                        AG2.Visible = true;
                    }
                    if (dt4.Rows.Count > 0)
                    {
                        AG3.Visible = true;
                    }
                    if (dt5.Rows.Count > 0)
                    {
                        AG4.Visible = true;
                    }
                    if (dt6.Rows.Count > 0)
                    {
                        AG5.Visible = true;
                    }
                    if (dt7.Rows.Count > 0)
                    {
                        AG6.Visible = true;
                    }
                    if (dt8.Rows.Count > 0)
                    {
                        AG7.Visible = true;
                    }

                    BindAgriculture(dt1, dt2, dt3, dt4, dt5,dt6,dt7,dt8);
                }
                #endregion

                #region " Non AG "

                DataTable dtNonAG1 = new DataTable();
                DataTable dtNonAG2 = new DataTable();
                DataTable dtNonAG3 = new DataTable();
                DataTable dtNonAG4 = new DataTable();
                DataTable dtNonAG5 = new DataTable();
                DataTable dtNonAG6 = new DataTable();
                DataTable dtNonAG7 = new DataTable();
                DataTable dtNonAG8 = new DataTable();

                NAG1.Visible = false;
                NAG2.Visible = false;
                NAG3.Visible = false;
                NAG4.Visible = false;
                NAG5.Visible = false;
                NAG6.Visible = false;
                NAG7.Visible = false;

                if (ds.Tables.Count > 14)
                {
                    //dtNonAG1 = ds.Tables[12];
                    //dtNonAG2 = ds.Tables[13];
                    //dtNonAG3 = ds.Tables[14];
                    //dtNonAG4 = ds.Tables[15];
                    //dtNonAG5 = ds.Tables[16]; // 17,18,19
                    //dtNonAG6 = ds.Tables[17];
                    //dtNonAG7 = ds.Tables[18];
                    //dtNonAG8 = ds.Tables[19];

                    dtNonAG1 = ds.Tables[15];
                    dtNonAG2 = ds.Tables[16];
                    dtNonAG3 = ds.Tables[17];
                    dtNonAG4 = ds.Tables[18];
                    dtNonAG5 = ds.Tables[19]; // 17,18,19
                    dtNonAG6 = ds.Tables[20];
                    dtNonAG7 = ds.Tables[21];
                    dtNonAG8 = ds.Tables[22];

                    if (dtNonAG1.Rows.Count > 0)
                    {
                        AG5.Visible = true;
                    }
                    if (dtNonAG2.Rows.Count > 0)
                    {
                        NAG1.Visible = true;
                    }
                    if (dtNonAG3.Rows.Count > 0)
                    {
                        NAG2.Visible = true;
                    }
                    if (dtNonAG4.Rows.Count > 0)
                    {
                        NAG3.Visible = true;
                    }
                    if (dtNonAG5.Rows.Count > 0)
                    {
                        NAG4.Visible = true;
                    }
                    if (dtNonAG6.Rows.Count > 0)
                    {
                        NAG5.Visible = true;
                    }
                    if (dtNonAG7.Rows.Count > 0)
                    {
                        NAG6.Visible = true;
                    }
                    if (dtNonAG8.Rows.Count > 0)
                    {
                        NAG7.Visible = true;
                    }

                    if (dtNonAG1.Rows.Count > 0)
                    {
                        trNonAG1.Visible = true;
                        trNonAG2.Visible = true;
                    }
                    BindNonAgriculture(dtNonAG1, dtNonAG2, dtNonAG3, dtNonAG4, dtNonAG5, dtNonAG6, dtNonAG7, dtNonAG8);
                }
                #endregion

            }
            catch (Exception)
            {

                throw;
            }

        }

        private void BindAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5, 
                                    DataTable dt6, DataTable dt7, DataTable dt8)
        {
            try
            {
                #region " AG1 "
                if (dt1.Rows.Count > 0)
                {
                    divAG1.Visible = true;
                    gvAgri1.DataSource = dt1;
                    gvAgri1.DataBind();
                }
                else
                {
                    gvAgri1.DataSource = null;
                    gvAgri1.DataBind();
                    divAG1.Visible = false;
                }

                #endregion

                #region " AG2 "
                if (dt2.Rows.Count > 0)
                {
                    divAG2.Visible = true;
                    gvAgri2.DataSource = dt2;
                    gvAgri2.DataBind();
                }
                else
                {
                    gvAgri2.DataSource = null;
                    gvAgri2.DataBind();
                    divAG2.Visible = false;
                }

                #endregion

                #region " AG3 "
                if (dt3.Rows.Count > 0)
                {
                    divAG3.Visible = true;
                    gvAgri3.DataSource = dt3;
                    gvAgri3.DataBind();
                }
                else
                {
                    gvAgri3.DataSource = null;
                    gvAgri3.DataBind();
                    divAG3.Visible = false;
                }

                #endregion

                #region " AG4 "
                if (dt4.Rows.Count > 0)
                {
                    divAG4.Visible = true;
                    gvAgri4.DataSource = dt4;
                    gvAgri4.DataBind();
                }
                else
                {
                    gvAgri4.DataSource = null;
                    gvAgri4.DataBind();
                    divAG4.Visible = false;
                }

                #endregion

                #region " AG5 "
                if (dt5.Rows.Count > 0)
                {
                    divAG5.Visible = true;
                    gvAgri5.DataSource = dt5;
                    gvAgri5.DataBind();
                }
                else
                {
                    gvAgri5.DataSource = null;
                    gvAgri5.DataBind();
                    divAG5.Visible = false;
                }

                #endregion

                #region " AG6 "
                if (dt6.Rows.Count > 0)
                {
                    divAG6.Visible = true;
                    gvAgri6.DataSource = dt6;
                    gvAgri6.DataBind();
                }
                else
                {
                    gvAgri6.DataSource = null;
                    gvAgri6.DataBind();
                    divAG6.Visible = false;
                }

                #endregion

                #region " AG7 "
                if (dt7.Rows.Count > 0)
                {
                    divAG7.Visible = true;
                    gvAgri7.DataSource = dt7;
                    gvAgri7.DataBind();
                }
                else
                {
                    gvAgri7.DataSource = null;
                    gvAgri7.DataBind();
                    divAG7.Visible = false;
                }

                #endregion

                #region " AG8 "
                if (dt8.Rows.Count > 0)
                {
                    divAG8.Visible = true;
                    gvAgri8.DataSource = dt8;
                    gvAgri8.DataBind();
                }
                else
                {
                    gvAgri8.DataSource = null;
                    gvAgri8.DataBind();
                    divAG8.Visible = false;
                }

                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindNonAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5,
                                        DataTable dt6, DataTable dt7, DataTable dt8)
        {
            try
            {
                #region " Non AG1 "
                if (dt1.Rows.Count > 0)
                {
                    divNonAG1.Visible = true;
                    gvNonAgri1.DataSource = dt1;
                    gvNonAgri1.DataBind();
                }
                else
                {
                    gvNonAgri1.DataSource = null;
                    gvNonAgri1.DataBind();
                    divNonAG1.Visible = false;
                }

                #endregion

                #region " Non AG2 "
                if (dt2.Rows.Count > 0)
                {
                    divNonAG2.Visible = true;
                    gvNonAgri2.DataSource = dt2;
                    gvNonAgri2.DataBind();
                }
                else
                {
                    gvNonAgri2.DataSource = null;
                    gvNonAgri2.DataBind();
                    divNonAG2.Visible = false;
                }

                #endregion

                #region " Non AG3 "
                if (dt3.Rows.Count > 0)
                {
                    divNonAG3.Visible = true;
                    gvNonAgri3.DataSource = dt3;
                    gvNonAgri3.DataBind();
                }
                else
                {
                    gvNonAgri3.DataSource = null;
                    gvNonAgri3.DataBind();
                    divNonAG3.Visible = false;
                }

                #endregion

                #region " Non AG4 "
                if (dt4.Rows.Count > 0)
                {
                    divNonAG4.Visible = true;
                    gvNonAgri4.DataSource = dt4;
                    gvNonAgri4.DataBind();
                }
                else
                {
                    gvNonAgri4.DataSource = null;
                    gvNonAgri4.DataBind();
                    divNonAG4.Visible = false;
                }

                #endregion

                #region " Non AG5 "
                if (dt5.Rows.Count > 0)
                {
                    divNonAG5.Visible = true;
                    gvNonAgri5.DataSource = dt5;
                    gvNonAgri5.DataBind();
                }
                else
                {
                    gvNonAgri5.DataSource = null;
                    gvNonAgri5.DataBind();
                    divNonAG5.Visible = false;
                }

                #endregion

                #region " Non AG6 "
                if (dt6.Rows.Count > 0)
                {
                    divNonAG6.Visible = true;
                    gvNonAgri6.DataSource = dt6;
                    gvNonAgri6.DataBind();
                }
                else
                {
                    gvNonAgri6.DataSource = null;
                    gvNonAgri6.DataBind();
                    divNonAG6.Visible = false;
                }

                #endregion

                #region " Non AG7 "
                if (dt7.Rows.Count > 0)
                {
                    divNonAG7.Visible = true;
                    gvNonAgri7.DataSource = dt7;
                    gvNonAgri7.DataBind();
                }
                else
                {
                    gvNonAgri7.DataSource = null;
                    gvNonAgri7.DataBind();
                    divNonAG7.Visible = false;
                }

                #endregion

                #region " Non AG8 "
                if (dt8.Rows.Count > 0)
                {
                    divNonAG8.Visible = true;
                    gvNonAgri8.DataSource = dt8;
                    gvNonAgri8.DataBind();
                }
                else
                {
                    gvNonAgri8.DataSource = null;
                    gvNonAgri8.DataBind();
                    divNonAG8.Visible = false;
                }

                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindAppendixReport2(string ProjectId)
        {
            try
            {

                UsersBAL obj = new UsersBAL();
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                ds = ubal.GetAppendixReportsData(ProjectId);

                if (ds.Tables[2].Rows.Count > 0)
                {
                    gvAgri1.DataSource = ds.Tables[2];
                    gvAgri1.DataBind();
                    //BindAgricultureStaticData();

                }
                if (ds.Tables[4].Rows.Count > 0)
                {
                    BindNonAgricultureStaticData();
                    //gvNonAgri.DataSource = ds.Tables[4];
                    //gvNonAgri.DataBind();

                }

                else
                {
                    gvAgri1.DataSource = null;
                    gvAgri1.DataBind();
                    gvNonAgri1.DataSource = null;
                    gvNonAgri1.DataBind();

                }
            }
            catch (Exception ex)
            {

                throw ex;
            }


        }
        //Agriculture
        private void BindAgricultureStaticData()
        {
            try
            {
                DataTable dtAgri = new DataTable();
                dtAgri.Columns.AddRange(new DataColumn[9] { new DataColumn("SNO"), new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                    new DataColumn("RSR_SubDivisionExtent"), new DataColumn("NameOfPattadhar"),  new DataColumn("East"),
                    new DataColumn("West"), new DataColumn("North"), new DataColumn("South")}); //




                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("4", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("5", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");

                dtAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South"); //
                dtAgri.Rows.Add("2", "12-87/B2", "2", "2", "PattadarNameTestName123", "East East East East 123", "West West West West", "North North North 123", "South South South South");




                if (dtAgri.Rows.Count > 0)
                {

                    gvAgri1.DataSource = dtAgri;
                    gvAgri1.DataBind();
                }



            }
            catch (Exception)
            {

                throw;
            }
        }
        //NonAgriculture
        private void BindNonAgricultureStaticData()
        {
            try
            {
                DataTable dtNonAgri = new DataTable();
                dtNonAgri.Columns.AddRange(new DataColumn[11] { new DataColumn("SNO"), new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                    new DataColumn("RSR_SubDivisionExtent"), new DataColumn("NameOfPattadhar"),  new DataColumn("East"),
                    new DataColumn("West"), new DataColumn("North"), new DataColumn("South"),new DataColumn("Structure_Type"),new DataColumn("Structure_Count")}); //




                dtNonAgri.Rows.Add("1", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count"); //
                dtNonAgri.Rows.Add("2", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");

                dtNonAgri.Rows.Add("3", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");
                dtNonAgri.Rows.Add("4", "12-87/A", "0.5", "1", "PattadarNameTestName", "East East East East", "West West West West", "North North North", "South South South South", "Structure Type", "Structure Count");



                if (dtNonAgri.Rows.Count > 0)
                {

                    gvNonAgri1.DataSource = dtNonAgri;
                    gvNonAgri1.DataBind();
                }



            }
            catch (Exception)
            {

                throw;
            }
        }


    }
}
