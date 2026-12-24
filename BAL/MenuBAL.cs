using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;


namespace BAL
{
    public class MenuBAL
    {
        public DataSet GetROlebasedmultilevellinks(string RoleID, string ModuleID, string SubModuleID, string UserID, string thirdmoduleid)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetROlebasedmultilevellinks(RoleID, ModuleID, SubModuleID, UserID, thirdmoduleid);
        }

        public long GetSequenceNumber(string TableName)
        {
            long seqno;
            try
            {
                MenuDAL CommonDB = new MenuDAL();
                seqno = CommonDB.GetSequenceNumber(TableName);
            }
            catch (Exception)
            {
                // throw new Exception(ex.Message);
                seqno = 00;
            }
            return seqno;
        }

        public DataSet GetRequests(string DistID, string ProjectID)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetRequests(DistID, ProjectID);
        }


        #region AllDashboardRequests
        public DataSet GetCOLDashboardRequests(string DistID)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetCOLDashboardRequests(DistID);
        }
        public DataSet GetCOLDashboardRequestsSPL(string DistID)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetCOLDashboardRequestsSPL(DistID);
        }
        public DataSet GetDashboardRequestsStatelevel()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetDashboardRequestsStatelevel();
        }
        public DataSet GetProjectWiseApprovedPNs()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetProjectWiseApprovedPNs();
        }
        public DataSet GetProjectWiseApprovedPNsHome()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetProjectWiseApprovedPNsHome();
        }
        public DataSet GetProjectWiseApprovedDDs()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetProjectWiseApprovedDDs();
        }
        //
        public DataSet GetRandRDetails()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetRandRDetails();
        }
        public DataSet GetProjectWiseApprovedPNsHomeScroll()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetProjectWiseApprovedPNsHomeScroll();
        }

        public DataSet GetRR()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetRRDetails();
        }
        public DataSet GetProjectWiseApprovedDDsHomeScroll()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetProjectWiseApprovedDDsHomeScroll();
        }


        public DataSet GetJC_DashboardRequests(string DistID)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetJC_DashboardRequests(DistID);
        }
        public DataSet GetDRO_DashboardRequests(string DistID)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetDRO_DashboardRequests(DistID);
        }
        public DataSet GetLASUPT_DashboardRequests(string DistID)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetLASUPT_DashboardRequests(DistID);
        }
        public DataSet GetSA_DashboardRequests(string DistID)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetSA_DashboardRequests(DistID);
        }
        public DataSet GetCRRDashboardRequests(string DistID)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetCRRDashboardRequests(DistID);
        }
        public DataSet GetLAODashboardRequests(string UserId)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetLAODashboardRequests(UserId);
        }

        public DataSet GetLAODashboardRequestsNew(string UserId)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetLAODashboardRequestsNew(UserId);
        }
        #endregion

        public DataSet GetRequestsPage(DashboardParams objPms)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetRequestsPage(objPms);
        }
        public DataSet GetsurveyData()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetsurveyData();
        }
        public DataTable GetDashboardFirstLevelDataTable()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetDashboardFirstLevelDataTable();
        }
        //GetDailyBrownDataSubmissionStatus
        public DataTable GetDailyBrownDataSubmissionStatus()
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetDailyBrownDataSubmissionStatus();
        }
        public DataTable GetReqDetailsReport(string ProjectId, string ReqId)
        {
            MenuDAL obj = new MenuDAL();
            return obj.GetReqDetailsReport(ProjectId, ReqId);
        }
    }
}
