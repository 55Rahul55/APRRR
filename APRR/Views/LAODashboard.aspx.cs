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
    public partial class LAODashboard : System.Web.UI.Page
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
                    BindDashboardLabels(hfUserid.Value.Trim());
                    GetRequisitionAlerts();
                    GetPNAlerts();
                    Get6BNoticeAlerts();
                    GetDDAlerts();
                    Get21NoticeAlerts();
                    GetAwardAlerts();
                    //AllGrids();
                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        [WebMethod]
        public static List<CLDashboardLabelParams> GetLAODashboardLabels(string Distid)
        {
            List<CLDashboardLabelParams> lst = new List<CLDashboardLabelParams>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLAODashboardRequests(Distid);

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


        private void GetRequisitionAlerts()
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAORequisitionAlerts(hfUserid.Value.Trim());
                if (dtAlerts.Rows.Count > 0)
                {
                    gvRequisition.DataSource = dtAlerts;
                    gvRequisition.DataBind();
                    gvRequisition.UseAccessibleHeader = true;
                    gvRequisition.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                else
                {
                    gvRequisition.DataSource = dtAlerts;
                    gvRequisition.DataBind();
                    gvRequisition.UseAccessibleHeader = true;
                    gvRequisition.HeaderRow.TableSection = TableRowSection.TableHeader;
                }




            }
            catch (Exception)
            {

                throw;
            }
        }

        private void GetPNAlerts()
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAOPNAlerts(hfUserid.Value.Trim());
                if (dtAlerts.Rows.Count > 0)
                {
                    gvPN.DataSource = dtAlerts;
                    gvPN.DataBind();
                    gvPN.UseAccessibleHeader = true;
                    gvPN.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                else
                {
                    gvPN.DataSource = dtAlerts;
                    gvPN.DataBind();
                    gvPN.UseAccessibleHeader = true;
                    gvPN.HeaderRow.TableSection = TableRowSection.TableHeader;
                }


            }
            catch (Exception)
            {

                throw;
            }
        }

        private void Get6BNoticeAlerts()
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAO6BNoticeAlerts(hfUserid.Value.Trim());
                if (dtAlerts.Rows.Count > 0)
                {
                    gv6BNotice.DataSource = dtAlerts;
                    gv6BNotice.DataBind();
                    gv6BNotice.UseAccessibleHeader = true;
                    gv6BNotice.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                else
                {
                    gv6BNotice.DataSource = dtAlerts;
                    gv6BNotice.DataBind();
                    gv6BNotice.UseAccessibleHeader = true;
                    gv6BNotice.HeaderRow.TableSection = TableRowSection.TableHeader;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
        private void GetDDAlerts()
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAODDAlerts(hfUserid.Value.Trim());
                if (dtAlerts.Rows.Count > 0)
                {
                    gvDD.DataSource = dtAlerts;
                    gvDD.DataBind();
                    gvDD.UseAccessibleHeader = true;
                    gvDD.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                else
                {
                    gvDD.DataSource = dtAlerts;
                    gvDD.DataBind();
                    gvDD.UseAccessibleHeader = true;
                    gvDD.HeaderRow.TableSection = TableRowSection.TableHeader;
                }


            }
            catch (Exception)
            {

                throw;
            }
        }
        private void Get21NoticeAlerts()
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAO21NoticeAlerts(hfUserid.Value.Trim());
                if (dtAlerts.Rows.Count > 0)
                {

                    gv21Notice.DataSource = dtAlerts;
                    gv21Notice.DataBind();
                    gv21Notice.UseAccessibleHeader = true;
                    gv21Notice.HeaderRow.TableSection = TableRowSection.TableHeader;
                }

                else
                {
                    gv21Notice.DataSource = dtAlerts;
                    gv21Notice.DataBind();
                    gv21Notice.UseAccessibleHeader = true;
                    gv21Notice.HeaderRow.TableSection = TableRowSection.TableHeader;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
        private void GetAwardAlerts()
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAOAwardAlerts(hfUserid.Value.Trim());
                if (dtAlerts.Rows.Count > 0)
                {
                    gvAward.DataSource = dtAlerts;
                    gvAward.DataBind();
                    gvAward.UseAccessibleHeader = true;
                    gvAward.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                else
                {
                    gvAward.DataSource = dtAlerts;
                    gvAward.DataBind();
                    gvAward.UseAccessibleHeader = true;
                    gvAward.HeaderRow.TableSection = TableRowSection.TableHeader;
                }


            }
            catch (Exception)
            {

                throw;
            }
        }
        private void GetPaymentAlerts()
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAOPaymentAlerts(hfUserid.Value.Trim());

                gvPayment.DataSource = dtAlerts;
                gvPayment.DataBind();
                gvPayment.UseAccessibleHeader = true;
                gvPayment.HeaderRow.TableSection = TableRowSection.TableHeader;

            }
            catch (Exception)
            {

                throw;
            }
        }
        private void GetPossessionAlerts()
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAOPossessionAlerts(hfUserid.Value.Trim());

                gvPossession.DataSource = dtAlerts;
                gvPossession.DataBind();
                gvPossession.UseAccessibleHeader = true;
                gvPossession.HeaderRow.TableSection = TableRowSection.TableHeader;

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void AllGrids()
        {
            // DataTable dtreq = new DataTable();
            DataTable dtpn = new DataTable();
            DataTable dt15Notice = new DataTable();
            DataTable dtDD = new DataTable();
            DataTable dt21Notice = new DataTable();
            DataTable dtAward = new DataTable();
            DataTable dtPayment = new DataTable();
            DataTable dtPossession = new DataTable();
            //dtreq.Columns.AddRange(new DataColumn[6] {

            //                new DataColumn("District"), new DataColumn("Mandal"),
            //                new DataColumn("Village"),new DataColumn("ProjectName"),
            //                new DataColumn("Extent"),new DataColumn("ReqStatus")
            //                });
            //dtpn.Columns.AddRange(new DataColumn[7] {

            //                new DataColumn("ProjectName"), new DataColumn("ReqExtent"),
            //                new DataColumn("PNID"),new DataColumn("PNDate"),
            //                new DataColumn("PNExtent"),new DataColumn("PNStatus"),new DataColumn("TimelineDD")
            //                });
            //ProjectName ReqExtent PNID PNDate PNExtent PNStatus TimelineDD
            //dt15Notice.Columns.AddRange(new DataColumn[5] {
            //                new DataColumn("ProjectName"), new DataColumn("PNID"),
            //                new DataColumn("Timeline15"),new DataColumn("15Notice"),new DataColumn("NoticeDate")
            //                });
            //ProjectName PNID Timeline15  15Notice NoticeDate
            //dtDD.Columns.AddRange(new DataColumn[6] {
            //                new DataColumn("ProjectName"), new DataColumn("PNExtent"),
            //                new DataColumn("PNDate"),new DataColumn("DDStatus"),new DataColumn("DDID"),new DataColumn("DDExtent")
            //                });
            //ProjectName PNExtent PNDate DDStatus DDID DDExtent
            //dt21Notice.Columns.AddRange(new DataColumn[6] {
            //                new DataColumn("ProjectName"), new DataColumn("PNExtent"),
            //                new DataColumn("DDExtent"),new DataColumn("Timeline15"),new DataColumn("21Notice"),new DataColumn("NoticeDate")
            //                });
            //ProjectName PNExtent DDExtent  Timeline15 21Notice NoticeDate
            //dtAward.Columns.AddRange(new DataColumn[8] {
            //                new DataColumn("ProjectName"), new DataColumn("PNExtent"),new DataColumn("PNDate"),new DataColumn("DDExtent"),
            //    new DataColumn("DDDate"), new DataColumn("AwardStatus"),new DataColumn("AwardExtent"),new DataColumn("AwardDate")
            //                });

            //ProjectName PNExtent PNDate DDExtent DDDate AwardStatus AwardExtent AwardDate

            //dtreq.Rows.Add("GUNTUR", "Guntur East", "Guntur", "AMARAVATHI", "25", "Approved");
            //dtreq.Rows.Add("GUNTUR", "Guntur East", "Guntur", "AMARAVATHI", "25", "Approved");
            //dtreq.Rows.Add("GUNTUR", "Guntur East", "Guntur", "AMARAVATHI", "25", "Approved");
            //dtreq.Rows.Add("GUNTUR", "Guntur East", "Guntur", "AMARAVATHI", "25", "Approved");
            //dtreq.Rows.Add("GUNTUR", "Guntur East", "Guntur", "AMARAVATHI", "25", "Approved");
            //RegistrationID DistId MandalID VillageID Project_Name AreaUnderRequisition Requisition_Status



            //dtpn.Rows.Add("AMARAVATHI", "25", "PN00201254", "21/03/2023", "0.256", "Approved", "25");
            //dtpn.Rows.Add("AMARAVATHI", "25", "PN00201254", "21/03/2023", "0.256", "Approved", "25");
            //dtpn.Rows.Add("AMARAVATHI", "25", "PN00201254", "21/03/2023", "0.256", "Approved", "25");
            //dtpn.Rows.Add("AMARAVATHI", "25", "PN00201254", "21/03/2023", "0.256", "Approved", "25");
            //dtpn.Rows.Add("AMARAVATHI", "25", "PN00201254", "21/03/2023", "0.256", "Approved", "25");

            //dt15Notice.Rows.Add("AMARAVATHI", "PN00201254", "21/03/2023", "Approved", "21/03/2023");
            //dt15Notice.Rows.Add("AMARAVATHI", "PN00201254", "21/03/2023", "Approved", "21/03/2023");
            //dt15Notice.Rows.Add("AMARAVATHI", "PN00201254", "21/03/2023", "Approved", "21/03/2023");
            //dt15Notice.Rows.Add("AMARAVATHI", "PN00201254", "21/03/2023", "Approved", "21/03/2023");
            //dt15Notice.Rows.Add("AMARAVATHI", "PN00201254", "21/03/2023", "Approved", "21/03/2023");

            //dtDD.Rows.Add("AMARAVATHI", "0.36", "21/03/2023", "Approved", "DD021254222", "0.245");
            //dtDD.Rows.Add("AMARAVATHI", "0.36", "21/03/2023", "Approved", "DD021254222", "0.245");
            //dtDD.Rows.Add("AMARAVATHI", "0.36", "21/03/2023", "Approved", "DD021254222", "0.245");
            //dtDD.Rows.Add("AMARAVATHI", "0.36", "21/03/2023", "Approved", "DD021254222", "0.245");
            //dtDD.Rows.Add("AMARAVATHI", "0.36", "21/03/2023", "Approved", "DD021254222", "0.245");

            //dt21Notice.Rows.Add("AMARAVATHI", "0.36", "0.45", "Approved", "21/03/2022", "21/03/2022");
            //dt21Notice.Rows.Add("AMARAVATHI", "0.36", "0.45", "Approved", "21/03/2022", "21/03/2022");
            //dt21Notice.Rows.Add("AMARAVATHI", "0.36", "0.45", "Approved", "21/03/2022", "21/03/2022");
            //dt21Notice.Rows.Add("AMARAVATHI", "0.36", "0.45", "Approved", "21/03/2022", "21/03/2022");
            //dt21Notice.Rows.Add("AMARAVATHI", "0.36", "0.45", "Approved", "21/03/2022", "21/03/2022");

            //dtAward.Rows.Add("AMARAVATHI", "0.36", "21/03/2022", "0.36", "21/03/2022", "Approved", "0.365", "21/03/2022");
            //dtAward.Rows.Add("AMARAVATHI", "0.36", "21/03/2022", "0.36", "21/03/2022", "Approved", "0.365", "21/03/2022");
            //dtAward.Rows.Add("AMARAVATHI", "0.36", "21/03/2022", "0.36", "21/03/2022", "Approved", "0.365", "21/03/2022");
            //dtAward.Rows.Add("AMARAVATHI", "0.36", "21/03/2022", "0.36", "21/03/2022", "Approved", "0.365", "21/03/2022");
            //dtAward.Rows.Add("AMARAVATHI", "0.36", "21/03/2022", "0.36", "21/03/2022", "Approved", "0.365", "21/03/2022");
            //dtPayment.Rows.Add();
            //dtPossession.Rows.Add();

            //gvRequisition.DataSource = dtreq;
            //gvRequisition.DataBind();
            //gvRequisition.UseAccessibleHeader = true;
            //gvRequisition.HeaderRow.TableSection = TableRowSection.TableHeader;

            //gvPN.DataSource = dtpn;
            //gvPN.DataBind();
            //gvPN.UseAccessibleHeader = true;
            //gvPN.HeaderRow.TableSection = TableRowSection.TableHeader;

            //gv15Notice.DataSource = dt15Notice;
            //gv15Notice.DataBind();
            //gv15Notice.UseAccessibleHeader = true;
            //gv15Notice.HeaderRow.TableSection = TableRowSection.TableHeader;

            //gvDD.DataSource = dtDD;
            //gvDD.DataBind();
            //gvDD.UseAccessibleHeader = true;
            //gvDD.HeaderRow.TableSection = TableRowSection.TableHeader;

            //gv21Notice.DataSource = dt21Notice;
            //gv21Notice.DataBind();
            //gv21Notice.UseAccessibleHeader = true;
            //gv21Notice.HeaderRow.TableSection = TableRowSection.TableHeader;

            //gvAward.DataSource = dtAward;
            //gvAward.DataBind();
            //gvAward.UseAccessibleHeader = true;
            //gvAward.HeaderRow.TableSection = TableRowSection.TableHeader;

        }



        public void BindDashboardLabels(string UserId)
        {
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLAODashboardRequests(UserId);
                if (dsBoard.Tables[0].Rows.Count > 0)
                {
                    lblTotalNoProjects.Text = dsBoard.Tables[0].Rows[0]["TotalProjects"].ToString();
                    lblExtentAcres.Text = dsBoard.Tables[0].Rows[0]["Total_Extent"].ToString();
                }
                if (dsBoard.Tables[1].Rows.Count > 0)
                {
                    lblRequisitionApprovedCount.Text = dsBoard.Tables[1].Rows[0]["LAO_Approved"].ToString();
                    lblRequisitionApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["LAO_Approved_Extent"].ToString();
                    lblRequisitionPendingCount.Text = dsBoard.Tables[1].Rows[0]["LAO_Pending"].ToString();
                    lblRequisitionPendingExtent.Text = dsBoard.Tables[1].Rows[0]["LAO_Pending_Exten"].ToString();

                    lblPNApprovedCount.Text = dsBoard.Tables[1].Rows[0]["PN_Approved"].ToString();
                    lblPNApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Approved_Extent"].ToString();
                    lblPNPendingCount.Text = dsBoard.Tables[1].Rows[0]["PN_Pending"].ToString();
                    lblPNPendingExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Pending_extent"].ToString();

                    lblDDApprovedCount.Text = dsBoard.Tables[1].Rows[0]["DD_Approved"].ToString();
                    lblDDApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Approved_Extent"].ToString();
                    lblDDPendingCount.Text = dsBoard.Tables[1].Rows[0]["DD_Pending"].ToString();
                    lblDDPendingExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Pending_Extent"].ToString();

                    lblAwardsApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Award_Approved"].ToString();
                    lblAwardsApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Award_Approved_Extent"].ToString();
                    lblAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
                    lblAwardsPendingExtent.Text = dsBoard.Tables[1].Rows[0]["Award_Pending_Extent"].ToString();
                    //new
                    //                   declare @Form9_Approved varchar(50),@Form9_Approved_Extent decimal(18, 2)   
                    //declare @Form9_Pending varchar(50), @Form9_Pending_Extent decimal(18, 2)  
                    lnkForm9ApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Form9_Approved"].ToString();
                    lnkForm9ApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Form9_Approved_Extent"].ToString();
                    lnkForm9PendingCount.Text = dsBoard.Tables[1].Rows[0]["Form9_Pending"].ToString();
                    lnkForm9PendingExtent.Text = dsBoard.Tables[1].Rows[0]["Form9_Pending_Extent"].ToString();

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
                dsBoard = obj.GetLAODashboardRequests(DistID);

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
        //[WebMethod]
        //public static List<CLDashboardColumns> GetSIADashboard(string DistID)
        //{
        //    List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
        //    //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
        //    string jsonResult = "";
        //    try
        //    {
        //        MenuBAL obj = new MenuBAL();
        //        DataSet dsBoard = new DataSet();
        //        dsBoard = obj.GetLAODashboardRequests(DistID);

        //        if (dsBoard.Tables[3].Rows.Count > 0)
        //        {

        //            foreach (DataRow row in dsBoard.Tables[3].Rows)
        //            {
        //                CLDashboardColumns lstparams = new CLDashboardColumns();

        //                lstparams.SNO = row["SNo"].ToString();
        //                lstparams.ProjectName = row["Project_Name"].ToString();
        //                lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
        //                lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
        //                lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
        //                lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
        //                lstparams.Status = row["Status"].ToString();

        //                lst.Add(lstparams);
        //            }
        //        }

        //    }

        //    catch (Exception ex)
        //    {

        //        throw ex;
        //    }
        //    return lst;


        //}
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
                dsBoard = obj.GetLAODashboardRequests(DistID);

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
                dsBoard = obj.GetLAODashboardRequests(DistID);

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
                dsBoard = obj.GetLAODashboardRequests(DistID);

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
                dsBoard = obj.GetLAODashboardRequests(DistID);

                if (dsBoard.Tables[7].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[7].Rows)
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


        //pending
        [WebMethod]
        public static List<CLDashboardColumns> GetRequisitionPendingData(string DistID)
        {


            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLAODashboardRequests(DistID);

                if (dsBoard.Tables[2].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[2].Rows)
                    {
                        CLDashboardColumns lstparams = new CLDashboardColumns();
                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                        //lstparams.Date = row["Date"].ToString();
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


        [WebMethod]
        public static List<PrimilinaryColumns> GetTable(string UserId)
        {
            List<PrimilinaryColumns> lst = new List<PrimilinaryColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtAlerts = new DataTable();
                dtAlerts = objbal.GetLAOAlerts(UserId);


                if (dtAlerts.Rows.Count > 0)
                {

                    foreach (DataRow row in dtAlerts.Rows)
                    {
                        PrimilinaryColumns lstparams = new PrimilinaryColumns();

                        //SNo Project_Name Agent_Dept_Name  DepartmentName EstimatedCostOfProject  Area_Agri_Land Area_NonAgri_Land     Date Status
                        lstparams.PNID = row["PNID"].ToString();
                        lstparams.PNDate = row["COL_PN_Final_Date"].ToString();
                        lstparams.NoOfDays = row["Cnt"].ToString();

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

        //protected void gvAlerts_PreRender(object sender, EventArgs e)
        //{
        //    if (gvAlerts.Rows.Count > 0)
        //    {
        //        gvAlerts.UseAccessibleHeader = true;
        //        gvAlerts.HeaderRow.TableSection = TableRowSection.TableHeader;
        //        gvAlerts.FooterRow.TableSection = TableRowSection.TableFooter;
        //    }
        //}


        //end
    }
}

