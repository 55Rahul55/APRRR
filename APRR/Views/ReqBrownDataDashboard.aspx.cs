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
    public partial class ReqBrownDataDashboard : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        protected void Page_Load(object sender, EventArgs e)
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
                    //Session["AppNo"] = "2023515";
                    // ReqBrownDataExistingNew -- New Button
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    string ProjectID = "", DistID = "";
                    if (portalUser != null)
                    {
                        Session.Remove("Apptype");
                        Session.Remove("AppNo");
                        hfuserid.Value = portalUser.UserID.ToString();
                        hfrole.Value = portalUser.RoleID.ToString();
                        ProjectID = portalUser.ProjectID.ToString();
                        DistID = portalUser.District_ID;
                        BindReqBrownData(ProjectID);
                    }
                }
            }
        }

        public void BindReqBrownData(string ProjectID)
        {
            try
            {
                DataSet ds = rbal.GetBrownDataAppRequests(ProjectID);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdReqReport.DataSource = ds.Tables[0];
                    grdReqReport.DataBind();
                    Session["Mobileno"] = ds.Tables[0].Rows[0]["Mobile"].ToString();
                }
                else
                {
                    grdReqReport.DataSource = ds.Tables[0];
                    grdReqReport.DataBind();
                    grdReqReport.UseAccessibleHeader = true;
                    grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;

                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    Session["AppNo"] = tid;
                    Session["Apptype"] = "O";
                    Response.Redirect("/APRR/Views/ReqBrownDataExistingNew.aspx?" + QStringEncDecrypt.Encrypt("apendix = " + tid));
                }
            }
            catch (Exception)
            {
                throw;
            }
        }
        protected void grdReqReport_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnstatus");
                if (Recivedstatus.Value == "N")
                {
                    LinkButton lnkupdate = (LinkButton)e.Row.FindControl("lnkupdate");

                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "Not Submitted";
                }
                if (Recivedstatus.Value == "Y")
                {
                    LinkButton lnkupdate = (LinkButton)e.Row.FindControl("lnkupdate");
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "Submitted";
                }
            }
        }
        protected void grdReqReport_PreRender(object sender, EventArgs e)
        {
            if (grdReqReport.Rows.Count > 0)
            {
                grdReqReport.UseAccessibleHeader = true;
                grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Redirect("ReqBrownDataExistingNew.aspx");
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}