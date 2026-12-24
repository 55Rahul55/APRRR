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
    public partial class LASUPTDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        hdnDistrict.Value = portalUser.District_ID.Trim();
                        hdnProject.Value = portalUser.ProjectID.ToString().Trim();
                    }

                    BindDashboardLabels(hdnDistrict.Value.Trim());
                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        [WebMethod]
        public static List<CLDashboardLabelParams> GetCLDashboardLabels(string Distid)
        {
            List<CLDashboardLabelParams> lst = new List<CLDashboardLabelParams>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetCOLDashboardRequests(Distid);

                if (dsBoard.Tables[1].Rows.Count > 0)
                {
                    foreach (DataRow row in dsBoard.Tables[1].Rows)
                    {
                        CLDashboardLabelParams lstCLparams = new CLDashboardLabelParams();

                        lstCLparams.SCount = row["SubmittedCount"].ToString();
                        lstCLparams.ApprovedCount = row["Col_Approved"].ToString();
                        lstCLparams.PendingCount = row["Col_Pending"].ToString();
                        lstCLparams.PN = row["PN_Approved"].ToString();
                        lstCLparams.DD = row["DD_Approved"].ToString();
                        lstCLparams.Award = row["Award_Approved"].ToString();
                        lstCLparams.Payment = row["Payments"].ToString();
                        lst.Add(lstCLparams);
                    }
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return lst;
        }


        public void BindDashboardLabels(string DistId)
        {
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLASUPT_DashboardRequests(DistId);
                if (dsBoard.Tables[0].Rows.Count > 0)
                {
                    lblTotalNoProjects.Text = dsBoard.Tables[0].Rows[0]["TotalProjects"].ToString();
                    lblExtentAcres.Text = dsBoard.Tables[0].Rows[0]["Total_Extent"].ToString();
                }
                if (dsBoard.Tables[1].Rows.Count > 0)
                {
                    lnkReqApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Col_Approved"].ToString();
                    if (lnkReqApprovedCount.Text == "0")
                    {
                        lnkReqApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkReqApprovedCount.Enabled = true;
                    }
                    lblRequisitionApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Col_Approved_Extent"].ToString();
                    lnkReqPendingCount.Text = dsBoard.Tables[1].Rows[0]["Col_Pending"].ToString();
                    if (lnkReqPendingCount.Text == "0")
                    {
                        lnkReqPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkReqPendingCount.Enabled = true;
                    }
                    lblRequisitionPendingExtent.Text = dsBoard.Tables[1].Rows[0]["Col_Pending_Exten"].ToString();

                    lnkPNApprovedCount.Text = dsBoard.Tables[1].Rows[0]["PN_Approved"].ToString();
                    if (lnkPNApprovedCount.Text == "0")
                    {
                        lnkPNApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkPNApprovedCount.Enabled = true;
                    }
                    lblPNApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Approved_Extent"].ToString();
                    lnkPNPendingCount.Text = dsBoard.Tables[1].Rows[0]["PN_Pending"].ToString();
                    if (lnkPNPendingCount.Text == "0")
                    {
                        lnkPNPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkPNPendingCount.Enabled = true;
                    }
                    lblPNPendingExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Pending_extent"].ToString();
                    lnkDDApprovedCount.Text = dsBoard.Tables[1].Rows[0]["DD_Approved"].ToString();
                    if (lnkDDApprovedCount.Text == "0")
                    {
                        lnkDDApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkDDApprovedCount.Enabled = true;
                    }
                    lblDDApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Approved_Extent"].ToString();
                    lnkDDPendingCount.Text = dsBoard.Tables[1].Rows[0]["DD_Pending"].ToString();
                    if (lnkDDPendingCount.Text == "0")
                    {
                        lnkDDPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkDDPendingCount.Enabled = true;
                    }
                    lblDDPendingExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Pending_Extent"].ToString();

                }
            }

            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }



        [WebMethod]
        public static List<CLDashboardNewColumns> GetNewCL(string Distid)
        {
            List<CLDashboardNewColumns> lst = new List<CLDashboardNewColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLASUPT_DashboardRequests(Distid);

                if (dsBoard.Tables[1].Rows.Count > 0)
                {
                    foreach (DataRow row in dsBoard.Tables[1].Rows)
                    {
                        CLDashboardNewColumns lstCLparams = new CLDashboardNewColumns();
                        lstCLparams.RApprovedCount = row["Col_Approved"].ToString();
                        lstCLparams.RApprovedExtent = row["Col_Approved_Extent"].ToString();
                        lstCLparams.RPendingCount = row["Col_Pending"].ToString();
                        lstCLparams.RPendingExtent = row["Col_Pending_Exten"].ToString();

                        lstCLparams.SApprovedCount = row["SIA_Approved"].ToString();
                        lstCLparams.SApprovedExtent = row["SIA_Approved_Extent"].ToString();
                        lstCLparams.SPendingCount = row["SIA_Pending"].ToString();
                        lstCLparams.SPendingExtent = row["SIA_Pending_Extent"].ToString();

                        lstCLparams.PNApprovedCount = row["PN_Approved"].ToString();
                        lstCLparams.PNApprovedExtent = row["PN_Approved_Extent"].ToString();
                        lstCLparams.PNPendingCount = row["PN_Pending"].ToString();
                        lstCLparams.PNPendingExtent = row["PN_Pending_extent"].ToString();

                        lstCLparams.DApprovedCount = row["DD_Approved"].ToString();
                        lstCLparams.DApprovedExtent = row["DD_Approved_Extent"].ToString();
                        lstCLparams.DPendingCount = row["DD_Pending"].ToString();
                        lstCLparams.DPendingExtent = row["DD_Pending_Extent"].ToString();

                        lstCLparams.AwApprovedCount = row["SubmittedCount"].ToString();
                        lstCLparams.AwApprovedExtent = row["Col_Approved"].ToString();
                        lstCLparams.AwPendingCount = row["Col_Pending"].ToString();
                        lstCLparams.AwPendingExtent = row["PN_Approved"].ToString();

                        lst.Add(lstCLparams);
                    }
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return lst;
        }

        #region ClientSideMethods

        [WebMethod]
        public static List<LASUPTDashboardTableColumns> GetRequisitionsDashboard(string DistID)
        {
            List<LASUPTDashboardTableColumns> lst = new List<LASUPTDashboardTableColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLASUPT_DashboardRequests(DistID);

                if (dsBoard.Tables[2].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[2].Rows)
                    {
                        LASUPTDashboardTableColumns lstparams = new LASUPTDashboardTableColumns();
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
                        string url = QStringEncDecrypt.Encrypt("APPID=" + row["RegistrationID"].ToString());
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

        [WebMethod]
        public static List<LASUPTDashboardTableColumns> GetPreliminaryDashboard(string DistID)
        {
            List<LASUPTDashboardTableColumns> lst = new List<LASUPTDashboardTableColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLASUPT_DashboardRequests(DistID);

                if (dsBoard.Tables[3].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[3].Rows)
                    {
                        LASUPTDashboardTableColumns lstparams = new LASUPTDashboardTableColumns();

                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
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

        [WebMethod]
        public static List<LASUPTDashboardTableColumns> GetDraftsDashboard(string DistID)
        {
            List<LASUPTDashboardTableColumns> lst = new List<LASUPTDashboardTableColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLASUPT_DashboardRequests(DistID);

                if (dsBoard.Tables[4].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[4].Rows)
                    {
                        LASUPTDashboardTableColumns lstparams = new LASUPTDashboardTableColumns();

                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                        lstparams.Status = row["Status"].ToString();
                        string url = QStringEncDecrypt.Encrypt("PID=" + row["ProjectID"].ToString() + "&APPID=" + row["RegistrationID"].ToString() + "&PNID=" + row["PNID"].ToString() + "&DDID=" + row["DDID"].ToString());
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



        #endregion
        [WebMethod]
        public static string GetEncriptString(string Singleparam)
        {
            string jsonResult = "";
            try
            {
                jsonResult = QStringEncDecrypt.Encrypt(Singleparam);
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
            return jsonResult;
        }
        [WebMethod]
        public static string GetDecriptString(string Singleparam)
        {
            string jsonResult = "";
            try
            {
                jsonResult = QStringEncDecrypt.Decrypt(Singleparam);
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
            return jsonResult;
        }

        #region AllPageURLS
        protected void lnkReqPendingCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/AOReqRpt.aspx");
        }

        protected void lnkReqApprovedCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/AOReqRpt.aspx");
        }


        protected void lnkPNApprovedCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/PNAOApproval.aspx");
        }

        protected void lnkPNPendingCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/PNAOApproval.aspx");
        }

        protected void lnkDDPendingCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/DDAOApproval.aspx");
        }


        protected void lnkDDApprovedCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/DDAOApproval.aspx");
        }
        #endregion
    }
}