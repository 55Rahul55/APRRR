using System;
using BAL;
using DAL;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using APRR.Utillities;

namespace APRR.Views
{
    public partial class BrownDataEntryAwardDashboard : System.Web.UI.Page
    {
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
                    if (portalUser != null)
                    {
                        string UserId = portalUser.UserID;
                        hfuserid.Value = portalUser.UserID.ToString();
                        Bindgrid();
                    }
                }
            }
        }
        public void Bindgrid()
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            UsersBAL usersBAL = new UsersBAL();
            DataTable dt = usersBAL.GetBrownDataEntrydashboard(hfuserid.Value);

            if (dt.Rows.Count > 0)
            {
                grdBrownData.DataSource = dt;
                grdBrownData.DataBind();
            }
            else
            {
                grdBrownData.DataSource = dt;
                grdBrownData.DataBind();
                grdBrownData.UseAccessibleHeader = true;
                grdBrownData.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
           
        }
        protected void grdBrownData_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Submitview")
            {
                GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                string rowid = e.CommandArgument.ToString();
                string awardno = (row.FindControl("hdngenaward") as HiddenField).Value;
                string Url = "~/Views/BrownDataEntryAward.aspx?" + QStringEncDecrypt.Encrypt("rowid=" + rowid +"&awardno="+ awardno);
                Response.Redirect(Url, true);
            }
        }

        protected void grdBrownData_PreRender(object sender, EventArgs e)
        {
            if (grdBrownData.Rows.Count > 0)
            {
                grdBrownData.UseAccessibleHeader = true;
                grdBrownData.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdBrownData.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            string Url = "~/Views/BrownDataEntryAward.aspx";
            Response.Redirect(Url, true);
        }
    }
}