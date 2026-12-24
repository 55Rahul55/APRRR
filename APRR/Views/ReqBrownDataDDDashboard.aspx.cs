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
    public partial class ReqBrownDataDDDashboard : System.Web.UI.Page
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
                        Session.Remove("BrownDataPNID");
                            //Session["BrownDataPNID"]
                        hfuserid.Value = portalUser.UserID.ToString();
                        hfrole.Value = portalUser.RoleID.ToString();
                        ProjectID = portalUser.ProjectID.ToString();
                        DistID = portalUser.District_ID;
                        BindReqBrownData(ProjectID, hfuserid.Value);
                    }
                }
            }
        }

        public void BindReqBrownData(string ProjectID, string UserID)
        {
            try
            {
                DataSet ds = rbal.GetBrownDataAppExisting_DDRequests(ProjectID, UserID);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdBrownDDData.DataSource = ds.Tables[0];
                    grdBrownDDData.DataBind();
                    Session["Mobileno"] = ds.Tables[0].Rows[0]["Mobile"].ToString();
                }
                else
                {
                    grdBrownDDData.DataSource = ds.Tables[0];
                    grdBrownDDData.DataBind();
                    grdBrownDDData.UseAccessibleHeader = true;
                    grdBrownDDData.HeaderRow.TableSection = TableRowSection.TableHeader;

                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
        protected void grdBrownDDData_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();

                    HiddenField hdnstatus = (HiddenField)row.FindControl("hdnstatus");
                    if(hdnstatus.Value.Trim() == "Y")
                    {
                        Label lblPNID = (Label)row.FindControl("lblPNID");
                        Session["BrownDataPNID"] = lblPNID.Text.Trim();
                    }

                    Session["AppNo"] = tid;
                    Session["Apptype"] = "O";
                    Response.Redirect("/APRR/Views/ReqBrownDataExistingNewDD.aspx?" + QStringEncDecrypt.Encrypt("apendix = " + tid));
                }
            }
            catch (Exception)
            {
                throw;
            }
        }
        protected void grdBrownDDData_RowDataBound(object sender, GridViewRowEventArgs e)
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
        protected void grdBrownDDData_PreRender(object sender, EventArgs e)
        {
            if (grdBrownDDData.Rows.Count > 0)
            {
                grdBrownDDData.UseAccessibleHeader = true;
                grdBrownDDData.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdBrownDDData.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Redirect("ReqBrownDataExistingNewDD.aspx");
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}