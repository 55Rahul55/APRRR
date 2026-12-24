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
    public partial class ReqrptDashBoard : System.Web.UI.Page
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
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    string ProjectID = "", DistID = "";
                    if (portalUser != null)
                    {
                        Session.Remove("Apptype");
                        Session.Remove("AppNo");
                        hfuserid.Value = portalUser.UserID.ToString();
                        hfrole.Value = portalUser.RoleID.ToString();
                        ProjectID = portalUser.UserID.ToString();
                        DistID = portalUser.District_ID;
                        DataSet ds = rbal.GetAppRequests(ProjectID);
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

                        DataSet ds18Act = rbal.GetAppRequests18ACT(ProjectID);
                        if (ds18Act.Tables[0].Rows.Count > 0)
                        {
                            grdReqReport18Act.DataSource = ds18Act.Tables[0];
                            grdReqReport18Act.DataBind();
                            Session["Mobileno"] = ds18Act.Tables[0].Rows[0]["Mobile"].ToString();
                        }
                        else
                        {
                            grdReqReport18Act.DataSource = ds18Act.Tables[0];
                            grdReqReport18Act.DataBind();
                            grdReqReport18Act.UseAccessibleHeader = true;
                            grdReqReport18Act.HeaderRow.TableSection = TableRowSection.TableHeader;

                        }

                    }
                }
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
                    Response.Redirect("/APRR/Views/Appendix1.aspx?" + QStringEncDecrypt.Encrypt("apendix = " + tid));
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

        protected void lnknewproject_Click(object sender, EventArgs e)
        {

        }

        protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)
        {

        }


        #region " 18 ACT "

        protected void grdReqReport18Act_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    Session["AppNo"] = tid;
                    Session["Apptype"] = "O";
                    Response.Redirect("/APRR/Views/Appendix118ACT.aspx?" + QStringEncDecrypt.Encrypt("apendix = " + tid));
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void grdReqReport18Act_RowDataBound(object sender, GridViewRowEventArgs e)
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

        protected void grdReqReport18Act_PreRender(object sender, EventArgs e)
        {
            if (grdReqReport18Act.Rows.Count > 0)
            {
                grdReqReport18Act.UseAccessibleHeader = true;
                grdReqReport18Act.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReqReport18Act.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        


        #endregion




    }
}