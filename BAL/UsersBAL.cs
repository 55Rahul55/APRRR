
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BAL
{
    public class UsersBAL
    {
        #region Harish(for BrownDataPdfsScreen)
        public DataSet Get_PDFCount_BrownData()
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_PDFCount_BrownData();
        }
        public DataTable Get_PDFCount_BrownData_Mandal(int DistId)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_PDFCount_BrownData_Mandal(DistId);
        }
        public DataTable Get_PDFCount_BrownData_Habitation(int DistId, int MandalId)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_PDFCount_BrownData_Habitation(DistId,MandalId);
        }
        public DataTable Get_PDF_Details_Habitation_BrownData(int DistId, int MandalId,string Habitation)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_PDF_Details_Habitation_BrownData(DistId, MandalId,Habitation);
        }

        #endregion
        #region (Brown Data Entry Award)--AHK
        public DataTable Insert_BrownDataEntry_Award(BrownDataEntryAwardModal objBrownData, DataTable objLandDetails, DataTable objLand2Land, DataTable objOfferDevelop)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Insert_BrownDataEntry_Award(objBrownData, objLandDetails, objLand2Land, objOfferDevelop);
        }
        public DataTable GetBrownDataEntrydashboard(string Userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetBrownDataEntrydashboard(Userid);
        }
        public DataSet GetBrownDataEntrydetailsbyawardno(string awardno)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetBrownDataEntrydetailsbyawardno(awardno);
        }
        #endregion
        public DataTable GetLoginUserData(string Userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLoginUserData(Userid);
        }
        public string ResetPassword(string UserID)
        {
            try
            {
                UsersDAL objUsers = new UsersDAL();
                return objUsers.ResetPassword(UserID);
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public DataTable GetUser_MobileDetails(string UserID)
        {
            try
            {
                UsersDAL objUsers = new UsersDAL();
                return objUsers.GetUser_MobileDetails(UserID);
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public DataTable Insert_UserIdsallowedforeSign(string UserID, string CreatedBy)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Insert_UserIdsallowedforeSign(UserID, CreatedBy);
        }
        public DataTable GetRegisteredesignusers()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetRegisteredesignusers();
        }

        //asstrro
        public DataTable Get_HhsConformation(string UserID, string Did, string Mid, string Vid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_HhsConformation(UserID, Did, Mid, Vid);
        }

        //HhsApprovedben
        public DataTable Get_HhsApprovedBen(string UserID, string Did, string Mid, string Vid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_HhsApprovedBen(UserID, Did, Mid, Vid);
        }

        public DataTable Save_HhsConformation(HHS_save_params obj_param)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_HhsConformation(obj_param);
        }

        public DataTable Get_HhsConformation_Villages(string Did, string Mid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_HhsConformation_Villages(Did, Mid);
        }
        public DataTable GetLoginUserProfile(string Userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLoginUserProfile(Userid);
        }
        public bool SaveUserLoggedDetails(UsersDAL obj)
        {
            //UsersDAL obj = new UsersDAL();
            return obj.SaveUserLoggedDetails(obj);
        }
        public DataTable GetUserLoginStatus(string UserID, string SessionID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetUserLoginStatus(UserID, SessionID);
        }
        public DataTable GetSequenceNumber(string TABLE_NAME)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetSequenceNumber(TABLE_NAME);
        }

        public static DataTable GetVillagesMstr(string ClusterID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetVillagesMstr(ClusterID);
        }

        public static DataTable GetClusterMstr()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetClusterMstr();
        }
        #region SIA
        //GetProjectName
        public static DataTable GetProject_Name()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetProjectName();
        }
        public DataTable GetSIAGrid(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetSIAExeption(ProjectID);
        }

        //Get_Requisiton_Requests_By_ProjectID

        public DataTable Get_Requisiton_Requests_By_ProjectID(string ProjectID, string did)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectID(ProjectID, did);
        }

        public DataTable Get_Requisiton_Requests_By_ProjectIDCO(string ProjectID, string dist)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectIDCO(ProjectID, dist);
        }
        public DataTable Get_Requisiton_Requests_By_ProjectIDTAH(string ProjectID, string dist)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectIDTAH(ProjectID, dist);
        }
        public DataTable Get_Requisiton_Requests_By_ProjectIDDUPTAH(string ProjectID, string dist)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectIDDUPTAH(ProjectID, dist);
        }
        public DataTable Get_Requisiton_Requests_By_ProjectID_AssignLAO(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectID_AssignLAO(ProjectID, distid);
        }
        public DataTable Get_Requisiton_Requests_By_ProjectID_AssignLAO18Act(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectID_AssignLAO18Act(ProjectID, distid);
        }
        public DataTable Get_Requisiton_Requests_By_ProjectID_AssignLAO18Act_Consent(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectID_AssignLAO18Act_Consent(ProjectID, distid);
        }

        public DataTable Get_Requisiton_Requests_By_ProjectID_AssignLAO_SPL(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectID_AssignLAOSPL(ProjectID, distid);
        }
        public DataTable Get_Requisiton_Requests_By_ProjectID_AssignLAO_SPL18Act(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectID_AssignLAOSPL18Act(ProjectID, distid);
        }
        public DataTable Get_Requisiton_Requests_By_ProjectID_AssignLAO_SPL18Act_Consent(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_Requests_By_ProjectID_AssignLAO_SPL18Act_Consent(ProjectID, distid);
        }

        public DataTable GetSIANonGrid(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetSIANonExeption(ProjectID);
        }


        #endregion

        #region Report
        public DataTable GetRequisitionReport()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetRequisitionReport();
        }
        public DataTable GetLAODD(string laoid, string pid, string did)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLAODD(laoid, pid, did);
        }

        public DataTable GetPurpose(string pid, string appid, string pnid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetPurpose(pid, appid, pnid);
        }
        public DataSet GetColRequestReport(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetColRequestReport(DistId, status, userid);
        }
        public DataSet GetColRequestReport18Act(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetColRequestReport18Act(DistId, status, userid);
        }
        public DataSet GetSECRequestReport(string userId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetSECRequestReport(userId, status);
        }
        public DataSet GetSECRequestReport18Act(string userId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetSECRequestReport18Act(userId, status);
        }
        public DataSet GETREQUISTION_REQUESTS_COMM(string DistId)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GETREQUISTION_REQUESTS_COMM(DistId);
        }
        public DataSet GetLAORequest(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLAORequest(DistId, status, userid);
        }
        public DataSet GetLAORequest18ACT(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLAORequest18ACT(DistId, status, userid);
        }
        public DataSet GetLAORequest18ACT_Consent(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLAORequest18ACT_Consent(DistId, status, userid);
        }
        public DataSet GetLAORequest18act(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLAORequest18act(DistId, status, userid);
        }

        public DataSet GetLAORequestEdit(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLAORequestEdit(DistId, status, userid);
        }
        #region TAH
        public DataSet GetTahRequestReport(string DistId, string status, string user)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetTAHRequest(DistId, status, user);
        }
        public DataSet GetTahRequestReport18ACT(string DistId, string status, string user)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetTAHRequest18ACT(DistId, status, user);
        }
        public DataSet GetTahRequestReportEdit(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetTahRequestReportEdit(DistId, status, userid);
        }

        public DataSet GetLaoRequestReportLAO(string DistId)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLaoRequestReport(DistId);
        }
        #endregion

        public DataSet GetJCRequestReport(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetJCRequestReport(DistId, status);
        }
        public DataSet GetJCRequestReport18ACT(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetJCRequestReport18ACT(DistId, status);
        }
        public DataSet GetDRORequestReport(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDRORequestReport(DistId, status);
        }
        public DataSet GetDRORequestReport18ACT(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDRORequestReport18ACT(DistId, status);
        }

        public DataSet GetDepTAHRequestReport(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDepTAHRequestReport(DistId, status, userid);
        }
        public DataSet GetDepTAHRequestReport18Act(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDepTAHRequestReport18Act(DistId, status, userid);
        }
        public DataSet GetDepTAHRequestReportEDit(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDepTAHRequestReportEDit(DistId, status, userid);
        }

        public DataSet GetAORequestReport(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAORequestReport(DistId, status);
        }
        public DataSet GetAORequestReport18ACT(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAORequestReport18ACT(DistId, status);
        }
        public DataSet GetCORequestReport(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetCOequestReport(DistId, status, userid);
        }
        public DataSet GetCORequestReport18Act(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetCOequestReport18Act(DistId, status, userid);
        }
        public DataSet GetCORequestReportEdit(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetCORequestReportEdit(DistId, status, userid);
        }
        public DataSet GetSECAsstRequestReport(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetSECAsstRequestReport(DistId, status);
        }
        public DataSet GetSECAsstRequestReport18ACT(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetSECAsstRequestReport18ACT(DistId, status);
        }
        public DataSet GetLAORequestReport(string DistId, string status)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAORequestReport(DistId, status);
        }
        public DataSet GetAppendixReportsData(string RegistrationID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsData(RegistrationID);
        }
        public DataSet GetDetailsFormF(string RegistrationID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDetailsFormF(RegistrationID);
        }


        public DataTable GetDetailsFormE1()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDetailsFormE1();
        }

        public DataTable GetDetailsFormE2()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDetailsFormE2();
        }
        public DataSet GetAppendixReportsDataDynamic(string RegistrationID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsDataDynamic(RegistrationID);
        }

        public DataSet GetAppendixReportsDataDynamicCON(string RegistrationID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsDataDynamicCON(RegistrationID);
        }
        public DataSet GetAppendixReportsDataDynamic18ACT(string RegistrationID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsDataDynamic18ACT(RegistrationID);
        }

        public DataSet GetAppendixReportsDataDynamicPreview(string RegistrationID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsDataDynamicPreview(RegistrationID);
        }
        public DataSet GetAppendixReportsDataDynamicPreview18ACT(string RegistrationID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsDataDynamicPreview18ACT(RegistrationID);
        }
        public DataSet GetAppendixReportsDataLAO(string ProjectID, string DistId, string pnid, string Autoddid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsDataLAO(ProjectID, DistId, pnid, Autoddid);
        }

        public DataSet GetAppendixReportsDataLAODynamic(string ProjectID, string DistId, string pnid, string Autoddid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsDataLAODynamic(ProjectID, DistId, pnid, Autoddid);
        }


        public DataSet GetAppendixReportsDataLAODynamicCON(string ProjectID, string DistId, string pnid, string Autoddid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAppendixReportsDataLAODynamicCON(ProjectID, DistId, pnid, Autoddid);
        }

        public DataSet GetAbstarctDDDynamic(string ProjectID, string DistId, string mandalID, string villageID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAbstarctDDDynamic(ProjectID, DistId, mandalID, villageID);
        }
        public DataTable GetRCNODate(string idk)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetRCNODate(idk);
        }

        public DataSet GetFormVIData(string ProjectId)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetFormVIData(ProjectId);
        }

        #endregion
        public DataTable GetAPSHCLHouseSitePattaDataUIDWise(string UIDNUMBER)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetAPSHCLHouseSitePattaDataUIDWise(UIDNUMBER);
        }

        public bool UpdatePasswordDetails(string strUserID, string strPassword)
        {
            UsersDAL obj = new UsersDAL();
            return obj.UpdatePasswordDetails(strUserID, strPassword);
        }
        public bool UpdateUser(string username, string emailid, string mobileno, string userid, string createdby, string desig, string cfms, string age, string father, string address)
        {
            UsersDAL obj = new UsersDAL();
            return obj.UpdateUser(username, emailid, mobileno, userid, createdby, desig, cfms, age, father, address);
        }
        public string[] Getlayouts(string prefix)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Getlayouts(prefix);
        }
        public DataTable Getlayoutsdetails(string layoutid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Getlayoutsdetails(layoutid);
        }
        public DataTable GetSubDivision(string distid, string user)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetSubDivision(distid, user);
        }
        public DataTable Getmandal(string distid, string user)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Getmandal(distid, user);
        }


        public DataTable Getvillage(string distid, string mid, string user)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Getvillage(distid, mid, user);
        }
        public DataTable GetDistricts()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDistricts();
        }
        public DataTable GetDivision(string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDivision(distid);
        }
        public DataTable GetLayoutbydist(string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLayoutbydist(distid);
        }
        public DataTable Getlayoutsdetailsbyid(string lid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Getlayoutsdetailsbyid(lid);
        }

        public DataTable GetLayoutbydistroads(string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetLayoutbydistroads(distid);
        }
        public DataTable Getlayoutsdetailsbyidroads(string lid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Getlayoutsdetailsbyidroads(lid);
        }
        public bool UpdateLayoutdetails(string distid, string divid, string subdivid, string lid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.UpdateLayoutdetails(distid, divid, subdivid, lid);
        }
        public bool UpdateRoadsLayoutdetails(string distid, string divid, string subdivid, string lid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.UpdateRoadsLayoutdetails(distid, divid, subdivid, lid);
        }


        #region " Dashboard Charts "

        public DataSet GetBeneficiaryProcessData(string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetBeneficiaryProcessData(distid);
        }
        public DataTable GetDashBoardCRRData()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDashBoardCRRData();
        }

        public DataTable GetDoughnutChartsProjects()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDoughnutChartsProjects();
        }
        public DataTable GetProjectsNew()
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetProjectsNew();
        }
        public DataTable GetProjectwiseSHReport(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetProjectwiseSHReport(ProjectID);
        }


        //GetProjectsNew
        public DataTable GetDoughnutChartsDistricts(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDoughnutChartsDistricts(ProjectID);
        }
        public DataTable GetDoughnutChartsData(string ProjectID, string DistrictID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDoughnutChartsData(ProjectID, DistrictID);
        }


        #endregion


        public int UserPasswordReset(string UserID)
        {
            try
            {
                UsersDAL objUsers = new UsersDAL();
                return objUsers.UserPasswordReset(UserID);
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public int InsertOTPDetails(string UserID, string OTP)
        {
            try
            {
                UsersDAL objUsers = new UsersDAL();
                return objUsers.InsertOTPDetails(UserID, OTP);
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public DataTable GetUserOTPAttempts(string UserID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetUserOTPAttempts(UserID);
        }

        public int UpdateUserPhonenumber(string UserID, string phonenumber, string updatedby)
        {
            try
            {
                UsersDAL objUsers = new UsersDAL();
                return objUsers.UpdateUserPhonenumber(UserID, phonenumber, updatedby);
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }



        #region User Registration

        public DataTable Get_DeptType()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_DeptType();
        }
        public DataTable GetForm6Data(string idk)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetForm6Data(idk);
        }

        public DataSet GetReferenceData(string ProjectId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetReferenceData(ProjectId);
        }

        public DataTable GetProjectIdData(string ProjectId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIdData(ProjectId);
        }

        public DataTable Get_DeptCategory(string DepartmentId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_DeptCategory(DepartmentId);
        }

        //public int Save_UserRegistration(UserReg_Params objparams)
        //{
        //    UsersDAL objdal = new UsersDAL();
        //    return objdal.Save_UserRegistration(objparams);
        //}
        public DataTable Save_UserRegistration(UserReg_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_UserRegistration(objparams);
        }

        public DataTable Update_ViewRegDetails(UserReg_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_ViewRegDetails(objparams);
        }


        public DataTable Get_Departments()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Departments();
        }

        public DataTable Get_Districts()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Districts();
        }
        public DataSet BindGrids(string Did, string Mid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.BindGrids(Did, Mid);
        }
        public DataTable BindHabitationGrids(string Did, string Mid, string hname)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.BindHabitationGrids(Did, Mid, hname);
        }
        public DataSet BindProjectwiseGrids(string Did, string Mid, string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.BindProjectwiseGrids(Did, Mid, pid);
        }
        public DataTable BindLATobeprocessed(string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.BindLATobeprocessed(pid);
        }

        public DataTable BindAgrilandstatus(string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.BindAgrilandstatus(pid);
        }
        public DataSet GetPNData(string PId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNData(PId);
        }

        public DataSet GetPNDataDynamic(string PId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNDataDynamic(PId);
        }
        public DataSet GetPNDataDynamic18ACT(string PId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNDataDynamic18ACT(PId);
        }
        public DataSet GetPNDataDynamic18ACTConsent(string PId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNDataDynamic18ACTConsent(PId);
        }

        public DataSet GetPublishedDetailsConsent(string type, string appid, string formcid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPublishedDetailsConsent(type, appid, formcid);
        }
        public DataSet GetCalc(string Distid, string projectid, string Appid, string PIN, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetCalc(Distid, projectid, Appid, PIN, DDID);
        }

        public DataSet GetVal(string Distid, string projectid, string Appid, string PIN, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetVal(Distid, projectid, Appid, PIN, DDID);
        }
        public DataTable Get_Mandal(string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Mandal(DistID);
        }

        public DataTable Get_Mandal_PN(string DistID, string pid, string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Mandal_PN(DistID, pid, regid);
        }
        public DataTable Get_Mandal_PN18ACT(string DistID, string pid, string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Mandal_PN18ACT(DistID, pid, regid);
        }

        public DataTable Get_Village(string DistID, string MandalID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Village(DistID, MandalID);
        }
        public DataTable Get_Village_PN(string DistID, string MandalID, string pid, string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Village_PN(DistID, MandalID, pid, regid);
        }

        public DataTable Get_Village_PN18ACt(string DistID, string MandalID, string pid, string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Village_PN18ACt(DistID, MandalID, pid, regid);
        }
        public DataTable Get_Form6A_Survey(string Regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form6A_Survey(Regid);
        }
        public DataTable Get_Form6A_Survey18Act(string Regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form6A_Survey18Act(Regid);
        }

        #endregion


        #region AppointmentofLAO

        public DataTable GetProjectID(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectID(did);
        }
        public DataTable GetProjectID18Act(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectID18Act(did);
        }
        public DataTable GetProjectID18Act_Consent(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectID18Act_Consent(did);
        }
        public DataTable GetProjectIDPNCoLApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDPNCoLApprovel(did, userid);
        }
        public DataTable GetProjectIDPNCoLApprovel18act(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDPNCoLApprovel18act(did, userid);
        }
        public DataTable GetProjectIDPNCoLApprovel18actConsent(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDPNCoLApprovel18actConsent(did, userid);
        }
        public DataTable GetProjectIDSIACoLApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSIACoLApprovel(did, userid);
        }
        public DataTable GetProjectIDDDoLApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDDDCoLApprovel(did, userid);
        }
        public DataTable GetProjectIDFormIXColl(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDFormIXColl(did, userid);
        }
        public DataTable GetProjectIDForwardedLAO(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDForwardedLAO(did, userid);
        }
        public DataTable GetProjectIDSPLCBrawandata(string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCBrawandata(userid);
        }
        public DataTable GetProjectIDjcBrawandata(string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDjcBrawandata(userid);
        }
        public DataTable GetLAOUSers(string PID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetLAOUSers(PID, userid);
        }

        public DataTable GetLAOUSers18ACT(string PID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetLAOUSers18ACT(PID, userid);
        }
        public DataTable GetDTAHUSers(string PID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDTAHUSers(PID, userid);
        }

        public DataTable GetDTAHUSers_Consent(string PID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDTAHUSers_Consent(PID, userid);
        }

        public DataTable GetRIUSers(string PID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetRIUSers(PID, userid);
        }
        public DataTable GetDIOSUSers(string PID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDIOSUSers(PID, userid);
        }
        public DataTable GetSurveyorUSers(string PID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSurveyorUSers(PID, userid);
        }
        public DataTable GetDEOUSers(string PID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDEOUSers(PID, userid);
        }
        public DataTable GetProjectIDForwardedTAH(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDForwardedTAH(did, userid);
        }
        public DataTable GetProjectIDForwardedDTAH(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDForwardedDTAH(did, userid);
        }
        public DataTable GetProjectIDForwardedDIOS(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDForwardedDIOS(did, userid);
        }
        public DataTable GetProjectIDForwardedCO(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDForwardedCO(did, userid);
        }
        //GetProjectsID(string DistID) Fetch_Details
        public DataTable Fetch_Details(string IDK)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Fetch_Details(IDK);
        }


        //GetProjectsMenu
        public DataTable GetProjectsMenu(string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectsMenu(DistID);
        }


        public DataTable GetProjectsID(string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectsID(DistID);
        }

        public DataTable GetProjectBasedDistricts(string ProjectID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectBasedDistricts(ProjectID);
        }

        public DataTable Save_AppointmentLAO(DataTable objparams, LAO_Params lAO_Params)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentLAO(objparams, lAO_Params);
        }

        public DataTable Save_AppointmentLAOJC(DataTable objparams, LAO_Params lAO_Params)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentLAOJC(objparams, lAO_Params);
        }



        public DataTable Save_AppointmentSPLC(DataTable objparams, LAO_Params lAO_Params)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentSPLC(objparams, lAO_Params);
        }
        public DataTable Save_AppointmentSPLC_2018(DataTable objparams, LAO_Params lAO_Params)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentSPLC_2018(objparams, lAO_Params);
        }


        public DataTable Save_AppointmentSPLC_Dept(DataTable objparams, LAO_Params lAO_Params)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentSPLC_Dept(objparams, lAO_Params);
        }

        public DataTable Save_AppointmentSPLCBrawndata(DataTable objparams, LAO_Params lAO_Params)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentSPLC_Browndata(objparams, lAO_Params);
        }

        public int Update_AppointmentLAO(UpdateLAO_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_AppointmentLAO(objparams);
        }

        public int DeleteDetails(string ProjectID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.DeleteDetails(ProjectID);
        }

        public int Delete_AppointmentDetails(string Unq_UserId, string IDK)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Delete_AppointmentDetails(Unq_UserId, IDK);
        }
        public DataTable Get_LAODetails(string ProjecId, string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_LAODetails(ProjecId, did, userid);
        }
        public DataTable Get_LAODetailsJC(string ProjecId, string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_LAODetailsJC(ProjecId, did, userid);
        }


        public DataTable Get_LAODetailsBrawndata(string ProjecId, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_LAODetailsBrawndata(ProjecId, did);
        }
        #endregion

        #region DDEntry
        public DataTable InsertDDEntryDetails(DDEntryParams objParams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.InsertDDEntryDetails(objParams);
        }
        #endregion


        #region AppointmentofTahsildar
        public DataTable Save_AppointmentTahsildarDetails(AppointmentTahsildar_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentTahsildarDetails(objparams);
        }
        public DataTable GetTahsildarDetails(string ProjectID, string DistID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetTahsildarDetails(ProjectID, DistID, userid);
        }
        public DataTable GetProjects(string ProjectID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjects(ProjectID);
        }
        public int DeleteTahsildarDetails(string TAHUserID, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.DeleteTahsildarDetails(TAHUserID, AutoId);
        }
        public DataTable FetchTahsildarDetails(string TAHUserID, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.FetchTahsildarDetails(TAHUserID, AutoId);
        }
        public int UpdateTahsildarDetails(AppointmentTahsildar_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateTahsildarDetails(obj);
        }


        public DataTable FetchLaoDetails(string UserId, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.FetchLaoDetails(UserId, AutoId);
        }
        #region GeneratePN
        public DataTable GetPNLAODetails(string ProjectId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNLAODetails(ProjectId);
        }
        public DataSet GetPNLAODetailsByID(string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNLAODetailsByID(PNID);
        }
        #endregion
        #endregion

        #region AppointmentofDeputyTahsildar
        public DataTable GetProjectByDistID(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectByDistID(did);
        }
        public DataTable Save_AppointmentDeputyTahsildarDetails(AppointmentDeputyTahsildar_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentDeputyTahsildarDetails(obj);

        }

        public DataTable GetDeputyTahsildarDetails(string ProjectID, string DistID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDeputyTahsildarDetails(ProjectID, DistID, userid);
        }


        public DataTable FetchDeputyTahsildarDetails(string TAHUserID, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.FetchDeputyTahsildarDetails(TAHUserID, AutoId);
        }

        public int UpdateDeputyTahsildarDetails(AppointmentDeputyTahsildar_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateDeputyTahsildarDetails(obj);
        }

        public int DeleteDeputyTahsildarDetails(string TAHUserId, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.DeleteDeputyTahsildarDetails(TAHUserId, AutoId);
        }


        #endregion

        #region AppointmentofComputerOperator
        public DataTable Save_Appointment_CO(Appointment_CO_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_Appointment_CO(obj);

        }
        public DataTable Get_Appointment_CO(string ProjectID, string DistID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Appointment_CO(ProjectID, DistID, userid);
        }


        public DataTable Fetch_CO(string CO_UserID, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Fetch_CO(CO_UserID, AutoId);
        }

        public DataSet GetApportionment(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string AwardNo, string Surveyno, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetApportionment(did, ProjectID, RequisitionNo, PIN, DDID, AwardNo, Surveyno, LandType);
        }
        public DataSet GetLandtolanddetails(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string AwardNo, string Surveyno, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetLandtolanddetails(did, ProjectID, RequisitionNo, PIN, DDID, AwardNo, Surveyno, LandType);
        }
        public DataSet GetbanksFormIX()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetbanksFormIX();
        }
        public DataSet GetApportionmentFormIX(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string AwardNo, string Surveyno, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetApportionmentFormIX(did, ProjectID, RequisitionNo, PIN, DDID, AwardNo, Surveyno, LandType);
        }

        public DataSet GetApportionmentFormIXnew(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string AwardNo, string Surveyno, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetApportionmentFormIXnew(did, ProjectID, RequisitionNo, PIN, DDID, AwardNo, Surveyno, LandType);
        }
        public DataSet GetApportionmentCOL(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string AwardNo, string Surveyno, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetApportionmentCOL(did, ProjectID, RequisitionNo, PIN, DDID, AwardNo, Surveyno, LandType);
        }
        public DataSet GetAwardNo(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string landtype)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetAwardNo(did, ProjectID, RequisitionNo, PIN, DDID, landtype);
        }
        public DataSet GetAwardNoCOL(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string landtype)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetAwardNoCOL(did, ProjectID, RequisitionNo, PIN, DDID, landtype);
        }
        public DataSet GetSurveyNo(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string ANo, string landtype)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSurveyNo(did, ProjectID, RequisitionNo, PIN, DDID, ANo, landtype);
        }

        public DataSet GetSurveyNoCOL(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string ANo, string landtype)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSurveyNoCOL(did, ProjectID, RequisitionNo, PIN, DDID, ANo, landtype);
        }
        public int Update_CO(Appointment_CO_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_CO(obj);
        }
        public int Delete_CO(string COUserID, string IDK)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Delete_CO(COUserID, IDK);
        }

        #endregion

        #region SeniorAssistant / RI
        public DataTable GetProjectIDForwardedSRI(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDForwardedSRI(did, userid);
        }


        public DataTable Save_AppointmentSpecialRIDetails(AppointmentSpecialRI_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentSpecialRIDetails(obj);

        }

        public DataTable GetSpecialRIDetails(string ProjectID, string DistID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSpecialRIDetails(ProjectID, DistID, userid);
        }


        public DataTable FetchSpecialRIDetails(string RIUserID, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.FetchSpecialRIDetails(RIUserID, AutoId);
        }

        public int UpdateSpecialRIDetails(AppointmentSpecialRI_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSpecialRIDetails(obj);
        }

        public int DeleteSpecialRIDetails(string RIUserID, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.DeleteSpecialRIDetails(RIUserID, AutoId);
        }


        #endregion

        #region Dy.Inspector of Survey
        //GetProjectIDForwardedDeputyInspectorDI Save_AppointmentDeputyInspectorDetailsDI GetDeputyInspectorDetailsDI
        //FetchDeputyInspectorDetailsDI UpdateDeputyInspectorDetailsDI DeleteDeputyInspectorDetailsDI
        public DataTable GetProjectIDForwardedDeputyInspectorDI(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDForwardedDeputyInspectorDI(did, userid);
        }


        public DataTable Save_AppointmentDeputyInspectorDetailsDI(AppointmentDeputyInspectorSurvey_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AppointmentDeputyInspectorDetailsDI(obj);

        }

        public DataTable GetDeputyInspectorDetailsDI(string ProjectID, string DistID, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDeputyInspectorDetailsDI(ProjectID, DistID, userid);
        }


        public DataTable FetchDeputyInspectorDetailsDI(string DIUserID, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.FetchDeputyInspectorDetailsDI(DIUserID, AutoId);
        }

        public int UpdateDeputyInspectorDetailsDI(AppointmentDeputyInspectorSurvey_Params obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateDeputyInspectorDetailsDI(obj);
        }

        public int DeleteDeputyInspectorDetailsDI(string DIUserID, string AutoId)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.DeleteDeputyInspectorDetailsDI(DIUserID, AutoId);
        }
        #endregion

        #region FinalParam
        public DataTable GetFinalMVValuation(Valuationparams objparams)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetFinalMVValuation(objparams);
        }
        #endregion

        #region AwardEnquiry
        public DataTable GetSurveyNo_AwardEnquiryNotice(string DistID, string ProjectID, string ReqID, string PNID, string DDID, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSurveyNo_AwardEnquiryNotice(DistID, ProjectID, ReqID, PNID, DDID, LandType);
        }

        public DataTable Save_AwardEnquiryNotice(AwardEnquiryNoticeParams objnotice)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_AwardEnquiryNotice(objnotice);
        }
        public DataTable Insert_Add_tree_To_Master(string Treetype, string Treename)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Insert_Add_tree_To_Master(Treetype, Treename);
        }
        public DataSet Get_AwardEnquiryNoticeDetails(string ProjectID, string ReqNo, string PNID, string DDID, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_AwardEnquiryNoticeDetails(ProjectID, ReqNo, PNID, DDID, LandType);
        }


        #endregion

        #region ChangeRequest
        public DataTable SaveChangerequest(ChangeRequestParams objp)
        {
            UsersDAL obj = new UsersDAL();
            return obj.SaveChangerequest(objp);
        }
        #endregion
        #region PossesionDetails
        public DataTable Save_PossessionHandedDetails(PossessionHandedParams objPossession)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_PossessionHandedDetails(objPossession);
        }
        public DataTable GetAwardNo_PossessionHandedOver(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string landtype)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetAwardNo_PossessionHandedOver(did, ProjectID, RequisitionNo, PIN, DDID, landtype);
        }
        public DataTable Get_PossessionHandedDetails(int LandType, string ProjectID, string ReqNo, string PNID, string DDID, string AwardNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PossessionHandedDetails(LandType, ProjectID, ReqNo, PNID, DDID, AwardNo);
        }
        #endregion

        public DataTable Save_Form6A(Form6A_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_Form6A(objparams);
        }
        public DataTable Save_Form6A18ACT(Form6A_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_Form6A18ACT(objparams);
        }

        public DataTable Save_Form6A18ACT_Consent(Form6A_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_Form6A18ACT_Consent(objparams);
        }

        public DataTable Save_Form_6B(FormParamsB objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_Form_6B(objparams);
        }

        public DataTable Save_Form_D(FormParamsD objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_Form_D(objparams);
        }

        public DataTable Save_Form_D_Consent(FormParamsD objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_Form_D_Consent(objparams);
        }

        public DataTable Update_Form_D_COL(FormParamsD objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_Form_D_COL(objparams);
        }
        public DataTable Update_Form_D_COL_Consent(FormParamsD objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_Form_D_COL_Consent(objparams);
        }
        public DataTable UpdateFormDPATh(string ID, string filepath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateFormDPATh(ID, filepath);
        }
        public DataTable UpdateFormDPAThConsent(string ID, string filepath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateFormDPAThConsent(ID, filepath);
        }
        public DataTable Get_Form_6B(string DistID, string ProjectID, string ReqNo, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form_6B(DistID, ProjectID, ReqNo, PNID);
        }

        public int Update_QR_Form6b(string idk, byte[] qrbyte, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_QRCode6B(idk, qrbyte, LandType);
        }
        public int Update_QR_AwardNotice(string idk, byte[] qrbyte, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_QR_AwardNotice(idk, qrbyte, LandType);
        }
        public DataSet Get_Form_6B2(string DistID, string ProjectID, string ReqNo, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form_6B2(DistID, ProjectID, ReqNo, PNID);
        }
        public DataSet New_Get_Form_6BPN(string ProjectID, string ReqNo, string PNID, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.New_Get_Form_6BPN(ProjectID, ReqNo, PNID, LandType);
        }
        public DataSet New_Get_BC(string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.New_Get_BC(PNID);
        }
        public DataTable Get_ProjectName_6B(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_6B(DistID, UserID);
        }
        public DataTable Get_Bind_ExtentFormC(string ProjectId, string RegNo, string FormC, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Bind_ExtentFormC(ProjectId, RegNo, FormC, LandType);
        }
        public DataTable Get_Bind_ExtentFormCConsent(string ProjectId, string RegNo, string FormC, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Bind_ExtentFormCConsent(ProjectId, RegNo, FormC, LandType);
        }

        public DataTable Get_ProjectName_RegNo(string ProjectID, string UserID, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_ReqNo(ProjectID, UserID, DistID);
        }

        public DataTable Get_ProjectName_RegNoConsent(string ProjectID, string UserID, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_ReqNoConsent(ProjectID, UserID, DistID);
        }

        public DataTable Get_ProjectName_RegNo_Publication(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_Publication(ProjectID, UserID, type, DistID);
        }

        public DataTable Get_ProjectName_RegNo_Publication_Consent(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_Publication_Consent(ProjectID, UserID, type, DistID);
        }
        public DataTable Get_ProjectName_RegNo_FORME(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORME(ProjectID, UserID, type, DistID);
        }
        public DataTable Get_ProjectName_RegNo_FORME_ViewAwardConsent(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORME_ViewAwardConsent(ProjectID, UserID, type, DistID);
        }
        public DataTable Get_ProjectName_RegNo_FORME_AwardConsent(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORME_AwardConsent(ProjectID, UserID, type, DistID);
        }
        public DataTable Get_ProjectName_RegNo_FORME_DLNCConsent(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORME_DLNCConsent(ProjectID, UserID, type, DistID);
        }
        public DataTable Get_ProjectName_RegNo_FORME_Consent(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORME_Consent(ProjectID, UserID, type, DistID);
        }
        public DataTable Get_ProjectName_RegNo_FORM_G3(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORM_G3(ProjectID, UserID, type, DistID);
        }

        public DataTable Get_ProjectName_RegNo_FORMF_Downloads(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORMF_Downloads(ProjectID, UserID, type, DistID);
        }
        public DataTable Get_ProjectName_RegNo_FORMG(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORMG(ProjectID, UserID, type, DistID);
        }
        public DataTable Get_ProjectName_RegNo_FORM_F(string ProjectID, string UserID, string type, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_FORM_F(ProjectID, UserID, type, DistID);
        }
        //public DataTable Get_ProjectName_PN_FORME(string ProjectID, string UserID, string type, string reqid)
        //{
        //    UsersDAL objdal = new UsersDAL();
        //    return objdal.Get_ProjectName_PN_FORME(ProjectID, UserID, type, reqid);
        //}
        public DataTable Get_ProjectName_PN_FORME(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_FORME(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_ProjectName_PN_FORME_Consent(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_FORME_Consent(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_ProjectName_PN_Award(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_Award(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_ProjectName_PN_FORME_ViewAwardConsent(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_FORME_ViewAwardConsent(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_ProjectName_PN_FORME_AwardConsent(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_FORME_AwardConsent(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_ProjectName_PN_FORME_DLNCConsent(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_FORME_DLNCConsent(ProjectID, UserID, type, reqid);
        }
        //public DataTable Get_ProjectName_PN_FORME_Consent(string ProjectID, string UserID, string type, string reqid)
        //{
        //    UsersDAL objdal = new UsersDAL();
        //    return objdal.Get_ProjectName_PN_FORME_Consent(ProjectID, UserID, type, reqid);
        //}
        public DataTable Get_ProjectName_PN_Publication(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_Publication(ProjectID, UserID, type, reqid);
        }

        public DataTable Get_ProjectName_PN_Publication_Consent(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_Publication_Consent(ProjectID, UserID, type, reqid);
        }

        public DataTable Get_ProjectName_PN_FORM_G3(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_FORM_G3(ProjectID, UserID, type, reqid);
        }
        //Get_ProjectName_PN_FORM_G3
        public DataTable Get_ProjectName_PN_FORMF(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PN_FORMF(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_ProjectName_FormC_FORMF_Download(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_FormC_FORMF_Download(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_ProjectName_FormC_FORMG(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_FormC_FORMG(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_ProjectName_FormC_DD(string ProjectID, string UserID, string PNID, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_FormC_DD(ProjectID, UserID, PNID, reqid);
        }
        public DataTable UpdateAcceptence(string idk, string LandType, string Acceptance_Doc,string remarks)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateAcceptence(idk, LandType, Acceptance_Doc, remarks);
        }
        public DataTable Get_ProjectName_FormC_FORM_F(string ProjectID, string UserID, string type, string reqid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_FormC_FORM_F(ProjectID, UserID, type, reqid);
        }
        public DataTable Get_Agri_NonAgri_FORME(string ProjectID, string Appid, string type, string formcid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Agri_NonAgri_FORME(ProjectID, Appid, type, formcid);
        }
        public DataTable Get_Agri_NonAgri_FORM_G3(string ProjectID, string Appid, string type, string formcid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Agri_NonAgri_FORM_G3(ProjectID, Appid, type, formcid);
        }
        public DataTable Get_SurveyNo_Award(string ProjectID, string Appid, string type, string formcid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_SurveyNo_Award(ProjectID, Appid, type, formcid);
        }
        public DataTable Get_Agri_NonAgri_FORM_G3_ViewAwardConsent(string ProjectID, string Appid, string type, string formcid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Agri_NonAgri_FORM_G3_ViewAwardConsent(ProjectID, Appid, type, formcid);
        }
        public DataTable Get_Agri_NonAgri_FORM_G3_AwardConsent(string ProjectID, string Appid, string type, string formcid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Agri_NonAgri_FORM_G3_AwardConsent(ProjectID, Appid, type, formcid);
        }

        public DataTable Get_Agri_NonAgri_FORM_F(string ProjectID, string Appid, string type, string formcid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Agri_NonAgri_FORM_F(ProjectID, Appid, type, formcid);
        }
        public DataTable Get_Agri_NonAgri_FORM_G(string ProjectID, string Appid, string type, string formcid, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Agri_NonAgri_FORM_G(ProjectID, Appid, type, formcid, DDID);
        }
        public DataTable Get_Agri_NonAgri_FORM_F_Download(string ProjectID, string Appid, string type, string formcid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Agri_NonAgri_FORM_F_Download(ProjectID, Appid, type, formcid);
        }
        public DataTable Get_Agri_NonAgri_FORM_G_Download(string ProjectID, string Appid, string type, string formcid, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Agri_NonAgri_FORM_G_Download(ProjectID, Appid, type, formcid, DDID);
        }
        public DataTable Get_ProjectName_RegNo_COL(string ProjectID, string UserID, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_COL(ProjectID, UserID, DistID);
        }

        public DataTable Get_ProjectName_RegNo_COL_Consent(string ProjectID, string UserID, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_RegNo_COL_Consent(ProjectID, UserID, DistID);
        }
        public DataTable Get_ProjectName_From_D(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_From_D(DistID, UserID);
        }
        public DataTable Get_ProjectName_From_D_ViewAwardConsent(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_From_D_ViewAwardConsent(DistID, UserID);
        }
        public DataTable Get_ProjectName_From_D_AwardConsent(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_From_D_AwardConsent(DistID, UserID);
        }
        public DataTable Get_ProjectName_From_D_DLNCConsent(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_From_D_DLNCConsent(DistID, UserID);
        }

        public DataTable Get_ProjectName_From_DConsent(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_From_DConsent(DistID, UserID);
        }

        public DataTable Get_ProjectName_From_D_Consent(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_From_D_Consent(DistID, UserID);
        }
        public DataTable Insert_PN_Publications_18ACT(PNPublications18ACT PNpublic)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Insert_PN_Publications_18ACT(PNpublic);
        }

        public DataTable Insert_PN_Publications_18ACT_Consent(PNPublications18ACT PNpublic)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Insert_PN_Publications_18ACT_Consent(PNpublic);
        }

        public DataTable Get_PNPublication_18ACT(string Agri_NonAgri, string Project_ID, string Requisition_ID, string Form_C_ID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PNPublication_18ACT(Agri_NonAgri, Project_ID, Requisition_ID, Form_C_ID);
        }

        public DataTable Get_PNPublication_18ACT_Consent(string Agri_NonAgri, string Project_ID, string Requisition_ID, string Form_C_ID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PNPublication_18ACT_Consent(Agri_NonAgri, Project_ID, Requisition_ID, Form_C_ID);
        }

        public DataTable Get_ProjectName_Form_G3(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_Form_G3(DistID, UserID);
        }

        public DataTable Get_ProjectName_Form_F(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_Form_F(DistID, UserID);
        }

        public DataTable Get_Details_From_D(string ProjectId, string RegNo, string FormCNo, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_D(ProjectId, RegNo, FormCNo, type);
        }

        public DataTable Get_Details_From_D_Consent(string ProjectId, string RegNo, string FormCNo, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_D_Consent(ProjectId, RegNo, FormCNo, type);
        }


        public DataSet Get_Details_From_D_COL(string ProjectId, string RegNo, string FormCNo, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_D_COL(ProjectId, RegNo, FormCNo, type);
        }
        public DataSet Get_Details_From_D_COL_Consent(string ProjectId, string RegNo, string FormCNo, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_D_COL_Consent(ProjectId, RegNo, FormCNo, type);
        }
        public DataSet Get_Details_From_D_DOC(string ProjectId, string RegNo, string FormCNo, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_D_DOC(ProjectId, RegNo, FormCNo, type);
        }
        public DataSet Get_Details_From_D_DOC_Consent(string ProjectId, string RegNo, string FormCNo, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_D_DOC_Consent(ProjectId, RegNo, FormCNo, type);
        }
        public DataSet Get_Details_From_E_DOC(string ProjectId, string RegNo, string FormCNo, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_E_DOC(ProjectId, RegNo, FormCNo, type);
        }
        public DataSet Get_Details_From_F_DOC(string ProjectId, string RegNo, string FormCNo, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_F_DOC(ProjectId, RegNo, FormCNo, type);
        }
        public DataSet Get_Details_From_G_DOC(string ProjectId, string RegNo, string FormCNo, string type, string IDK)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_G_DOC(ProjectId, RegNo, FormCNo, type, IDK);
        }
        public DataSet Get_Details_From_GIII_DOC(string ProjectId, string RegNo, string FormCNo, string type, string IDK)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_GIII_DOC(ProjectId, RegNo, FormCNo, type, IDK);
        }
        public DataTable Get_Details_From_D_DOC_File(string FormCNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Details_From_D_DOC_File(FormCNo);
        }
        public DataTable Get_ProjectName_Form_C(string ProjectID, string RegNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_Form_C(ProjectID, RegNo);
        }

        public DataTable Get_ProjectName_Form_C_Consent(string ProjectID, string RegNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_Form_C_Consent(ProjectID, RegNo);
        }

        public DataTable Get_PN_Form_D(string ProjectID, string RegNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PN_Form_D(ProjectID, RegNo);
        }
        public DataTable Get_PN_Form_D_Consent(string ProjectID, string RegNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PN_Form_D_Consent(ProjectID, RegNo);
        }
        #region ProjectStatus
        public DataTable Get_All_ApprovedProjects()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_All_ApprovedProjects();
        }
        public DataTable Get_ApprovedProjectwise_ReqNo(string ProjectID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ApprovedProjectwise_ReqNo(ProjectID);
        }

        public DataSet GetProjectStatus(string ProjectId, string ReqNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectStatus(ProjectId, ReqNo);
        }

        #endregion

        //Possession Taken Start

        public DataTable Get_ProjectName_PossessionTaken(string DistID, string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName_PossessionTaken(DistID, UserID);
        }

        public DataTable Get_RequisitionId_PossessionTaken(string ProjectId, string UserID, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_RequisitionId_PossessionTaken(ProjectId, UserID, DistID);
        }

        public DataTable Get_PnID_By_RequisitionPossessionTaken(string ProjectID, string ReqNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PnID_By_RequisitionPossessionTaken(ProjectID, ReqNo);
        }

        public DataTable GetDDPossessionTaken(string DistID, string ProjectID, string Req_ID, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDDPossessionTaken(DistID, ProjectID, Req_ID, PNID);
        }

        public DataSet GetAwardNoPossessionTaken(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string landtype)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetAwardNoPossessionTaken(did, ProjectID, RequisitionNo, PIN, DDID, landtype);
        }

        public DataTable getpossessiontaken(int Landtype, string Projectid, string Reg_Id, string Pnid, string DDid, string Awardno)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.getpossessiontaken(Landtype, Projectid, Reg_Id, Pnid, DDid, Awardno);
        }

        public DataTable UpdatePossession(PossessionTakenUpdate pt)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdatePossession(pt);
        }

        //Possession Taken End

        //integrationwithamaravathi

        public DataTable Integrationwithamaravathi(Intigrationamaravathi iwa)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Integrationwithamaravathi_Insert(iwa);
        }
        public DataTable get_HHS_Idsfor_Polavaram()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.get_HHS_Idsfor_Polavaram();
        }


        public DataTable Get_Habitation_Wise_Details()
        {
            try
            {
                UsersDAL objdal = new UsersDAL();

                DataTable dt = objdal.Get_Habitation_Wise_Details();
                return dt;
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public DataTable Get_Habitation_Cluster_Wise_Details()
        {
            try
            {
                UsersDAL objdal = new UsersDAL();

                DataTable dt = objdal.Get_Habitation_Cluster_Wise_Details();
                return dt;
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public DataTable IntegrationwithamaravathiHHS_Docs_Insert(IntigrationamaravathiHHSDocs iwa)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.IntegrationwithamaravathiHHS_Docs_Insert(iwa);
        }
        public DataTable IntegrationwithamaravathiHHS_Cattle_Insert(IntigrationamaravathiHHSCattle iwa)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.IntegrationwithamaravathiHHS_Cattle_Insert(iwa);
        }

        public DataTable GetsixbSurveyNumbers(string ProjectID, string ReqNo, string PNID, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetsixbSurveyNumbers(ProjectID, ReqNo, PNID, LandType);
        }
        public DataTable GetsixbNotice(string LandType, string ProjectID, string RegNo, string Pnid, string SurveyNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetsixbNotice(LandType, ProjectID, RegNo, Pnid, SurveyNo);
        }
        public DataTable GetAwardEnqNotice(string LandType, string ProjectID, string RegNo, string Pnid, string SurveyNo, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetAwardEnqNotices(LandType, ProjectID, RegNo, Pnid, SurveyNo, DDID);
        }
        public DataTable GetAwardSurveyNumbers(string ProjectID, string ReqNo, string PNID, string DDID, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetAwardSurveyNumbers(ProjectID, ReqNo, PNID, DDID, LandType);
        }
        public DataTable Get_RequisitionId_6B(string ProjectId, string UserID, string DistID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_RequisitionId_6B(ProjectId, UserID, DistID);
        }
        public DataTable Get_PnId_6B(string ReqNum)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PnId_6B(ReqNum);
        }
        public DataTable Get_PnID_By_Requisition(string ProjectID, string ReqNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PnID_By_Requisition(ProjectID, ReqNo);
        }
        public DataTable Save_FormIX(FormIXParams objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_FormIX(objparams);
        }
        public DataTable Save_FormIX_new(FormIXParams objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_FormIX_new(objparams);
        }
        public DataTable Save_FormIXCOL(FormIXParams objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_FormIXCOL(objparams);
        }

        public DataTable GetDD_PublishedDetails(string DistID, string ProjectID, string ReqNo, string PNID, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PublishedDetails(DistID, ProjectID, ReqNo, PNID, DDID);
        }

        public DataTable Save_PublishedDetails(PublishedDetailsParams objPublishedparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_PublishedDetails(objPublishedparams);
        }

        public DataTable Save_PNPublishedDetails(PNPublishedDetailsParams objPN)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_PNPublishedDetails(objPN);
        }
        public DataTable InsertDLNCDetails(DLNCProceedingsParams objPN)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.InsertDLNCDetails(objPN);
        }

        public DataTable InsertDLNCDetails_DLNCConsent(DLNCProceedingsParams_Consent objPN)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.InsertDLNCDetails_DLNCConsent(objPN);
        }
        public DataTable SaveAwardGenerationDetails(AwardGenerationParams obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SaveAwardGenerationDetails(obj);
        }
        public DataTable SaveAwardGenerationDetailsConsent(AwardGenerationConsentParams obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SaveAwardGenerationDetailsConsent(obj);
        }

        public DataTable GetDLNC_AmountDetails(string landtype, string PNID, string InitialAmount, string AgreedAmount)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDLNC_AmountDetails( landtype,  PNID,  InitialAmount,  AgreedAmount);
        }
        public DataTable GetDLNC_AmountDetails_DLNCConsent(string landtype, string PNID, string InitialAmount, string AgreedAmount)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDLNC_AmountDetails_DLNCConsent(landtype, PNID, InitialAmount, AgreedAmount);
        }
        //New
        public DataTable GetDLNC_AmountSavedDetails( string Pid, string ReqID, string FormC_ID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDLNC_AmountSavedDetails( Pid, ReqID, FormC_ID);
        }

        public DataTable GetDLNC_AmountSavedDetails_DLNCConsent(string Pid, string ReqID, string FormC_ID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDLNC_AmountSavedDetails_DLNCConsent(Pid, ReqID, FormC_ID);
        }


        public DataSet Get_AwardGenerationDetails(string landtype, string Pid, string ReqID, string FormC_ID,string surveyno)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_AwardGenerationDetails(landtype, Pid, ReqID, FormC_ID, surveyno);
        }
        public DataSet Get_AwardGenerationDetailsConsent(string landtype, string Pid, string ReqID, string FormC_ID, string surveyno)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_AwardGenerationDetailsConsent(landtype, Pid, ReqID, FormC_ID, surveyno);
        }
        public DataTable Get_SurveyExtentDetails(string ProjectID, string AppID, string LandType, string formcid, string SurveyNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_SurveyExtentDetails( ProjectID,  AppID,  LandType,  formcid,  SurveyNo);
        }
        public DataTable Get_SurveyExtentDetails_AwardConsent(string ProjectID, string AppID, string LandType, string formcid, string SurveyNo)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_SurveyExtentDetails_AwardConsent(ProjectID, AppID, LandType, formcid, SurveyNo);
        }
        //@ProjectID varchar(50),                
        //@AppID varchar(50) ,          
        //@type int ,        
        //@formcid varchar(50),  
        //@SurveyNo varchar(50)

        public DataTable Get_PNPublishedDetails(string DistID, string ProjectID, string ReqNo, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PNPublishedDetails(DistID, ProjectID, ReqNo, PNID);
        }
        public DataTable Get_PNPublishedDetails_BrownDataNewDD(string DistID, string ProjectID, string ReqNo, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PNPublishedDetails_BrownDataNewDD(DistID, ProjectID, ReqNo, PNID);
        }
        public DataTable GetLocality()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetLocality();
        }
        public DataTable GetTimeType()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetTimeType();
        }
        public DataTable GetTimeType_DLNCConsent()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetTimeType_DLNCConsent();
        }
        public DataTable GetNewsPaper()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetNewsPaper();
        }
        public DataTable GetSurveyNo_Form6B(string DistID, string ProjectID, string ReqID, string PNID, string LandType)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSurveyNo_Form6B(DistID, ProjectID, ReqID, PNID, LandType);
        }


        public DataTable Save_GenPN(DataTable adt, DataTable nadt)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_GenPN(adt, nadt);
        }
        public int UpdateRemarksAgrinonagri(string idk, string remarks, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateRemarksAgrinonagri(idk, remarks, type);
        }
        public DataTable Save_GenPN18ACT(DataTable adt, DataTable nadt)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_GenPN18ACT(adt, nadt);
        }
        public DataTable Save_GenPN18ACT_Consent(DataTable adt, DataTable nadt)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_GenPN18ACT_Consent(adt, nadt);
        }
        public DataTable Save_GenDD(string idk, string pnid, DataTable adt, DataTable nadt, string createby, string filepath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_GenDD(idk, pnid, adt, nadt, createby, filepath);
        }


        public DataTable Save_FormF(string pid, string reqid, string pnid, DataTable adt, string createby, string type)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_FormF(pid, reqid, pnid, adt, createby, type);
        }
        public DataTable Save_FormG(string pid, string reqid, string pnid, DataTable adt, string createby, string type, string DDID, string Formgid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_FormG(pid, reqid, pnid, adt, createby, type, DDID, Formgid);
        }
        public DataTable Update_FormF(string ddid, string ProjectID, string Requisition_ID, string DD_FilePath, string createby, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_FormF(ddid, ProjectID, Requisition_ID, DD_FilePath, createby, PNID);
        }

        public DataTable Update_FormG(string ddid, string FormGID, string FormG_FilePath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Update_FormG(ddid, FormGID, FormG_FilePath);
        }
        public int Save_PNPAth(string pid, string pnid, string path, string Fpath, string user, string idk, string telugupath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_PNPAth(pid, pnid, path, Fpath, user, idk, telugupath);
        }
        public int Save_PNPAth18ACT(string pid, string pnid, string path, string Fpath, string user, string idk)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_PNPAth18ACT(pid, pnid, path, Fpath, user, idk);
        }
        public int Save_PNPAth18ACT_Consent(string pid, string pnid, string path, string Fpath, string user, string idk)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_PNPAth18ACT_Consent(pid, pnid, path, Fpath, user, idk);
        }
        public int Save_DD(string pid, string ddid, string pnid, string path, string Fpath, string user, string did, string telugupath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_DD(pid, ddid, pnid, path, Fpath, user, did, telugupath);
        }
        public int Save_DDPAth(string idk, string path, string user, string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_DDPAth(idk, path, user, appid);
        }
        public DataSet GET_Form6A(string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form6A(pid);
        }
        public DataSet Get_Form6A18ACT(string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form6A18ACT(pid);
        }

        public DataSet Get_Form6A18ACT_Consent(string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form6A18ACT_Consent(pid);
        }

        public DataSet GET_Form6A_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_Form6A_APPNO(pid, userid, did);
        }
        public DataSet GET_CONV_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_CONV_APPNO(pid, userid, did);
        }
        public DataSet GET_Form6A_APPNO18ACT(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_Form6A_APPNO18ACT(pid, userid, did);
        }

        public DataSet GET_Form6A_APPNO18ACT_Consent(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_Form6A_APPNO18ACT_Consent(pid, userid, did);
        }

        public DataSet GET_DRAFTPN_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DRAFTPN_APPNO(pid, userid, did);
        }
        public DataSet GET_DRAFTPN_APPNO18act(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DRAFTPN_APPNO18Act(pid, userid, did);
        }

        public DataSet GET_DRAFTPN_APPNO18act_Consent(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DRAFTPN_APPNO18Act_Consent(pid, userid, did);
        }

        public DataSet GET_DRAFTPN_APPNO18ActConsent(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DRAFTPN_APPNO18ActConsent(pid, userid, did);
        }

        public DataSet GET_DRAFTPN_APPNO_final(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DRAFTPN_APPNO_final(pid, userid, did);
        }

        public DataSet GET_DRAFTDD_APPNO_final(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DRAFTDD_APPNO_final(pid, userid, did);
        }
        public DataSet GET_LAOAppointment_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_LAOAppointment_APPNO(pid, userid, did);
        }
        public DataSet GET_DTAHAppointment_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DTAHAppointment_APPNO(pid, userid, did);
        }
        public DataSet GET_RIAppointment_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_RIAppointment_APPNO(pid, userid, did);
        }
        public DataSet GET_DIOSAppointment_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DIOSAppointment_APPNO(pid, userid, did);
        }
        public DataSet GET_SurveyorAppointment_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_SurveyorAppointment_APPNO(pid, userid, did);
        }
        public DataSet GET_DEOAppointment_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DEOAppointment_APPNO(pid, userid, did);
        }
        public DataSet GET_DD_APPNO(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DD_APPNO(pid, userid, did);
        }

        public DataSet GET_DD_Draft_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DD_PNNO(regid);
        }

        public DataSet GET_DD_Draft_COL_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DD_COL_PNNO(regid);
        }

        public DataSet GET_DD_Final_LAO_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DD_LAO_FINAL_PNNO(regid);
        }
        public DataSet GET_DD_Approval_LAO_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DD_LAO_APPROVAL_PNNO(regid);
        }
        public DataSet GET_DD_Final_COL_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_DD_COL_FINAL_PNNO(regid);
        }
        public DataSet GET_APPNO_DD(string pid, string userid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_APPNO_DD(pid, userid, did);
        }
        public DataSet Get_Form6A_PN(string did, string mid, string vid, string survey, string pid, string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form6A_PN(did, mid, vid, survey, pid, appid);
        }
        public DataSet Get_Form6A_PN18ACT(string did, string mid, string vid, string survey, string pid, string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form6A_PN18ACT(did, mid, vid, survey, pid, appid);
        }



        public DataSet Get_DD_PN(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_DD_PN(pnid);
        }
        #region SIA Exemptionand non exemption
        public int SaveSIAExemption(SIAExemption_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_SIADetails(objparams);
        }

        public int SaveSIAExemption18ACT(SIAExemption_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SaveSIAExemption18ACT(objparams);
        }

        public int SaveSIANonExemption(SIANonExemption_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Save_SIANonExemptionDetails(objparams);
        }


        #endregion

        #region Non Excemp Flow
        public int UpdateSIANonExemptionCOL(SIANonExemption_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSIANonExemptionCOL(objparams);
        }

        public int UpdateSIANonExemptionCOL18ACT(SIANonExemption_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSIANonExemptionCOL18ACT(objparams);
        }
        public int UpdateSIANonExemptionFinalApprovalCOL(SIAExemption_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSIANonExemptionFinalApprovalCOL(objparams);
        }
        public int UpdateSIANonExemptionFinalApprovalCOL18ACT(SIAExemption_Params objparams)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSIANonExemptionFinalApprovalCOL18ACT(objparams);
        }
        public bool UpdateApproverejectstatusCRR(string status, string regid, string remarks, string updateby, string filepath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateApproverejectstatusCRR(status, regid, remarks, updateby, filepath);
        }
        public bool UpdateApproverejectstatusJD(string status, string regid, string remarks, string updateby, string filepath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateApproverejectstatusJD(status, regid, remarks, updateby, filepath);
        }
        public bool UpdateApproverejectstatusSUPT(string status, string regid, string remarks, string updateby, string filepath)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateApproverejectstatusSUPT(status, regid, remarks, updateby, filepath);
        }
        public DataTable GetNonsiaExcempbyID(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetNonsiaExcempbyID(regid);
        }
        public DataTable GetNonsiaExcempbyID18ACT(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetNonsiaExcempbyID18ACT(regid);
        }
        public DataTable GetRemarks(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetRemarks(regid);
        }
        public DataSet GetRequestsCRR(string status)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetRequestsCRR(status);
        }
        public DataSet GetRequestsJD(string status, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetRequestsJD(status, userid);
        }
        public DataSet GetRequestsSUPT(string status)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetRequestsSUPT(status);
        }
        #endregion
        public DataTable GetDisputedTypesBAL()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetDisputedTypes();
        }
        public DataTable Get_ProjectName(string UserID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_ProjectName(UserID);
        }
        public DataTable GetUserLastLoginInfo(string UserID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetUserLastLoginInfo(UserID);
        }



        #region R_RPackage
        public DataSet BindSESSurveyReportDataforPS(string UserID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.BindSESSurveyReportDataforPS(UserID);
        }

        public DataTable Get_PS_ProjectNames(string userID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PS_ProjectNames(userID);
        }

        public DataTable Get_PS_PN_Details(string RegistrationID, string VillageID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_PS_PN_Details(RegistrationID, VillageID);
        }
        public DataSet BindSESSurveyReportDataforMRO(string UserID, string Flag)
        {
            UsersDAL obj = new UsersDAL();
            return obj.BindSESSurveyReportDataforMRO(UserID, Flag);
        }
        public DataSet BindSESSurveyReportDataforRRO(string UserID, string Flag)
        {
            UsersDAL obj = new UsersDAL();
            return obj.BindSESSurveyReportDataforRRO(UserID, Flag);
        }
        #endregion
        public DataSet BindSESSurveyReportDataforJSTable(string UserID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.BindSESSurveyReportDataforJSTable(UserID);
        }

        public int Update_User_Details(string userid, string password)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Update_UserDetails(userid, password);
        }


        #region RROfficer Flow

        public DataTable GetProjectIDRR(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDRR(did);
        }


        public DataTable Get_Requisiton_RequestsRR(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_RequestsRR(ProjectID);
        }


        public DataSet GET_PNNO_RR(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_PNNO_RR(regid);
        }
        public DataSet GetSchemeRR(string Pid, string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSchemeRR(Pid, appid, PNID);
        }
        public DataTable GetProjectIDPR(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDPR(did);
        }
        public DataTable Get_Requisiton_RequestsPR(string ProjectID, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_RequestsPR(ProjectID, userid);
        }

        public DataSet GET_PNNO_PR(string regid, string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_PNNO_PR(regid, pid, userid);
        }

        public DataSet GetSchemePR(string Pid, string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSchemePR(Pid, appid, PNID);
        }

        public DataSet GetSchemePR_comm_jd_supt(string Distid, string MandalID, string Villageid, string Habitation)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSchemePR_comm_jd_supt(Distid, MandalID, Villageid,Habitation);
        }
        public bool UpdateSchemePR(SchemaDocs sd)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSchemePR(sd);
        }

        public DataTable GetProjectIDCOL(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDCOL(did);
        }
        public DataTable Get_Requisiton_RequestsCOL(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_RequestsCOL(ProjectID);
        }

        public DataSet GET_PNNO_COL(string regid, string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_PNNO_COL(regid, pid);
        }

        public DataSet GetSchemeCOL(string Pid, string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSchemeCOL(Pid, appid, PNID);
        }

        public bool UpdateSchemeCOL(SchemaDocs sd)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSchemeCOL(sd);
        }

        public DataTable GetProjectIDCRR(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDCRR(did);
        }
        public DataTable Get_Requisiton_RequestsCRR(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_RequestsCRR(ProjectID);
        }

        public DataSet GET_PNNO_CRR(string regid, string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_PNNO_CRR(regid, pid);
        }

        public DataSet GetSchemeCRR(string Pid, string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSchemeCRR(Pid, appid, PNID);
        }

        public bool UpdateSchemeCRR(SchemaDocs sd)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSchemeCRR(sd);
        }

        public DataTable GetProjectIDJD(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDJD(did);
        }
        public DataTable Get_Requisiton_RequestsJD(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_RequestsJD(ProjectID);
        }

        public DataSet GET_PNNO_JD(string regid, string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_PNNO_JD(regid, pid);
        }

        public DataSet GetSchemeJD(string Pid, string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSchemeJD(Pid, appid, PNID);
        }

        public bool UpdateSchemeJD(SchemaDocs sd)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSchemeJD(sd);
        }

        public DataTable GetProjectIDSUPT(string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSUPT(did);
        }
        public DataTable Get_Requisiton_RequestsSUPT(string ProjectID)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_Requisiton_RequestsSUPT(ProjectID);
        }

        public DataSet GET_PNNO_SUPT(string regid, string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GET_PNNO_SUPT(regid, pid);
        }

        public DataSet GetSchemeSUPT(string Pid, string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetSchemeSUPT(Pid, appid, PNID);
        }

        public bool UpdateSchemeSUPT(SchemaDocs sd)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSchemeSUPT(sd);
        }
        public DataSet GetRemarks(string Pid, string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetRemarks(Pid, appid, PNID);
        }

        public DataSet GetRemarks_Comm_Jd_Supt(string Distid, string MandalID, string Villageid, string Habitation)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetRemarks_Comm_Jd_Supt(Distid, MandalID, Villageid, Habitation);
        }

        #endregion

        public DataSet GetPNDeclaredvillages(string userid, string landtype, string projectid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNDeclaredvillages(userid, landtype, projectid);
        }

        public DataSet GetPNDeclaredvillages_sub(string userid1)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNDeclaredvillages_sub(userid1);
        }
        public DataTable SavePndeclaredvillages(PnVillages PnVillages)
        {
            //AppendixDAL adl = new AppendixDAL();
            UsersDAL objdal = new UsersDAL();
            return objdal.SavePndeclaredvillages(PnVillages);

        }

        public int insert_FormX(FormX FormXparams)
        {
            //AppendixDAL adl = new AppendixDAL();
            UsersDAL objdal = new UsersDAL();
            return objdal.Insert_FormX(FormXparams);

        }

        public DataTable Get_FormX(string UserID)
        {
            //AppendixDAL adl = new AppendixDAL();
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_FormX(UserID);

        }



        public DataSet GetRIRequestReport(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetRIRequestReport(DistId, status, userid);
        }

        public DataSet GetRIRequestReport18ACT(string DistId, string status, string userid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetRIRequestReport18ACT(DistId, status, userid);
        }
        public DataSet GetDIOSRequestReport(string DistId, string status, string user)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDIOSRequest(DistId, status, user);
        }
        public DataSet GetDIOSRequestReport18Act(string DistId, string status, string user)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetDIOSRequestReport18Act(DistId, status, user);
        }
        #region SPLC PN FLow

        public DataTable Get_SPLCRolesDetails(string ProjecId, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_SPLCRolesDetails(ProjecId, did);
        }

        public DataTable Get_SPLCDeptwiseRolesDetails(string ProjecId, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_SPLCDeptwiseRolesDetails(ProjecId, did);
        }
        public DataTable Get_SPLCRolesDetailsRole(string ProjecId, string did, string Role)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_SPLCRolesDetailsRole(ProjecId, did, Role);
        }
        public DataTable GetProjectIDSPLCPN_CoLApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCPNCoLApprovel(did, userid);
        }
        public DataTable GetProjectIDSPLCPN_CoLApprovel18Act(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCPN_CoLApprovel18Act(did, userid);
        }
        public DataTable GetProjectIDSPLCPN_CoLApprovel18Act_Consent(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCPN_CoLApprovel18Act_Consent(did, userid);
        }
        public DataTable GetProjectIDSPLCPN_CoLApprovel18ActConsent(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCPN_CoLApprovel18ActConsent(did, userid);
        }
        public DataTable GetProjectIDSPLCPN_PAApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCPN_PAApprovel(did, userid);
        }

        public DataTable GetProjectIDSPLCPN_PAApprovel18Act(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCPN_PAApprovel18Act(did, userid);
        }
        public DataTable GetProjectIDSPLCPN_PAApprovel18Act_Consent(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCPN_PAApprovel18Act_Consent(did, userid);
        }
        public DataTable GetProjectIDSPLC_DTAHPAApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_DTAHApprovel(did, userid);
        }


        public DataTable GetProjectIDSPLC_DTAHPAApprovel18Act(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_DTAHApprovel18Act(did, userid);
        }
        public DataTable GetProjectIDSPLC_DTAHPAApprovel18Act_DTAHConsent(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_DTAHPAApprovel18Act_DTAHConsent(did, userid);
        }
        public DataTable GetProjectIDSPLC_SAPAApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_SAApprovel(did, userid);
        }
        public DataTable GetProjectIDSPLC_SAPAApprovel18Act(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_SAApprovel18Act(did, userid);
        }
        public DataTable GetProjectIDSPLC_SAPAApprovel18Act_SAConsent(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_SAPAApprovel18Act_SAConsent(did, userid);
        }
        public DataTable GetProjectIDSPLC_IOSPAApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_IOSApprovel(did, userid);
        }

        public DataTable GetProjectIDSPLC_IOSPAApprovel18Act(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_IOSPAApprovel18Act(did, userid);
        }

        public DataTable GetProjectIDSPLC_IOSPAApprovel18Act_IOSConsent(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_IOSPAApprovel18Act_IOSConsent(did, userid);
        }

        public DataTable GetProjectIDSPLC_DEOPAApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_DEOApprovel(did, userid);
        }
        public DataTable GetProjectIDSPLC_DEOPAApprovel18Act(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_DEOApprovel18Act(did, userid);
        }

        public DataTable GetProjectIDSPLC_DEOPAApprovel18Act_Consent(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLC_DEOApprovel18Act_Consent(did, userid);
        }

        public DataTable Get_Requisiton_Requests_SPLC(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_SPLC(pid, userid);
        }
        public DataTable Get_Requisiton_Requests_SPLC18Act(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_SPLC18Act(pid, userid);
        }
        public DataTable Get_Requisiton_Requests_SPLC18Act_Consent(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_SPLC18Act_Consent(pid, userid);
        }
        public DataTable Get_Requisiton_Requests_PA(string pid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_PA(pid, did);
        }
        public DataTable Get_Requisiton_Requests_PA18Act(string pid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_PA18Act(pid, did);
        }
        public DataTable Get_Requisiton_Requests_PA18Act_Consent(string pid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_PA18Act_Consent(pid, did);
        }
        public DataTable Get_Requisiton_Requests_DTAH(string pid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_DTAH(pid, did);
        }
        public DataTable Get_Requisiton_Requests_DTAH18Act(string pid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_DTAH18Act(pid, did);
        }
        public DataTable Get_Requisiton_Requests_DTAH18Act_DTAHConsent(string pid, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_DTAH18Act_DTAHConsent(pid, did);
        }
        public DataTable Get_Requisiton_Requests_SA(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_SA(pid, userid);
        }
        public DataTable Get_Requisiton_Requests_SA18Act(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_SA18act(pid, userid);
        }
        public DataTable Get_Requisiton_Requests_SA18Act_SAConsent(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_SA18Act_SAConsent(pid, userid);
        }
        public DataTable Get_Requisiton_Requests_IOS(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_IOS(pid, userid);
        }
        public DataTable Get_Requisiton_Requests_IOS18Act(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_IOS18Act(pid, userid);
        }

        public DataTable Get_Requisiton_Requests_IOS18Act_IOSConsent(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_IOS18Act_IOSConsent(pid, userid);
        }

        public DataTable Get_Requisiton_Requests_DEO(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_DEO(pid, userid);
        }
        public DataTable Get_Requisiton_Requests_DEO18Act(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_DEO18Act(pid, userid);
        }

        public DataTable Get_Requisiton_Requests_DEO18ActConsent(string pid, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Requisiton_Requests_DEO18ActConsent(pid, userid);
        }

        public DataSet GetPNSPLCOLNew(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLCOLNew(appid);
        }
        public DataSet GetPNSPLCOLNew18Act(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLCOLNew18Act(appid);
        }
        public DataSet GetPNSPLCOLNew18Act_Consent(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLCOLNew18Act_Consent(appid);
        }
        public DataSet GetPNSPLPANew(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLPANew(appid);
        }

        public DataSet GetPNSPLPANew18Act(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLPANew18Act(appid);
        }
        public DataSet GetPNSPLPANew18Act_Consent(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLPANew18Act_Consent(appid);
        }
        public DataSet GetPNSPLDTAHNew(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLDTAHNew(appid);
        }
        public DataSet GetPNSPLDTAHNew18Act(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLDTAHNew18Act(appid);
        }
        public DataSet GetPNSPLDTAHNew18Act_DTAHConsent(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLDTAHNew18Act_DTAHConsent(appid);
        }
        public DataSet GetPNSPLSANew(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLSANew(appid);
        }
        public DataSet GetPNSPLSANew18Act(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLSANew18Act(appid);
        }
        public DataSet GetPNSPLSANew18Acts_SAConsent(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLSANew18Acts_SAConsent(appid);
        }
        public DataSet GetPNSPLIOSNew(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLIOSNew(appid);
        }
        public DataSet GetPNSPLIOSNew18Act(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLIOSNew18Act(appid);
        }

        public DataSet GetPNSPLIOSNew18Act_IOSConsent(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLIOSNew18Act_IOSConsent(appid);
        }

        public DataSet GetPNSPLDEONew(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLDEONew(appid);
        }
        public DataSet GetPNSPLDEONew18Act(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLDEONew18Act(appid);
        }

        public DataSet GetPNSPLDEONew18ActConsent(string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLDEONew18ActConsent(appid);
        }


        public DataSet GetPNSPLC_COLNewByPN(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLCCOLNewByPN(pnid);
        }

        public DataSet GetPNSPLC_COLNewByPN18Act(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLCCOLNewByPN18Act(pnid);
        }
        public DataSet GetPNSPLC_COLNewByPN18Act_Consent(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_COLNewByPN18Act_Consent(pnid);
        }
        public DataSet GetPNSPLC_PANewByPN(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_PANewByPN(pnid);
        }

        public DataSet GetPNSPLC_PANewByPN18Act(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_PANewByPN18Act(pnid);
        }
        public DataSet GetPNSPLC_PANewByPN18ActConsent(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_PANewByPN18ActConsent(pnid);
        }
        public DataSet GetPNSPLC_DTAHNewByPN(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_DTAHNewByPN(pnid);
        }

        public DataSet GetPNSPLC_DTAHNewByPN18Act(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_DTAHNewByPN18Act(pnid);
        }
        public DataSet GetPNSPLC_DTAHNewByPN18Act_DTAHConsent(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_DTAHNewByPN18Act_DTAHConsent(pnid);
        }
        public DataSet GetPNSPLC_SANewByPN(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_SANewByPN(pnid);
        }
        public DataSet GetPNSPLC_SANewByPN18Act(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_SANewByPN18Act(pnid);
        }
        public DataSet GetPNSPLC_SANewByPN18Act_SAConsent(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_SANewByPN18Act_SAConsent(pnid);
        }
        public DataSet GetPNSPLC_IOSNewByPN(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_IOSNewByPN(pnid);
        }
        public DataSet GetPNSPLC_IOSNewByPN18Act(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_IOSNewByPN18Act(pnid);
        }

        public DataSet GetPNSPLC_IOSNewByPN18Act_IOSConsent(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_IOSNewByPN18Act_IOSConsent(pnid);
        }

        public DataSet GetPNSPLC_DEONewByPN(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_DEONewByPN(pnid);
        }

        public DataSet GetPNSPLC_DEONewByPN18act(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_DEONewByPN18Act(pnid);
        }

        public DataSet GetPNSPLC_DEONewByPN18actConsent(string pnid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSPLC_DEONewByPN18ActConsent(pnid);
        }

        public DataSet GetPNSplcRequisionSignPN(string Regid, string distid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSplcRequisionSignPN(Regid, distid, PNID);
        }

        public DataSet GetPNSplcRequisionSignPN18Act(string Regid, string distid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSplcRequisionSignPN18Act(Regid, distid, PNID);
        }


        public DataSet GetPNSplcRequisionSignPN18Act_IOSConsent(string Regid, string distid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSplcRequisionSignPN18Act_IOSConsent(Regid, distid, PNID);
        }


        public DataSet GetPNSplcRequisionSignPN18Act_SAConsent(string Regid, string distid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSplcRequisionSignPN18Act_SAConsent(Regid, distid, PNID);
        }
        public DataSet GetPNSplcRequisionSignPN18Act_DTAHConsent(string Regid, string distid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSplcRequisionSignPN18Act_DTAHConsent(Regid, distid, PNID);
        }


        public DataSet GetPNSplcRequisionSignPN18ActConsent(string Regid, string distid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSplcRequisionSignPN18ActConsent(Regid, distid, PNID);
        }

        public DataSet GetPNSplcRequisionSignPN18Act_Consent(string Regid, string distid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSplcRequisionSignPN18Act_Consent(Regid, distid, PNID);
        }
        public DataSet GetPNSplcRequisionSignPN18Act_ConsentPA(string Regid, string distid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetPNSplcRequisionSignPN18Act_ConsentPA(Regid, distid, PNID);
        }

        public bool UpdateSPLC_COLApproverejectPNstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLCCOLApproverejectPNstatus(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_COLApproverejectPNstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLCCOLApproverejectPNstatus18Act(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_COLApproverejectPNstatus18Act_Consent(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_COLApproverejectPNstatus18Act_Consent(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_PAApproverejectPNstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_PAApproverejectPNstatus(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_PAApproverejectPNstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_PAApproverejectPNstatus18Act(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_PAApproverejectPNstatus18Act_Consent(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_PAApproverejectPNstatus18Act_Consent(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }

        public bool UpdateSPLC_DTAHApproverejectPNstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_DTAHApproverejectPNstatus(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_DTAHApproverejectPNstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_DTAHApproverejectPNstatus18Act(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_DTAHApproverejectPNstatus18Act_DTAHConsent(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_DTAHApproverejectPNstatus18Act_DTAHConsent(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_SAApproverejectPNstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_SAApproverejectPNstatus(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }

        public bool UpdateSPLC_SAApproverejectPNstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_SAApproverejectPNstatus18act(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_SAApproverejectPNstatus18Act_SAConsent(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_SAApproverejectPNstatus18Act_SAConsent(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_IOSApproverejectPNstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_IOSApproverejectPNstatus(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }

        public bool UpdateSPLC_IOSApproverejectPNstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_IOSApproverejectPNstatus18Act(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }

        public bool UpdateSPLC_IOSApproverejectPNstatus18Act_IOSConsent(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_IOSApproverejectPNstatus18Act_IOSConsent(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }


        public bool UpdateSPLC_DEOApproverejectPNstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_DEOApproverejectPNstatus(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        public bool UpdateSPLC_DEOApproverejectPNstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_DEOApproverejectPNstatus18Act(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }
        #endregion

        public bool UpdateSPLC_DEOApproverejectPNstatus18ActConsent(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string PNID, string COLtoLAO_PN_Final_Path)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLC_DEOApproverejectPNstatus18ActConsent(status, regid, remarks, updateby, fstatus, filepath, PNID, COLtoLAO_PN_Final_Path);
        }

        #region SPLCPN 2018ACT
        public DataTable GetProjectIDSPLCPN_CoLApprovel_2018(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCPNCoLApprovel_2018(did, userid);
        }
        public DataTable Get_SPLCRolesDetails_2018(string ProjecId, string did)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_SPLCRolesDetails_2018(ProjecId, did);
        }

        public DataTable Get_SPLCRolesDetailsRole_2018(string ProjecId, string did, string Role)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_SPLCRolesDetailsRole_2018(ProjecId, did, Role);
        }
        #endregion



        #region SPLC DD FLow

        public DataSet GetRequisionSignDD(string Regid, string distid, string PNID, string ddid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.GetRequisionSignDD(Regid, distid, PNID, ddid);
        }
        public DataTable SPLC_Get_DD_Requisiton_Requests_By_ProjectID(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.Get_DD_Requisiton_Requests_By_ProjectID(ProjectID, distid);
        }
        public DataSet SPLC_GET_DD_Draft_COL_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_GET_DD_Draft_COL_PNNO(regid);
        }
        public DataSet SPLC_GetDDCOLNew(string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_GetDDCOLNew(appid, PNID);
        }

        public DataSet SPLC_GetCOLNewByDD(string ddid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_GetCOLNewByDD(ddid);
        }

        public bool UpdateSPLCCOLApproverejectDDstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateCOLSPLCApproverejectDDstatus(status, regid, remarks, updateby, fstatus, filepath, DDID);
        }

        public DataTable GetProjectIDSPLCDD_PAApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCDD_PAApprovel(did, userid);
        }

        public DataTable SPLC_PA_Get_DD_Requisiton_Requests_By_ProjectID(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.SPLC_PA_Get_DD_Requisiton_Requests_By_ProjectID(ProjectID, distid);
        }
        public DataSet SPLC_PA_GET_DD_Draft_COL_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_PA_GET_DD_Draft_COL_PNNO(regid);
        }

        public DataSet SPLC_PA_GetDDCOLNew(string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_PA_GetDDCOLNew(appid, PNID);
        }

        public DataSet SPLC_GetPANewByDD(string ddid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_GetCOLNewByDD(ddid);
        }
        public DataSet SPLC_PA_GetCOLNewByDD(string ddid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_PA_GetCOLNewByDD(ddid);
        }

        public bool UpdateSPLCPAApproverejectDDstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLCPAApproverejectDDstatus(status, regid, remarks, updateby, fstatus, filepath, DDID);
        }

        public DataTable GetProjectIDSPLCDD_DTAHApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCDD_DTAHApprovel(did, userid);
        }

        public DataTable SPLC_DTAH_Get_DD_Requisiton_Requests_By_ProjectID(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.SPLC_DTAH_Get_DD_Requisiton_Requests_By_ProjectID(ProjectID, distid);
        }
        public DataSet SPLC_DTAH_GET_DD_Draft_COL_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_DTAH_GET_DD_Draft_COL_PNNO(regid);
        }

        public DataSet SPLC_DTAH_GetDDCOLNew(string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_DTAH_GetDDCOLNew(appid, PNID);
        }
        public DataSet SPLC_DTAH_GetCOLNewByDD(string ddid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_DTAH_GetCOLNewByDD(ddid);
        }

        public bool UpdateSPLCDTAHApproverejectDDstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLCDTAHApproverejectDDstatus(status, regid, remarks, updateby, fstatus, filepath, DDID);
        }

        public DataTable GetProjectIDSPLCDD_SAApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCDD_SAApprovel(did, userid);
        }

        public DataTable SPLC_SA_Get_DD_Requisiton_Requests_By_ProjectID(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.SPLC_SA_Get_DD_Requisiton_Requests_By_ProjectID(ProjectID, distid);
        }
        public DataSet SPLC_SA_GET_DD_Draft_COL_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_SA_GET_DD_Draft_COL_PNNO(regid);
        }

        public DataSet SPLC_SA_GetDDCOLNew(string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_SA_GetDDCOLNew(appid, PNID);
        }
        public DataSet SPLC_SA_GetCOLNewByDD(string ddid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_SA_GetCOLNewByDD(ddid);
        }

        public bool UpdateSPLCSAApproverejectDDstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLCSAApproverejectDDstatus(status, regid, remarks, updateby, fstatus, filepath, DDID);
        }

        public DataTable GetProjectIDSPLCDD_IOSApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCDD_IOSApprovel(did, userid);
        }

        public DataTable SPLC_IOS_Get_DD_Requisiton_Requests_By_ProjectID(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.SPLC_IOS_Get_DD_Requisiton_Requests_By_ProjectID(ProjectID, distid);
        }
        public DataSet SPLC_IOS_GET_DD_Draft_COL_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_IOS_GET_DD_Draft_COL_PNNO(regid);
        }

        public DataSet SPLC_IOS_GetDDCOLNew(string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_IOS_GetDDCOLNew(appid, PNID);
        }
        public DataSet SPLC_IOS_GetCOLNewByDD(string ddid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_IOS_GetCOLNewByDD(ddid);
        }
        public bool UpdateSPLCIOSApproverejectDDstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLCIOSApproverejectDDstatus(status, regid, remarks, updateby, fstatus, filepath, DDID);
        }

        public DataTable GetProjectIDSPLCDD_DEOApprovel(string did, string userid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.GetProjectIDSPLCDD_DEOApprovel(did, userid);
        }

        public DataTable SPLC_DEO_Get_DD_Requisiton_Requests_By_ProjectID(string ProjectID, string distid)
        {
            UsersDAL obj = new UsersDAL();
            return obj.SPLC_DEO_Get_DD_Requisiton_Requests_By_ProjectID(ProjectID, distid);
        }
        public DataSet SPLC_DEO_GET_DD_Draft_COL_PNNO(string regid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_DEO_GET_DD_Draft_COL_PNNO(regid);
        }

        public DataSet SPLC_DEO_GetDDCOLNew(string appid, string PNID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_DEO_GetDDCOLNew(appid, PNID);
        }
        public DataSet SPLC_DEO_GetCOLNewByDD(string ddid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.SPLC_DEO_GetCOLNewByDD(ddid);
        }
        public bool UpdateSPLCDEOApproverejectDDstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath, string DDID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.UpdateSPLCDEOApproverejectDDstatus(status, regid, remarks, updateby, fstatus, filepath, DDID);
        }

        public DataSet Get_Form6A_PN_BrawnData(string pid, string appid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Form6A_PN_BrawnData(pid, appid);
        }
        #endregion

        #region submit Grievance
        public DataTable Get_Grievance_Category()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Grievance_Category();
        }

        public DataTable Get_Caste()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Caste();
        }
        public DataTable Get_Grievance_Sub_Category(string CategoryID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Grievance_Sub_Category(CategoryID);
        }
        public DataTable Get_Grievance_Districts()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Grievance_Districts();
        }
        public DataTable Get_Grievance_Mandals(string DID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Grievance_Mandals(DID);
        }
        public DataTable Get_Grievance_Habitats(string DID, string MID)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Grievance_Habitats(DID, MID);
        }

        public DataTable Get_TrackGrievance(string Aadhar)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_TrackGrievance(Aadhar);
        }

        public DataTable Insert_SubmitGrievance(Params_SubmitGrievance obj)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Insert_SubmitGrievance(obj);
        }
        public DataTable Marriage_Status()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Marriage_Status();
        }
        public DataTable Get_Grievance()
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Grievance();
        }
        public DataTable Get_Sub_Grievance(string Subcategoryid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_Sub_Grievance(Subcategoryid);
        }
        #endregion

        public DataTable InsertVIPGrievance(Params_VIPGrievance VIP)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.InsertVIPGrievance(VIP);
        }

        public DataTable Get_HistoryReport(string FromDate, string ToDate)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Get_HistoryReport(FromDate, ToDate);
        }

        public DataSet Chk_Splc_Flag(string pid)
        {
            UsersDAL objdal = new UsersDAL();
            return objdal.Chk_Splc_Flag(pid);
        }

        public DataTable Insert_Chatbot_Questions(string Question, string Answer, string CreatedBy)
        {
            try
            {
                UsersDAL objdal = new UsersDAL();
                DataTable dt = objdal.Insert_Chatbot_Questions(Question,Answer,CreatedBy);
                return dt;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public DataTable Get_Chatbot_Questions()
        {
            try
            {
                UsersDAL objdal = new UsersDAL();
                DataTable dt = objdal.Get_Chatbot_Questions();
                return dt;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
       
        public DataTable Get_All_Chatbot_Questions()
        {
            try
            {
                UsersDAL objdal = new UsersDAL();
                DataTable dt = objdal.Get_All_Chatbot_Questions();
                return dt;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        //Update_Chatbot_Questions
        public DataTable Update_Chatbot_Questions(int idk, char is_active)
        {
            try
            {
                UsersDAL objdal = new UsersDAL();
                DataTable dt = objdal.Update_Chatbot_Questions(idk, is_active);
                return dt;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public DataTable Get_Chatbot_Question_Request(string Question)
        {
            try
            {
                UsersDAL objdal = new UsersDAL();
                DataTable dt = objdal.Get_Chatbot_Question_Request(Question);
                return dt;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public DataTable SaveConsentdetails(string ProjectID, string RequisitionNo, string PNID, string DDID, string Createdby)
        {
            UsersDAL ud = new UsersDAL();
          return  ud.SaveConsentdetails(ProjectID, RequisitionNo, PNID, DDID, Createdby);
        }
      }
}

