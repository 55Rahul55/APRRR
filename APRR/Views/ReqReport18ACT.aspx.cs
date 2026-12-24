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
    public partial class ReqReport18ACT : System.Web.UI.Page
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
                        hlDocumentView.Visible = false;
                        hlFormA1.Visible = false;
                        hlFormA2.Visible = false;
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string ProjectID = "", DistID = "";

                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            DistID = portalUser.District_ID;
                        }
                        BindProjects();
                        ddlProjectName.Enabled = false;
                        BindReqNo();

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

                dtDist = objbal.GetProjects18ACT(hfuserid.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                //ddlProjectName.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindReqNo()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlReqNo.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetReqNoByProjectID18ACT(ddlProjectName.SelectedValue.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlReqNo.DataSource = dtDist;
                        ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlReqNo.DataValueField = "Registration_ID";
                        ddlReqNo.DataBind();
                    }
                }
                ddlReqNo.Items.Insert(0, new ListItem("Select", "00"));
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void ddlReqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                hlDocumentView.Visible = false;
                hlFormA1.Visible = false;
                hlFormA2.Visible = false;
                if (ddlReqNo.SelectedIndex > 0)
                {
                    string tid = ddlReqNo.SelectedValue.Trim();
                    hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("CRR=" + tid);
                    hlDocumentView.Visible = true;

                    Session["FormA1A2Project"] = ddlProjectName.SelectedItem.Text;

                    hlFormA1.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("FormA1=" + tid);
                    hlFormA1.Visible = true;

                    hlFormA2.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("FormA2=" + tid);
                    hlFormA2.Visible = true;
                }

            }
            catch (Exception)
            {


                throw;
            }
        }
    }
}