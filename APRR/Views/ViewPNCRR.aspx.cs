using APRR.Utillities;
using BAL;
using DAL;

using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class ViewPNCRR : System.Web.UI.Page
    {
        Appendix1Bal objbal = new Appendix1Bal();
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
                        string ProjectID = "", DistID = "";
                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID.ToString();
                            BindDistricts();
                           // BindProjects(DistID);
                        }


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void gvPNLAO_PreRender(object sender, EventArgs e)
        {
            if (gvPNLAO.Rows.Count > 0)
            {
                gvPNLAO.UseAccessibleHeader = true;
                gvPNLAO.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvPNLAO.FooterRow.TableSection = TableRowSection.TableFooter;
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

        public void BindProjects()
        {
            DataTable dtDist = new DataTable();
            ddlProjectName.Items.Clear();

            dtDist = objbal.GetProjectsCRRPN(ddlDistrict.SelectedValue.ToString());
            if (dtDist.Rows.Count > 0)
            {
                ddlProjectName.DataSource = dtDist;
                ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlProjectName.DataValueField = "ProjectID";
                ddlProjectName.DataBind();
            }
            ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
        }
        protected void ddldistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue.ToString()!="00")
            {
                BindProjects();
                pnlgrid.Visible = false;
            }
        }
        public void BindGrid()
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlDistrict.SelectedValue.ToString()!="00")
                {




                   DataTable dt = objbal.GetPNsCRRPN(ddlDistrict.SelectedValue.ToString(), ddlProjectName.SelectedValue.ToString());
                    if (dt.Rows.Count > 0)
                    {
                        gvPNLAO.DataSource = dt;
                        gvPNLAO.DataBind();
                        gvPNLAO.HeaderRow.TableSection = TableRowSection.TableHeader;
                        pnlgrid.Visible = true;
                    }
                    else
                    {
                        gvPNLAO.DataSource = dt;
                        gvPNLAO.DataBind();
                        gvPNLAO.HeaderRow.TableSection = TableRowSection.TableHeader;
                        pnlgrid.Visible = true;
                     
                    }
                  
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        protected void ddlprojectname_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindGrid();
        }

        protected void gvPNLAO_RowDataBound(object sender, GridViewRowEventArgs e)

        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnpath");
                if (Recivedstatus.Value != "")
                {
                    HyperLink hypnlink = (HyperLink)e.Row.FindControl("hypnlink");
                    hypnlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Recivedstatus.Value); ;
                }
                HiddenField hdnflag = (HiddenField)e.Row.FindControl("hdnflag");
                if (hdnflag.Value == "Y")
                {
                    //LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "PN Approved";
                    //lb.Text = "View Notes";
                }
                else
                {
                    //LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    //lb.Text = "Add Notes";
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "Pending";
                }
            }
        }
    }
}