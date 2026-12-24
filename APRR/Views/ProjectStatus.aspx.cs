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
    public partial class ProjectStatus : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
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
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }
                        BindProjects();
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

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.Get_All_ApprovedProjects();
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name";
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
        public void BindRequisitionID(string ProjectID)
        {
            try
            {
                DataTable dtDist = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                dtDist = objbal.Get_ApprovedProjectwise_ReqNo(ProjectID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlRequisitonNo.DataSource = dtDist;
                    ddlRequisitonNo.DataTextField = "Registration_ID"; // ProjectID	Project_Name
                    ddlRequisitonNo.DataValueField = "Registration_ID";
                    ddlRequisitonNo.DataBind();
                }
                ddlRequisitonNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        //public void BindProjectWiseReport(string ProjectID)
        //{
        //    try
        //    {
        //        DataTable dtDist = new DataTable();
        //        dtDist = objbal.GetProjectwiseSHReport(ProjectID);
        //        if (dtDist.Rows.Count > 0)
        //        {
        //            grdProjectStatus.DataSource = dtDist;
        //            grdProjectStatus.DataBind();
        //            grdProjectStatus.UseAccessibleHeader = true;
        //            grdProjectStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
        //            grdProjectStatus.FooterRow.TableSection = TableRowSection.TableFooter;
        //        }
        //        else
        //        {
        //            grdProjectStatus.DataSource = dtDist;
        //            grdProjectStatus.DataBind();

        //        }


        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
        protected void BindProjectStatus(string ProjectId, string ReqNo)
        {
            try
            {
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetProjectStatus(ProjectId, ReqNo);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string UserStatus = ds.Tables[0].Rows[0]["UserStatus"].ToString();
                    if (UserStatus == "Y")
                    {
                        lblUserStatus.Text = "Submitted";
                    }
                    else
                    {
                        lblUserStatus.Text = "Not Submitted";
                    }
                }
                if (ds.Tables[1].Rows.Count > 0)
                {
                    grdProjectStatus.DataSource = ds.Tables[1];
                    grdProjectStatus.DataBind();
                    grdProjectStatus.UseAccessibleHeader = true;
                    grdProjectStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdProjectStatus.FooterRow.TableSection = TableRowSection.TableFooter;
                }
                else
                {
                    grdProjectStatus.DataSource = ds.Tables[1];
                    grdProjectStatus.DataBind();
                    grdProjectStatus.UseAccessibleHeader = true;
                    grdProjectStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                if (ds.Tables[2].Rows.Count > 0)
                {
                    string ReqStatus = ds.Tables[2].Rows[0]["Reqstatus"].ToString();
                    if (!ReqStatus.Contains("Pending"))
                    {
                        lblReqStatus.Text = ReqStatus;
                        divPanel1.Visible = true;
                        pnlallgrid.Visible = true;
                    }
                    else
                    {
                        lblReqStatus.Text = ReqStatus;
                        divPanel1.Visible = false;
                        pnlallgrid.Visible = false;
                    }
                }
                if (ds.Tables[3].Rows.Count > 0)
                {
                    //SPLFLAG LAOFLAG DTAHFLAG RIFLAG DIOSFLAG SurveyFLAG DEOFLAG
                    string SPLFLAG = ds.Tables[3].Rows[0]["SPLFLAG"].ToString();
                    if (SPLFLAG.Trim() == "N")
                    {
                        lblAppointStatus.Text = "No";
                        lblform.Visible = false;
                        lblUserID.Text = "";
                    }
                    else
                    {
                        lblAppointStatus.Text = "Yes";
                        lblform.Visible = true;
                        lblUserID.Text = SPLFLAG;
                    }
                }
                #region FlagsCode
                //if (ds.Tables[4].Rows.Count > 0)
                //{
                //    string LAOFLAG = ds.Tables[4].Rows[0]["LAOFLAG"].ToString();
                //    if (LAOFLAG.Trim() == "N")
                //    {
                //        lblAppointStatus.Text = "No";
                //        lblform.Visible = false;
                //        lblUserID.Text = "";
                //    }
                //    else
                //    {
                //        lblAppointStatus.Text = "Yes";
                //        lblform.Visible = true;
                //        lblUserID.Text = LAOFLAG;
                //    }
                //}



                //if (ds.Tables[5].Rows.Count > 0)
                //{
                //    string DTAHFLAG = ds.Tables[5].Rows[0]["DTAHFLAG"].ToString();
                //    if (DTAHFLAG.Trim() == "N")
                //    {
                //        lblAppointStatus.Text = "No";
                //        lblform.Visible = false;
                //        lblUserID.Text = "";
                //    }
                //    else
                //    {
                //        lblAppointStatus.Text = "Yes";
                //        lblform.Visible = true;
                //        lblUserID.Text = DTAHFLAG;
                //    }
                //}
                //if (ds.Tables[6].Rows.Count > 0)
                //{
                //    string RIFLAG = ds.Tables[6].Rows[0]["RIFLAG"].ToString();
                //    if (RIFLAG.Trim() == "N")
                //    {

                //        lblAppointStatus.Text = "No";
                //        lblform.Visible = false;
                //        lblUserID.Text = "";
                //    }
                //    else
                //    {
                //        lblAppointStatus.Text = "Yes";
                //        lblform.Visible = true;
                //        lblUserID.Text = RIFLAG;
                //    }
                //}



                //if (ds.Tables[7].Rows.Count > 0)
                //{
                //    string DIOSFLAG = ds.Tables[7].Rows[0]["DIOSFLAG"].ToString();
                //    if (DIOSFLAG.Trim() == "N")
                //    {
                //        lblAppointStatus.Text = "No";
                //        lblform.Visible = false;
                //        lblUserID.Text = "";
                //    }
                //    else
                //    {
                //        lblAppointStatus.Text = "Yes";
                //        lblform.Visible = true;
                //        lblUserID.Text = DIOSFLAG;
                //    }
                //}
                //if (ds.Tables[8].Rows.Count > 0)
                //{
                //    string SurveyFLAG = ds.Tables[8].Rows[0]["SurveyFLAG"].ToString();
                //    if (SurveyFLAG.Trim() == "N")
                //    {
                //        lblAppointStatus.Text = "No";
                //        lblform.Visible = false;
                //        lblUserID.Text = "";
                //    }
                //    else
                //    {
                //        lblAppointStatus.Text = "Yes";
                //        lblform.Visible = true;
                //        lblUserID.Text = SurveyFLAG;
                //    }
                //}
                //if (ds.Tables[9].Rows.Count > 0)
                //{
                //    string DEOFLAG = ds.Tables[9].Rows[0]["DEOFLAG"].ToString();
                //    if (DEOFLAG.Trim() == "N")
                //    {
                //        lblAppointStatus.Text = "No";
                //        lblform.Visible = false;
                //        lblUserID.Text = "";
                //    }
                //    else
                //    {
                //        lblAppointStatus.Text = "Yes";
                //        lblform.Visible = true;
                //        lblUserID.Text = DEOFLAG;
                //    }
                // }
                #endregion
                //Code
                #region AllGrids
                if (ds.Tables[11].Rows.Count > 0)
                {
                    grdReqStatus.DataSource = ds.Tables[11];
                    grdReqStatus.DataBind();
                    grdReqStatus.UseAccessibleHeader = true;
                    grdReqStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdReqStatus.FooterRow.TableSection = TableRowSection.TableFooter;

                }
                else
                {
                    grdReqStatus.DataSource = ds.Tables[11];
                    grdReqStatus.DataBind();
                    grdReqStatus.UseAccessibleHeader = true;
                    grdReqStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                if (ds.Tables[12].Rows.Count > 0)
                {
                    grdPNStatus.DataSource = ds.Tables[12];
                    grdPNStatus.DataBind();
                    grdPNStatus.UseAccessibleHeader = true;
                    grdPNStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdPNStatus.FooterRow.TableSection = TableRowSection.TableFooter;

                }
                else
                {
                    grdPNStatus.DataSource = ds.Tables[12];
                    grdPNStatus.DataBind();
                    grdPNStatus.UseAccessibleHeader = true;
                    grdPNStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                if (ds.Tables[13].Rows.Count > 0)
                {
                    grdDDStatus.DataSource = ds.Tables[13];
                    grdDDStatus.DataBind();
                    grdDDStatus.UseAccessibleHeader = true;
                    grdDDStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdDDStatus.FooterRow.TableSection = TableRowSection.TableFooter;

                }
                else
                {
                    grdDDStatus.DataSource = ds.Tables[13];
                    grdDDStatus.DataBind();
                    grdDDStatus.UseAccessibleHeader = true;
                    grdDDStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                #endregion
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void ddlRequisitonNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlRequisitonNo.SelectedValue.ToString() != "00")
                {
                    MainPanel.Visible = true;
                    //BindProjectWiseReport(ddlProjectName.SelectedValue.Trim());
                    BindProjectStatus(ddlProjectName.SelectedValue.Trim(), ddlRequisitonNo.SelectedValue.Trim());
                }
                else
                {
                    MainPanel.Visible = false;
                }

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue != "00")
                {
                    MainPanel.Visible = false;
                    BindRequisitionID(ddlProjectName.SelectedValue.Trim());
                }
                else
                {
                    ddlRequisitonNo.Items.Clear();
                    MainPanel.Visible = false;
                }

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        protected void grdReqStatus_PreRender(object sender, EventArgs e)
        {
            if (grdReqStatus.Rows.Count > 0)
            {
                grdReqStatus.UseAccessibleHeader = true;
                grdReqStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReqStatus.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void grdProjectStatus_PreRender(object sender, EventArgs e)
        {
            if (grdProjectStatus.Rows.Count > 0)
            {
                grdProjectStatus.UseAccessibleHeader = true;
                grdProjectStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdProjectStatus.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void grdPNStatus_PreRender(object sender, EventArgs e)
        {
            if (grdPNStatus.Rows.Count > 0)
            {
                grdPNStatus.UseAccessibleHeader = true;
                grdPNStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdPNStatus.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void grdDDStatus_PreRender(object sender, EventArgs e)
        {
            if (grdDDStatus.Rows.Count > 0)
            {
                grdDDStatus.UseAccessibleHeader = true;
                grdDDStatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdDDStatus.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }
    }
}