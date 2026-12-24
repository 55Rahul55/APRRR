using BAL;
using DAL;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace APRR.Views
{
    public partial class CRRDashboard2 : System.Web.UI.Page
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
                        //BindDistricts();
                        hdnDistrict.Value = portalUser.District_ID.Trim();
                        hdnProject.Value = portalUser.ProjectID.ToString().Trim();

                    }

                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }
        [WebMethod]
        public static string Get_Projects()
        {
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                string Userid = string.Empty;
                UsersBAL objbal = new UsersBAL();
                DataTable dtDist = new DataTable();
                dtDist = objbal.GetProjectsNew();

                if (dtDist.Rows.Count > 0)
                {
                    jsonResult = JsonConvert.SerializeObject(dtDist);
                    jsonResult.Replace(@"\", string.Empty);
                }
            }
            catch (Exception ex)
            {
                jsonResult = JsonConvert.SerializeObject(ex);
                jsonResult.Replace(@"\", string.Empty);
            }
            return jsonResult;
        }

        [WebMethod]
        public static List<ProjectwiseSHParams> GetProjectwiseSHTable(string ProjectID)
        {
            List<ProjectwiseSHParams> lst = new List<ProjectwiseSHParams>();
            string jsonResult = "";
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dsBoard = new DataTable();
                dsBoard = objbal.GetProjectwiseSHReport(ProjectID);

                if (dsBoard.Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Rows)
                    {
                        ProjectwiseSHParams lstshparams = new ProjectwiseSHParams();

                        //Project ID	Project Name	Requisition No.	Officer Name	Designation	Phone No.
                        //Email ID	User ID	Appointed by	Appointed Date
                        //lstshparams.SNO = row["SNo"].ToString();
                        lstshparams.ProjectID = row["Project ID"].ToString();
                        lstshparams.ProjectName = row["Project Name"].ToString();
                        lstshparams.RequisitionNo = row["Requisition No."].ToString();
                        lstshparams.OfficerName = row["Officer Name"].ToString();
                        lstshparams.Designation = row["Designation"].ToString();
                        lstshparams.PhoneNo = row["Phone No."].ToString();
                        lstshparams.EmailID = row["Email ID"].ToString();
                        lstshparams.UserID = row["User ID"].ToString();
                        lstshparams.Appointedby = row["Appointed by"].ToString();
                        lstshparams.AppointedDate = row["Appointed Date"].ToString();

                        lst.Add(lstshparams);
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