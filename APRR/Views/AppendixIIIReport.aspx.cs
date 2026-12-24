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
    public partial class AppendixIIIReport : System.Web.UI.Page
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

                if (ds.Tables[6].Rows.Count > 0)
                {
                    lblDeparmentLetter.Text = ds.Tables[6].Rows[0]["DeptLetterNo"].ToString();
                    lblDate.Text = ds.Tables[6].Rows[0]["Dated"].ToString();
                    lblEstimateCost.Text = ds.Tables[6].Rows[0]["EstimatedCostOfProject"].ToString();
                }

            }
            catch (Exception)
            {

                throw;
            }

        }
    }
}