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
    public partial class AppendixIIReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["LoginUserName"] == null)
                {
                    //Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string rid = Request.QueryString["t"];

                        string ProjectId = "";
                        if (portalUser != null)
                        {

                            ProjectId = portalUser.UserID.ToString();
                        }
                        // BindReports(rid);
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindReports(string ProjectId)
        {
            try
            {
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                ds = ubal.GetAppendixReportsData(ProjectId);

                if (ds.Tables[5].Rows.Count > 0)
                {
                    lblNameOfProject.Text = ds.Tables[5].Rows[0]["NameOfProject"].ToString();
                    lblDepartment.Text = ds.Tables[5].Rows[0]["NameOfDept"].ToString();
                    lblDesignation.Text = ds.Tables[5].Rows[0]["Designation"].ToString();
                    lblPurpose.Text = ds.Tables[5].Rows[0]["PurposeOfAcquisition"].ToString();
                    lblReq1.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(1) of the Act by the GovDepartment"].ToString();
                    lblReq2.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(1)(a) to 2(1) (f) of the Act"].ToString();
                    lblReq3.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(2) (a) or (b) of the Act"].ToString();
                    lblFamilies.Text = ds.Tables[5].Rows[0]["How many families are affected as described u/s 3(c)(i) to (vi) of the Act"].ToString();
                    lblReq4.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 40 of the Act"].ToString();
                    lblGround.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 40 of the Act on what ground"].ToString();
                    lblLandacquired.Text = ds.Tables[5].Rows[0]["land to be acquired already been taken over form the owners by private negotiation"].ToString();
                    lblDate.Text = ds.Tables[5].Rows[0]["what date and on what terms"].ToString();
                    lblDateofissue.Text = ds.Tables[5].Rows[0]["Date of issue of administrative approval for the project"].ToString();
                    lblDelayReason.Text = ds.Tables[5].Rows[0]["Reasons for delay in filing requisition"].ToString();
                    lblpossession.Text = ds.Tables[5].Rows[0]["By what time possession of the land is required"].ToString();
                }

            }
            catch (Exception)
            {

                throw;
            }

        }
    }
}
