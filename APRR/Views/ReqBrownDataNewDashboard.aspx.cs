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
    public partial class ReqBrownDataNewDashboard : System.Web.UI.Page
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
                        BindReqBrownDataNew(ProjectID);
                    }
                }
            }
        }

        public void BindReqBrownDataNew(string ProjectID)
        {
            try
            {
                DataSet ds = rbal.GetBrownDataAppRequests_New(ProjectID);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdBrownData.DataSource = ds.Tables[0];
                    grdBrownData.DataBind();
                    Session["Mobileno"] = ds.Tables[0].Rows[0]["Mobile"].ToString();
                }
                else
                {
                    grdBrownData.DataSource = ds.Tables[0];
                    grdBrownData.DataBind();
                    grdBrownData.UseAccessibleHeader = true;
                    grdBrownData.HeaderRow.TableSection = TableRowSection.TableHeader;

                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
        protected void grdBrownData_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    Session["AppNo"] = tid;
                    Session["Apptype"] = "O";
                    Response.Redirect("/APRR/Views/ReqBrownDataNew.aspx?" + QStringEncDecrypt.Encrypt("apendix = " + tid));
                }
            }
            catch (Exception)
            {
                throw;
            }
        }
        protected void grdBrownData_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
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
            catch (Exception)
            {

                throw;
            }
           
        }
        protected void grdBrownData_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (grdBrownData.Rows.Count > 0)
                {
                    grdBrownData.UseAccessibleHeader = true;
                    grdBrownData.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdBrownData.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }
            
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Redirect("ReqBrownDataNew.aspx");
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}