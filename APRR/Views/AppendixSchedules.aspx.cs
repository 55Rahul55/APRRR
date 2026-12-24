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
    public partial class AppendixSchedules : System.Web.UI.Page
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

                        string ProjectID = string.Empty, Createdbyid=string.Empty;
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                        string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                        if (QueryStringparameters != null)
                        {
                            ProjectID = QueryStringparameters[0].Split('=')[1];
                            Createdbyid = QueryStringparameters[1].Split('=')[1];
                            //ddlProjectName.ClearSelection();
                            //ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                            //ddlProjectName.Enabled = false;
                            BindProjects();
                            BindDistricts();
                            string DistID = "";
                            if (portalUser != null)
                            {
                                hfuserid.Value = portalUser.UserID.ToString();
                                hfrole.Value = portalUser.RoleID.ToString();
                                //ProjectID = portalUser.ProjectID.ToString();
                                DistID = portalUser.District_ID;
                            }
                            ddlDistrict.ClearSelection();
                            ddlDistrict.Items.FindByValue(DistID).Selected = true;
                            ddlDistrict.Enabled = false;
                            ddlProjectName.ClearSelection();
                            ddlProjectName.Items.FindByValue(Createdbyid).Selected = true;
                            ddlProjectName.Enabled = false;

                            BindAppendix1ADetails(ProjectID);

                            BindSavedDetailsNonAG(ProjectID);
                        }
                        else
                        {

                        }
                  
                     
                    
                   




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
                        //    //ddlProjectName.ClearSelection();
                        //    //ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                        //    //ddlProjectName.Enabled = false;

                        //}

                    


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


        #region " Agriculture "

        private void BindAppendix1ADetails(string ProjectID)
        {
            try
            {
                divDetails.Visible = true;

                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1ADetails(ProjectID.Trim());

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
                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();
                    
                }
                else
                {
                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();

                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                }

            }
            catch (Exception ex)
            {

                throw;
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


        #endregion

        #region " Non Agriculture "


        private void BindSavedDetailsNonAG(string ProjectID)
        {
            try
            {
                divDetails.Visible = true;
                
                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1BDetails(ProjectID.Trim());


               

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

                    
                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DistrictID"].ToString()))
                    {
                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(dtAG.Rows[0]["DistrictID"].ToString().Trim()).Selected = true;
                        //ddlDistrict.Enabled = false;
                    }


                }
                if (dtAGChild.Rows.Count > 0)
                {
                   

                    ViewState["AGbody"] = dtAGChild;
                    gvNonAGFinal.DataSource = dtAGChild;
                    gvNonAGFinal.DataBind();
                }
                else
                {
                    gvNonAGFinal.DataSource = dtAGChild;
                    gvNonAGFinal.DataBind();

                    gvNonAGFinal.UseAccessibleHeader = true;
                    gvNonAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                }

                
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
               
                gvNonAGFinal.DataSource = dt;
                gvNonAGFinal.DataBind();

            }
            catch (Exception ex)
            {

            }
        }

       


        decimal TotAreaUnderRequisitionNonAG = 0;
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

                    TotAreaUnderRequisitionNonAG += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "AreaUnderRequisition"));
                }
            }
            catch (Exception ex)
            {

            }

        }

        #endregion































    }
}