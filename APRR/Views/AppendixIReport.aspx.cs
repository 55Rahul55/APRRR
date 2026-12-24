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
    public partial class AppendixIReport : System.Web.UI.Page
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
                        BindAppendixReport(ProjectId);
                        BindAppendixReport2(ProjectId);
                    }

                }

            }
            catch (Exception ex)
            {

            }
        }

        public void BindAppendixReport(string ProjectId)
        {
            try
            {

                UsersBAL obj = new UsersBAL();
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                ds = ubal.GetAppendixReportsData(ProjectId);
                //ID = "lblSurveryNo" runat = "

                //lblSurveryNo lblTotalExtent lblExtentAcquisition lblNamePerson lblNorth lblSouth lblEast lblWest
                //[RSR_SurveyNo],[RSR_Sub_Division],[Area_Agri_Land],[Reason_Agri],[Accurate_Extent_Filepath]  
                //              select
                //[ID],[Project_Id],[Project_Name],[DistrictID],B.DistName,A.[MandalID],C.MandalName,A.[VillageID],D.VillageName,[HabitationID]  
                // ,'Habitation Name' AS Habitation_Name,[RSR_SurveyNo],[RSR_Sub_Division],[Area_Agri_Land],[Reason_Agri],[Accurate_Extent_Filepath]
                // ,[DPR_Filepath]  
                if (ds.Tables[1].Rows.Count > 0)
                {
                    lblProject.Text = ds.Tables[1].Rows[0]["Project_Name"].ToString();
                    lblDistricName.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                    lblMandalName.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                    lblVillageName.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                    lblAreaAgri.Text = ds.Tables[1].Rows[0]["Area_Agri_Land"].ToString();
                    lblReason.Text = ds.Tables[1].Rows[0]["Reason_Agri"].ToString();
                    


                }
                if (ds.Tables[3].Rows.Count > 0)
                {
                    
                    lblReason2.Text = ds.Tables[3].Rows[0]["Reason_NonAgri"].ToString();


                }
            }
            catch (Exception ex)
            {

                throw ex;
            }


        }
        public void BindAppendixReport2(string ProjectId)
        {
            try
            {

                UsersBAL obj = new UsersBAL();
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                ds = ubal.GetAppendixReportsData(ProjectId);

                if (ds.Tables[2].Rows.Count > 0)
                {
                    gvshow.DataSource = ds.Tables[2];
                    gvshow.DataBind();
                    
                }
                if (ds.Tables[4].Rows.Count > 0)
                {
                    showgrid.DataSource = ds.Tables[4];
                    showgrid.DataBind();

                }
              
                else
                {
                    gvshow.DataSource = null;
                    gvshow.DataBind();
                    showgrid.DataSource = null;
                    showgrid.DataBind();

                }
            }
            catch (Exception ex)
            {

                throw ex;
            }


        }
    }
}