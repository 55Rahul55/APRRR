using APRR.Utillities;
using BAL;
using DAL;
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
    public partial class LAODashboardNew : System.Web.UI.Page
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
                        hfUserid.Value = portalUser.UserID.ToString().Trim();

                    }
                    //divreq.Visible = true;
                 
                    //GetRequisitionAlerts();
                    //GetPNAlerts();
                    //Get6BNoticeAlerts();
                    //GetDDAlerts();
                    //Get21NoticeAlerts();
                    //GetAwardAlerts();
                    //AllGrids();
                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        [WebMethod]
        public static List<CLDashboardColumns> GetRequisitionsDashboard(string DistID)
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLAODashboardRequestsNew(DistID);

                if (dsBoard.Tables[0].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[0].Rows)
                    {
                        string url = "";
                        CLDashboardColumns lstparams = new CLDashboardColumns();

                        //SNo Project_Name Agent_Dept_Name  DepartmentName EstimatedCostOfProject  Area_Agri_Land Area_NonAgri_Land     Date Status
                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        //lstparams.DepartmentName = row["DepartmentName"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                        //lstparams.Date = row["Date"].ToString();
                        lstparams.Status = row["Status"].ToString();
                        lstparams.type = row["type"].ToString();
                        if (lstparams.type=="REQ")
                        {
                            url= "/APRR/Views/LAOReqRpt.aspx?"+QStringEncDecrypt.Encrypt("APPID=" + row["RegistrationID"].ToString());
                            lstparams.URL = url;
                        }
                        else if (lstparams.type == "PN")
                        {
                            url = "/APRR/Views/ViewDraftPNLAO.aspx?"+ QStringEncDecrypt.Encrypt("APPID=" + row["RegistrationID"].ToString() + "&PID=" + row["ProjectID"].ToString());
                            lstparams.URL = url;
                        }
                        else if (lstparams.type == "DD")
                        {
                            url = "/APRR/Views/ViewDraftDDLAO.aspx?"+ QStringEncDecrypt.Encrypt("PID=" + row["ProjectID"].ToString() + "&APPID=" + row["RegistrationID"].ToString() + "&PNID=" + row["PNID"].ToString() + "&DDID=" + row["DDID"].ToString());
                            lstparams.URL = url;
                        }
                     //   string url = QStringEncDecrypt.Encrypt("APPID=" + row["RegistrationID"].ToString());
                      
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