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
    public partial class CLDashboard : System.Web.UI.Page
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
                        //lstparams.RequisitionsSubmitted = row["SubmittedCount"].ToString();
                        //select count(Registration_ID) as TotalRequisitions,
                        //                       @PN_Approved as PN_Approved, @DD_Approved as DD_Approved
                        //,@Award_Approved as Award_Approved ,'0' as Payments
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
                dsBoard = obj.GetCOLDashboardRequests(DistId);
                if (dsBoard.Tables[0].Rows.Count > 0)
                {
                    lblTotalNoProjects.Text = dsBoard.Tables[0].Rows[0]["TotalProjects"].ToString();
                    lblExtentAcres.Text = dsBoard.Tables[0].Rows[0]["Total_Extent"].ToString();
                }
                //Col_Approved Col_Approved_Extent Col_Pending Col_Pending_Exten   SIA_Approved SIA_Approved_Extent
                // SIA_Pending SIA_Pending_Extent  PN_Approved PN_Approved_Extent  PN_Pending PN_Pending_extent
                //  DD_Approved DD_Approved_Extent  DD_Pending DD_Pending_Extent   Award_Approved Award_Approved_Extent 
                // Award_Pending Award_Pending_Extent
 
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

                    //lblRequisitionApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Col_Approved"].ToString();
                    lblRequisitionApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Col_Approved_Extent"].ToString();
                    //lblRequisitionPendingCount.Text = dsBoard.Tables[1].Rows[0]["Col_Pending"].ToString();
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

                    //lblSIAApprovedCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Approved"].ToString();
                    lnkSIAApprovedCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Approved"].ToString();
                    if (lnkSIAApprovedCount.Text == "0")
                    {
                        lnkSIAApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkSIAApprovedCount.Enabled = true;
                    }
                    lblSIAApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["SIA_Approved_Extent"].ToString();
                    lnkSIAPendingCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Pending"].ToString();
                    if (lnkSIAPendingCount.Text == "0")
                    {
                        lnkSIAPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkSIAPendingCount.Enabled = true;
                    }
                    // lblSIAPendingCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Pending"].ToString();
                    lblSIAPendingExtent.Text = dsBoard.Tables[1].Rows[0]["SIA_Pending_Extent"].ToString();

                    //lblPNApprovedCount.Text = dsBoard.Tables[1].Rows[0]["PN_Approved"].ToString();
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
                    //lblPNPendingCount.Text = dsBoard.Tables[1].Rows[0]["PN_Pending"].ToString();
                    lblPNPendingExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Pending_extent"].ToString();

                    //lblDDApprovedCount.Text = dsBoard.Tables[1].Rows[0]["DD_Approved"].ToString();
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
                    // lblDDPendingCount.Text = dsBoard.Tables[1].Rows[0]["DD_Pending"].ToString();
                    lblDDPendingExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Pending_Extent"].ToString();

                    //lblAwardsApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Award_Approved"].ToString();
                    lnkAwardsApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Award_Approved"].ToString();
                    if (lnkAwardsApprovedCount.Text == "0")
                    {
                        lnkAwardsApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkAwardsApprovedCount.Enabled = true;
                    }
                    lblAwardsApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Award_Approved_Extent"].ToString();
                    //lblAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
                    lnkAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
                    if (lnkAwardsPendingCount.Text == "0")
                    {
                        lnkAwardsPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkAwardsPendingCount.Enabled = true;
                    }
                    lblAwardsPendingExtent.Text = dsBoard.Tables[1].Rows[0]["Award_Pending_Extent"].ToString();
                    //                declare @Form9_Approved varchar(50),@Form9_Approved_Extent decimal(18, 2)   
                    //declare @Form9_Pending varchar(50), @Form9_Pending_Extent decimal(18, 2) 

                    //new
                    lnkForm9ApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Form9_Approved"].ToString();
                    if (lnkForm9ApprovedCount.Text == "0")
                    {
                        lnkForm9ApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkForm9ApprovedCount.Enabled = true;
                    }
                    lblForm9ApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Form9_Approved_Extent"].ToString();
                    //lblAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
                    lnkForm9PendingCount.Text = dsBoard.Tables[1].Rows[0]["Form9_Pending"].ToString();
                    if (lnkForm9PendingCount.Text == "0")
                    {
                        lnkForm9PendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkForm9PendingCount.Enabled = true;
                    }
                    lblForm9PendingExtent.Text = dsBoard.Tables[1].Rows[0]["Form9_Pending_Extent"].ToString();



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
                dsBoard = obj.GetCOLDashboardRequests(Distid);

                if (dsBoard.Tables[1].Rows.Count > 0)
                {
                    foreach (DataRow row in dsBoard.Tables[1].Rows)
                    {
                        CLDashboardNewColumns lstCLparams = new CLDashboardNewColumns();
                        //RApprovedCount RApprovedExtent RPendingCount RPendingExtent SApprovedCount SApprovedExtent SPendingCount SPendingExtent
                        //PNApprovedCount PNApprovedExtent PNPendingCount PNPendingExtent  DApprovedCount DApprovedExtent DPendingCount DPendingExtent
                        //    AwApprovedCount AwApprovedExtent AwPendingCount AwPendingExtent
                        //Col_Approved Col_Approved_Extent Col_Pending Col_Pending_Exten   SIA_Approved SIA_Approved_Extent
                        // SIA_Pending SIA_Pending_Extent  PN_Approved PN_Approved_Extent  PN_Pending PN_Pending_extent
                        //  DD_Approved DD_Approved_Extent  DD_Pending DD_Pending_Extent   Award_Approved Award_Approved_Extent 
                        // Award_Pending Award_Pending_Extent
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
        public static List<CLDashboardColumns> GetRequisitionsDashboard(string DistID)
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetCOLDashboardRequests(DistID);

                if (dsBoard.Tables[2].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[2].Rows)
                    {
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
        public static List<CLDashboardColumns> GetSIADashboard(string DistID)
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetCOLDashboardRequests(DistID);

                if (dsBoard.Tables[3].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[3].Rows)
                    {
                        CLDashboardColumns lstparams = new CLDashboardColumns();

                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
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
        public static List<CLDashboardColumns> GetPreliminaryDashboard(string DistID)
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetCOLDashboardRequests(DistID);

                if (dsBoard.Tables[4].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[4].Rows)
                    {
                        CLDashboardColumns lstparams = new CLDashboardColumns();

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
        public static List<CLDashboardColumns> GetDraftsDashboard(string DistID)
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetCOLDashboardRequests(DistID);

                if (dsBoard.Tables[5].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[5].Rows)
                    {
                        CLDashboardColumns lstparams = new CLDashboardColumns();

                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                        lstparams.Status = row["Status"].ToString();
                        string url = QStringEncDecrypt.Encrypt("PID=" + row["ProjectID"].ToString()+"&APPID=" + row["RegistrationID"].ToString() + "&PNID=" + row["PNID"].ToString() + "&DDID=" + row["DDID"].ToString());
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
        public static List<CLDashboardColumns> GetAwardsDashboard(string DistID)
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetCOLDashboardRequests(DistID);

                if (dsBoard.Tables[6].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[6].Rows)
                    {
                        CLDashboardColumns lstparams = new CLDashboardColumns();

                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                        lstparams.Status = row["Status"].ToString();
                        string url = QStringEncDecrypt.Encrypt("PID=" + row["ProjectID"].ToString() + "&APPID=" + row["RegistrationID"].ToString() + "&PNID=" + row["PNID"].ToString() + "&DDID=" + row["DDID"].ToString() + "&AwardNo=" + row["AwardNo"].ToString() + "&Land_Parcel_SurveyNo=" + row["Land_Parcel_SurveyNo"].ToString());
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
        public static List<CLDashboardColumns> GetForm9Dashboard(string DistID)
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetCOLDashboardRequests(DistID);

                if (dsBoard.Tables[6].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[6].Rows)
                    {
                        CLDashboardColumns lstparams = new CLDashboardColumns();

                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                        lstparams.Status = row["Status"].ToString();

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
            Response.Redirect("/APRR/Views/ColReqRpt.aspx");
        }

        protected void lnkReqApprovedCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/ColReqRpt.aspx");
        }

        protected void lnkSIAApprovedCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/LtrSIAExemption.aspx");
        }

        protected void lnkSIAPendingCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/LtrSIAExemption.aspx");
        }

        protected void lnkPNApprovedCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/PNCOLApproval.aspx");
        }

        protected void lnkPNPendingCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/PNCOLApproval.aspx");
        }

        protected void lnkDDPendingCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/DDCOLApproval.aspx");
        }

        protected void lnkAwardsApprovedCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/FormIXCOL.aspx");
        }

        protected void lnkAwardsPendingCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/FormIXCOL.aspx");
        }

        protected void lnkDDApprovedCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/DDCOLApproval.aspx");
        }
        #endregion
    }

}