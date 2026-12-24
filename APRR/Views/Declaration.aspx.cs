using BAL;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Script.Serialization;
using System.Data.SqlClient;
using DAL;
using APRR.Utillities;

namespace APRR.Views
{
    public partial class Declaration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

                // Page.MaintainScrollPositionOnPostBack = true;
                //if (Session["LoginUserName"] == null)
                //{
                //    Response.Redirect("/APRR/Views/Login.aspx");
                //}
                //else
                //{
                //    if (!IsPostBack)
                //    {
                //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                //        //BindDistricts();
                //        //hdnDistrict.Value = portalUser.District_ID.Trim();
                //        //hdnProject.Value = portalUser.ProjectID.ToString().Trim();

                //    }

                //   // BindDashboardLabels(hdnDistrict.Value.Trim());
                //}

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        [WebMethod]
        public static List<CLDashboardColumns> GetProjectWiseApproved_DDs()
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            //           SNo,RegistrationID,ProjectID,Project_Name
            //,PNID,Agent_Dept_Name,DepartmentName,CategoryName
            //,EstimatedCostOfProject,Date,[Status],Area_Agri_Land,Area_NonAgri_Land 
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetProjectWiseApprovedDDs();

                if (dsBoard.Tables[0].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[0].Rows)
                    {
                        CLDashboardColumns lstparams = new CLDashboardColumns();

                        lstparams.SNO = row["SNo"].ToString();                       
                        lstparams.DDID = row["DDID"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.DistrictName = row["DistName"].ToString();
                        lstparams.MandalName = row["MandalName"].ToString();
                        lstparams.VillageName = row["VillageName"].ToString();
                        lstparams.DateofPN = row["DD_Date"].ToString();
                        // lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        // lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        //lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                        lstparams.Status = row["Status"].ToString();
                        string url = QStringEncDecrypt.Encrypt("APPID=" + row["RegistrationID"].ToString() + "&PID=" + row["ProjectID"].ToString());

                        lstparams.URL = url;
                        lst.Add(lstparams);
                    }
                }

            }

            catch (Exception ex)
            {

                throw ex;
            }
            return lst;


        }
    }
}