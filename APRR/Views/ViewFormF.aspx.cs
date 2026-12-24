using APRR.Utillities;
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
    public partial class ViewFormF : System.Web.UI.Page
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
                        hfuserid.Value = portalUser.UserID.ToString();
                        if (portalUser != null)
                        {

                        }
                        BindProject();

                    }
                }
            }
            catch (Exception)
            {

            }
        }

        public void BindProject()
        {
            try
            {
                DataTable dtProj = new DataTable();
                ddlProject.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    //  [Project_Name_Get_LAO_PN_FormD]   @did @UserID
                    //ProjectID	Project_Name   (@did @UserID
                    dtProj = objbal.Get_ProjectName_From_DConsent("", hfuserid.Value);
                    if (dtProj.Rows.Count > 0)
                    {
                        ddlProject.DataSource = dtProj;
                        ddlProject.DataTextField = "Project_Name"; // ProjectID	Project_Name 	Project_Name  ProjectID	Project_Name
                        ddlProject.DataValueField = "ProjectID";
                        ddlProject.DataBind();
                    }

                }
                ddlProject.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindReq()
        {
            try
            {
                DataTable dtReq = new DataTable();
                ddlRequisition.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_RegNo_FORMF_Downloads(ddlProject.SelectedValue, hfuserid.Value, "", "");
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlRequisition.DataSource = dtReq;
                        ddlRequisition.DataTextField = "Requisition_ID"; // ProjectID	Project_Name
                        ddlRequisition.DataValueField = "Requisition_ID";
                        ddlRequisition.DataBind();
                    }
                }
                ddlRequisition.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }

        public void BindFormc()
        {
            try
            {
                DataTable dtReq = new DataTable();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_FormC_FORMF_Download(ddlProject.SelectedValue, hfuserid.Value, "", ddlRequisition.SelectedValue.ToString());
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlfromc.DataSource = dtReq;
                        ddlfromc.DataTextField = "PNID"; // ProjectID	Project_Name
                        ddlfromc.DataValueField = "PNID";
                        ddlfromc.DataBind();
                    }
                }
                ddlfromc.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }
        public void BindGrid()
        {
            if ( ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00")
            {
                DataTable dt = objbal.Get_Agri_NonAgri_FORM_F_Download(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), "", ddlfromc.SelectedValue.ToString());
                if (dt.Rows.Count > 0)
                {
                   
                    gvAGFinal.DataSource = dt;
                    gvAGFinal.DataBind();
                    pnlform.Visible = true;
                  
                }
                else
                {
                  
                    gvAGFinal.DataSource = dt;
                    gvAGFinal.DataBind();
                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                    pnlform.Visible = true;
                }
            }
            else
            {
                pnlform.Visible = false;
            }
        }
        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00")
                {
                    BindReq();
                    ddlfromc.Items.Clear();
                    pnlform.Visible = false;
                }
            }
            catch (Exception)
            {


            }
        }

        protected void ddlRequisition_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00")
                {
                    ddlfromc.Items.Clear();
                    BindFormc();
                    pnlform.Visible = false;
                }
                else
                {
                    pnlform.Visible = false;
                }
                //  BindGrid();

            }
            catch (Exception ex)
            {


                throw;
            }
        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlRequisition.Items.Clear();
            ddlfromc.Items.Clear();
            pnlform.Visible = false;
        }
        protected void ddlfromc_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindGrid();
            }
            catch (Exception)
            {


            }
        }
        protected void gvAGFinal_PreRender(object sender, EventArgs e)
        {
            if (gvAGFinal.Rows.Count > 0)
            {
                gvAGFinal.UseAccessibleHeader = true;
                gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void gvAGFinal_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnpath");
                HiddenField hdnddpath = (HiddenField)e.Row.FindControl("hdnddpath");
                if (Recivedstatus.Value != "")
                {
                    HyperLink hypnlink = (HyperLink)e.Row.FindControl("hypnlink");
                    hypnlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Recivedstatus.Value);


                }
                if (hdnddpath.Value != "")
                {
                    HyperLink hyddlink = (HyperLink)e.Row.FindControl("hyddlink");
                    hyddlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnddpath.Value);


                }
            }
            }
    }
}