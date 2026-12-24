using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class DBTest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            try
            {

                // Page.MaintainScrollPositionOnPostBack = true;
                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //  string ProjectID = portalUser.ProjectID;
                        //string DistID = portalUser.District_ID;
                        BindDistricts();
                        //  BindProjects(did);
                        Bindgrid("0", "0");
                    }


                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }

        }

        public void BindDistricts()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();

                DataTable dtDist = new DataTable();
                ddlDistrict.Items.Clear();

                dtDist = objbal.GetDistricts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; // DistID	DistName
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                // ddlDistrict.Items.Insert(0, new ListItem("Select District", ""));
                ddlDistrict.Items.Insert(0, new ListItem("-- ALL --", "0"));

                //ddlProject.Items.Insert(0, new ListItem("Select Project ", ""));
                ddlProject.Items.Insert(0, new ListItem("-- ALL --", "0"));

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindProjects(string did)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();

                DataTable dtPro = new DataTable();
                ddlProject.Items.Clear();

                dtPro = objbal.GetProjectsMenu(did);
                if (dtPro.Rows.Count > 0)
                {
                    ddlProject.DataSource = dtPro;
                    ddlProject.DataTextField = "Project_Name"; //ProjectID	Project_Name
                    ddlProject.DataValueField = "ProjectID";
                    ddlProject.DataBind();
                }
                // ddlProject.Items.Insert(0, new ListItem("Select Project ", ""));
                ddlProject.Items.Insert(0, new ListItem("-- ALL --", "0"));

            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        //MenuDAL obj = new MenuDAL();
        MenuBAL obj = new MenuBAL();

        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindProjects(ddlDistrict.SelectedItem.Value);

            Bindgrid(ddlDistrict.SelectedItem.Value, ddlProject.SelectedItem.Value);

        }

        public void Bindgrid(string Distid, string Projectid)
        {
            try
            {
                DataSet ds = new DataSet();
                ds = obj.GetRequests(Distid, Projectid);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    //TotalProjects ApprovedCount   PendingCount
                    lblNoofProjects.Text = ds.Tables[0].Rows[0]["TotalProjects"].ToString();
                    lblApproved.Text = ds.Tables[0].Rows[0]["ApprovedCount"].ToString();
                    lblPending.Text = ds.Tables[0].Rows[0]["PendingCount"].ToString();
                    lblReqSubmitted.Text = ds.Tables[1].Rows[0]["SubmittedCount"].ToString();
                    //lnkRejected.Text = ds.Tables[0].Rows[0]["Rejected"].ToString();
                    //lnkapproved1.Visible = true;

                    //  

                }
                if (ds.Tables[2].Rows.Count > 0)
                {
                    grdReqReport.DataSource = ds.Tables[2];
                    grdReqReport.DataBind();

                }
                else
                {
                    grdReqReport.DataSource = ds.Tables[2];
                    grdReqReport.DataBind();
                    grdReqReport.UseAccessibleHeader = true;
                    grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bindgrid(ddlDistrict.SelectedItem.Value, ddlProject.SelectedItem.Value);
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

        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)
        {

        }

        protected void grdReqReport_RowDataBound(object sender, EventArgs e)
        {
            GridViewRow row = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);
            TableHeaderCell cell = new TableHeaderCell();
            cell.Text = "Customers";
            cell.ColumnSpan = 2;
            row.Controls.Add(cell);

            cell = new TableHeaderCell();
            cell.ColumnSpan = 2;
            cell.Text = "Employees";
            row.Controls.Add(cell);

            row.BackColor = ColorTranslator.FromHtml("#3AC0F2");
            grdReqReport.HeaderRow.Parent.Controls.AddAt(0, row);
        }
    }
}