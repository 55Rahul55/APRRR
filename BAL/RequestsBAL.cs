using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BAL
{
    public class RequestsBAL
    {
        RequestsDAL rDAL = new RequestsDAL();
        public DataSet GetRequests(string status)
        {

            return rDAL.GetRequests(status);
        }
        public DataSet GetAppointmentscount(string pid, string did, string role)
        {

            return rDAL.GetAppointmentscount(pid, did, role);
        }
        public DataSet GetAppRequests(string userid)
        {

            return rDAL.GetAppRequests(userid);
        }
        public DataSet GetBrownDataAppRequests(string ProjectID)
        {

            return rDAL.GetBrownDataAppRequests(ProjectID);
        }
        public DataSet GetBrownDataApp_DDRequests(string ProjectID)
        {

            return rDAL.GetBrownDataApp_DDRequests(ProjectID);
        }
        public DataSet GetBrownDataAppExisting_DDRequests(string ProjectID, string UserID)
        {

            return rDAL.GetBrownDataAppExisting_DDRequests( ProjectID, UserID);
        }
        public DataSet GetBrownDataAppRequests_New(string ProjectID)
        {

            return rDAL.GetBrownDataAppRequests_New(ProjectID);
        }
        public DataSet GetBrownDataAppRequests_DD(string ProjectID, string UserId)
        {

            return rDAL.GetBrownDataAppRequests_DD(ProjectID, UserId);
        }
        public DataSet GetAppRequests18ACT(string userid)
        {

            return rDAL.GetAppRequests18ACT(userid);
        }

        public DataSet GetRequestsSUP(string status)
        {

            return rDAL.GetRequestsSUP(status);
        }

        public DataSet GetRequestsJoint(string status, string userid)
        {

            return rDAL.GetRequestsJoint(status, userid);
        }
        public DataSet GetRequestsByid(string Regid, string role)
        {

            return rDAL.GetRequestsbyid(Regid, role);
        }
        public DataSet GetRequestsByidSign(string Regid)
        {

            return rDAL.GetRequestsbyidSign(Regid);
        }
        public DataSet GetRequisionSign(string Regid, string distid)
        {

            return rDAL.GetRequisionSign(Regid, distid);
        }

        public DataSet GetRequisionSign18ACT(string Regid, string distid)
        {

            return rDAL.GetRequisionSign18ACT(Regid, distid);
        }

        public DataSet GetRequisionSignPN(string Regid, string distid, string PNID)
        {

            return rDAL.GetRequisionSignPN(Regid, distid, PNID);
        }
        public DataSet GetRequisionSignPN18Act(string Regid, string distid, string PNID)
        {

            return rDAL.GetRequisionSignPN18Act(Regid, distid, PNID);
        }
        public DataSet GetRequisionSignPN18Act_Consent(string Regid, string distid, string PNID)
        {

            return rDAL.GetRequisionSignPN18Act_Consent(Regid, distid, PNID);
        }
        public DataSet GetRequisionSignDD(string Regid, string distid, string PNID, string ddid)
        {

            return rDAL.GetRequisionSignDD(Regid, distid, PNID, ddid);
        }
        public DataSet GetRequisionLAOtoCOSign(string Regid, string distid)
        {

            return rDAL.GetRequisionLAOtoCOSign(Regid, distid);
        }
        public DataSet GetRequisionLAOtoCOSign18ACT(string Regid, string distid)
        {

            return rDAL.GetRequisionLAOtoCOSign18ACT(Regid, distid);
        }

        public DataSet GetRequisionLAOtoCOSign18ACT_Consent(string Regid, string distid)
        {

            return rDAL.GetRequisionLAOtoCOSign18ACT_Consent(Regid, distid);
        }

        public DataSet GetRequisionLAOtoCOSignPN(string Regid, string distid, string PNID)
        {

            return rDAL.GetRequisionLAOtoCOSignPN(Regid, distid, PNID);
        }

        public DataSet GetRequisionLAOtoCOPNDRAFTSign(string Regid, string distid, string pnid)
        {

            return rDAL.GetRequisionLAOtoCOPNDRAFTSign(Regid, distid, pnid);
        }
        public DataSet GetRequisionLAOtoCOPNDRAFTSign18ACT(string Regid, string distid, string pnid)
        {

            return rDAL.GetRequisionLAOtoCOPNDRAFTSign18Act(Regid, distid, pnid);
        }
        

        public DataSet GetRequisionLAOtoCOPNDRAFTSign18ACT_Consent(string Regid, string distid, string pnid)
        {

            return rDAL.GetRequisionLAOtoCOPNDRAFTSign18Act_Consent(Regid, distid, pnid);
        }

        public DataSet GetRequisionLAOtoCODDDRAFTSign(string Regid, string distid, string pnid, string DDID, string userid)
        {

            return rDAL.GetRequisionLAOtoCODDDRAFTSign(Regid, distid, pnid, DDID, userid);
        }
        public DataSet GetRequestsByCOLid(string Regid)
        {

            return rDAL.GetRequestsByCOLid(Regid);
        }
        public DataSet GetProjectbyreqid(string Regid)
        {

            return rDAL.GetProjectbyreqid(Regid);
        }
        public DataSet GetRequestsByCOLid18ACT(string Regid)
        {

            return rDAL.GetRequestsByCOLid18ACT(Regid);
        }
        public DataSet GetRequestsBySECid(string Regid)
        {

            return rDAL.GetRequestsBySECid(Regid);
        }

        public DataSet GetRequestsBySECid18act(string Regid)
        {

            return rDAL.GetRequestsBySECid18act(Regid);
        }
        public DataSet GetSplcollectorDetails(string Projectid, string regid)
        {

            return rDAL.GetSplcollectorDetails(Projectid, regid);
        }
        public DataSet GetExcemptiondetails(string pid, string regid, string type)
        {

            return rDAL.GetExcemptiondetails(pid, regid, type);
        }
        public DataSet GetExcemptiondetails(string pid, string type)
        {

            return rDAL.GetExcemptiondetails(pid, type);
        }
        public DataSet GetExcemptiondetails18ACT(string pid, string regid, string type)
        {

            return rDAL.GetExcemptiondetails18ACT(pid, regid, type);
        }
        public DataSet GetRequestByLAOid(string Regid)
        {

            return rDAL.GetRequestByLAOid(Regid);
        }
        public DataSet GetRequestByLAOid18ACT(string Regid)
        {

            return rDAL.GetRequestByLAOid18ACT(Regid);
        }

        public DataSet GetRequestByLAOid18ACT_Consent(string Regid)
        {

            return rDAL.GetRequestByLAOid18ACT_Consent(Regid);
        }

        public DataSet GetRequestByLAOid18act(string Regid)
        {

            return rDAL.GetRequestByLAOid18act(Regid);
        }

        public DataSet GetRequestByLAOidEdit(string Regid)
        {

            return rDAL.GetRequestByLAOidEdit(Regid);
        }
        #region TAHReqRpt
        public DataSet GetRequestsByTAHid(string Regid)
        {

            return rDAL.GetRequestsByTAHid(Regid);
        }
        public DataSet GetRequestsByTAHid18ACT(string Regid)
        {

            return rDAL.GetRequestsByTAHid18ACT(Regid);
        }
        public DataSet GetRequestsByTAHidEdit(string Regid)
        {

            return rDAL.GetRequestsByTAHidEdit(Regid);
        }
        #endregion
        public DataSet GetRequestsByJCid18ACT(string Regid)
        {

            return rDAL.GetRequestsByJCid18ACT(Regid);
        }

        public DataSet GetRequestsByJCid(string Regid)
        {

            return rDAL.GetRequestsByJCid(Regid);
        }
        public DataSet GetRequestsByDROid(string Regid)
        {

            return rDAL.GetRequestsByDROid(Regid);
        }


        public DataSet GetRequestsByDROid18ACT(string Regid)
        {

            return rDAL.GetRequestsByDROid18ACT(Regid);
        }


        public DataSet GetRequestsByDepTAhid(string Regid)
        {

            return rDAL.GetRequestsByDepTAhid(Regid);
        }

        public DataSet GetRequestsByDepTAhid18Act(string Regid)
        {

            return rDAL.GetRequestsByDepTAhid18Act(Regid);
        }
        public DataSet GetRequestsByRIid(string Regid)
        {

            return rDAL.GetRequestsByRIid(Regid);
        }
        public DataSet GetRequestsByRIid18ACT(string Regid)
        {

            return rDAL.GetRequestsByRIid18ACT(Regid);
        }
        public DataSet GetRequestsByDepTAhidEdit(string Regid)
        {

            return rDAL.GetRequestsByDepTAhidEdit(Regid);
        }
        public DataSet GetRequestsByAOid(string Regid)
        {

            return rDAL.GetRequestsByAOid(Regid);
        }


        public DataSet GetRequestsByAOid18ACT(string Regid)
        {

            return rDAL.GetRequestsByAOid18ACT(Regid);
        }
        public DataSet GetRequestsByCOid(string Regid)
        {

            return rDAL.GetRequestsByCOid(Regid);
        }
        public DataSet GetRequestsByCOid18Act(string Regid)
        {

            return rDAL.GetRequestsByCOid18Act(Regid);
        }
        public DataSet GetRequestsByCOidEdit(string Regid)
        {

            return rDAL.GetRequestsByCOidEdit(Regid);
        }
        public DataSet GetRequestsBySECAsstid(string Regid)
        {

            return rDAL.GetRequestsBySECAsstid(Regid);
        }

        public DataSet GetRequestsBySECAsstid18ACT(string Regid)
        {

            return rDAL.GetRequestsBySECAsstid18ACT(Regid);
        }
        public DataSet GetRequestsByLAOid(string Regid)
        {

            return rDAL.GetRequestsByLAOid(Regid);
        }

        public DataSet GetusersBrowndata(string regid, string UserID)
        {

            return rDAL.GetusersBrowndata(regid, UserID);
        }

        public bool UpdateSplCol(string gonumber, string godate, string gopath, string name, string phnno, string email, string pid, string reqid, string createby)
        {

            return rDAL.UpdateSplCol(gonumber, godate, gopath, name, phnno, email, pid, reqid, createby);
        }
        public bool UpdateSplColBrowndata(string gonumber, string godate, string gopath, string name, string phnno, string email, string pid, string reqid, string createby)
        {

            return rDAL.UpdateSplColBrowndata(gonumber, godate, gopath, name, phnno, email, pid, reqid, createby);
        }
        public bool UpdateCOLApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateCOLApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }


        public bool UpdateCOLApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateCOLApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateSECApproverejectstatus(string regid, string remarks, string updateby)
        {

            return rDAL.UpdateSECApproverejectstatus(regid, remarks, updateby);
        }

        public bool UpdateSECApproverejectstatus18ACT(string regid, string remarks, string updateby)
        {

            return rDAL.UpdateSECApproverejectstatus18ACT(regid, remarks, updateby);
        }
        public bool UpdateLAOApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateLAOApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateLAOApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateLAOApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateLAOApproverejectstatus18ACT_Consent(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateLAOApproverejectstatus18ACT_Consent(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateLAOApproverejectstatus18ACTConsent(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateLAOApproverejectstatus18ACTConsent(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateLAOApproverejectstatusEdit(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateLAOApproverejectstatusEdit(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateLAOApproverejectstatusEdit_PNID(string status, string pnid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateLAOApproverejectstatusEdit_PNID(status, pnid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateLAOTOCOlPNstatus(string regid, string remarks, string updateby, string filepath, string PNID, string LAO_Inspection, string Field_Verification, string Surveyors_Field_Verification, string Combined_Sketch, string RSRFLR, string othername, string otherpath)
        {

            return rDAL.UpdateLAOTOCOlPNstatus(regid, remarks, updateby, filepath, PNID, LAO_Inspection, Field_Verification, Surveyors_Field_Verification, Combined_Sketch, RSRFLR, othername, otherpath);
        }
        public bool UpdateLAOTOCOlPNstatus18Act(string regid, string remarks, string updateby, string filepath, string PNID, string LAO_Inspection, string Field_Verification, string Surveyors_Field_Verification, string Combined_Sketch, string RSRFLR, string othername, string otherpath)
        {

            return rDAL.UpdateLAOTOCOlPNstatus18Act(regid, remarks, updateby, filepath, PNID, LAO_Inspection, Field_Verification, Surveyors_Field_Verification, Combined_Sketch, RSRFLR, othername, otherpath);
        }

        public bool UpdateLAOTOCOlPNstatus18Act_Consent(string regid, string remarks, string updateby, string filepath, string PNID, string LAO_Inspection, string Field_Verification, string Surveyors_Field_Verification, string Combined_Sketch, string RSRFLR, string othername, string otherpath)
        {

            return rDAL.UpdateLAOTOCOlPNstatus18Act_Consent(regid, remarks, updateby, filepath, PNID, LAO_Inspection, Field_Verification, Surveyors_Field_Verification, Combined_Sketch, RSRFLR, othername, otherpath);
        }

        public bool UpdateLAOTOCOlDDstatus(DataTable dt, string updateby, string Notice152_Filepath, string Remarks152_Filepath, string Decision152_Filepath, string Subdivision_Rescored_Filepath, string otherfilename, string otherfilepath)
        {

            return rDAL.UpdateLAOTOCOlDDstatus(dt, updateby, Notice152_Filepath, Remarks152_Filepath, Decision152_Filepath, Subdivision_Rescored_Filepath, otherfilename, otherfilepath);
        }
        public bool UpdateLAOTOCOlGeneratePNstatus(string regid, string remarks, string updateby, string filepath, string Pnid)
        {

            return rDAL.UpdateLAOTOCOlGeneratePNstatus(regid, remarks, updateby, filepath, Pnid);
        }
        public bool UpdateLAOTOCOlGenerateDDstatus(DataTable dt, string updateby)
        {

            return rDAL.UpdateLAOTOCOlGenerateDDstatus(dt, updateby);
        }

        public bool UpdateLAOAPPROVELPNstatus(string regid, string remarks, string updateby, string filepath)
        {

            return rDAL.UpdateLAOAPPROVELPNstatus(regid, remarks, updateby, filepath);
        }
        public bool UpdateCOLTOLAODRAFTPNstatus(string regid, string remarks, string updateby, string filepath, string PNID)
        {

            return rDAL.UpdateCOLTOLAODRAFTPNstatus(regid, remarks, updateby, filepath, PNID);
        }

        public bool UpdateCOLTOLAODRAFTDDstatus(DataTable dt, string updateby)
        {

            return rDAL.UpdateCOLTOLAODRAFTDDstatus(dt, updateby);
        }
        public bool UpdateCOLFINALDDstatus(DataTable dt, string updateby)
        {

            return rDAL.UpdateCOLFINALDDstatus(dt, updateby);
        }


        public bool UpdatePNAPPROVEstatus(string regid, string remarks, string updateby, string filepath, string coltolaopath, string pnid)
        {

            return rDAL.UpdatePNAPPROVEstatus(regid, remarks, updateby, filepath, coltolaopath, pnid);
        }
        public bool UpdateCOLTOLAOApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string Colfinalfilepath, string Coltolaofilepath)
        {

            return rDAL.UpdateCOLTOLAOApproverejectstatus(status, regid, remarks, updateby, fstatus, Colfinalfilepath, Coltolaofilepath);
        }

        public bool UpdateCOLTOLAOApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string Colfinalfilepath, string Coltolaofilepath)
        {

            return rDAL.UpdateCOLTOLAOApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, Colfinalfilepath, Coltolaofilepath);
        }
        public bool UPdateLAOAppointment(string ProjectID, string regid, string UserID, string CreatedBy)
        {

            return rDAL.UPdateLAOAppointment(ProjectID, regid, UserID, CreatedBy);
        }

        public bool UPdateLAOAppointment18ACT(string ProjectID, string regid, string UserID, string CreatedBy)
        {

            return rDAL.UPdateLAOAppointment18ACT(ProjectID, regid, UserID, CreatedBy);
        }
        public bool UPdateDTAHAppointment(string ProjectID, string regid, string UserID, string CreatedBy)
        {

            return rDAL.UPdateDTAHAppointment(ProjectID, regid, UserID, CreatedBy);
        }
        public bool UPdateDTAHAppointmentConsent(string ProjectID, string regid, string UserID, string CreatedBy)
        {

            return rDAL.UPdateDTAHAppointmentConsent(ProjectID, regid, UserID, CreatedBy);
        }
        public bool UPdateRIAppointment(string ProjectID, string regid, string UserID, string CreatedBy)
        {

            return rDAL.UPdateRIAppointment(ProjectID, regid, UserID, CreatedBy);
        }
        public bool UPdateDIOSAppointment(string ProjectID, string regid, string UserID, string CreatedBy)
        {

            return rDAL.UPdateDIOSAppointment(ProjectID, regid, UserID, CreatedBy);
        }
        public bool UPdateSURVEYORAppointment(string ProjectID, string regid, string UserID, string CreatedBy)
        {

            return rDAL.UPdateSURVEYORAppointment(ProjectID, regid, UserID, CreatedBy);
        }
        public bool UPdateDEOAppointment(string ProjectID, string regid, string UserID, string CreatedBy)
        {

            return rDAL.UPdateDEOAppointment(ProjectID, regid, UserID, CreatedBy);
        }
        public bool UpdateJCApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateJCApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateJCApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateJCApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateTAHApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateTAHApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateTAHApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateTAHApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateTAHApproverejectstatusEdit(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateTAHApproverejectstatusEdit(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateTAHApproverejectstatusEdit_PNID(string status, string pnid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateTAHApproverejectstatusEdit_PNID(status, pnid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateDROApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDROApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateDROApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDROApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateDepTAHApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDepTAHApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateDepTAHApproverejectstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDepTAHApproverejectstatus18Act(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateDepTAHApproverejectstatusEdit(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDepTAHApproverejectstatusEdit(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateDepTAHApproverejectstatusEditPNID(string status, string PNID, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDepTAHApproverejectstatusEditPNID(status, PNID, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateAOApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateAOApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }


        public bool UpdateAOApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateAOApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateCOApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateCOApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateCOApproverejectstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateCOApproverejectstatus18Act(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateCOApproverejectstatusEdit(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateCOApproverejectstatusEdit(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateSECAsstApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateSECAsstApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateSECAsstApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateSECAsstApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateLAOApproverejectstatus(string status, string regid, string remarks, string updateby)
        {

            return rDAL.UpdateLAOApproverejectstatus(status, regid, remarks, updateby);
        }
        public DataSet GetRequestsfilebyid(string Regid)
        {

            return rDAL.GetRequestsfilebyid(Regid);
        }
        public DataSet GetProjects(string Regid)
        {

            return rDAL.GetProjects(Regid);
        }
        public DataSet GetProjectsCRR()
        {

            return rDAL.GetProjectsCRR();
        }

        public bool UpdateApproverejectstatus(string status, string regid, string remarks, string updateby, string filepath,
            string Brown_Data_Flag)
        {

            return rDAL.UpdateApproverejectstatus(status, regid, remarks, updateby, filepath, Brown_Data_Flag);
        }

        public bool UpdateBrownDataFlag(string ProjectID, string UserID, string Brown_Data_Flag, string Brown_Data_Sub_Flag)
        {

            return rDAL.UpdateBrownDataFlag(ProjectID, UserID, Brown_Data_Flag, Brown_Data_Sub_Flag);
        }
        public bool UpdateBrownDataPNDDPaths(string ProjectID, string pn, string dd, string type)
        {

            return rDAL.UpdateBrownDataPNDDPaths(ProjectID, pn, dd, type);
        }
        public bool UpdatePNLAOApproverejectstatus(string regid, string remarks, string updateby)
        {

            return rDAL.UpdatePNLAOApproverejectstatus(regid, remarks, updateby);
        }

        public bool UpdateApproverejectstatusSUP(string status, string regid, string remarks, string updateby, string filepath)
        {

            return rDAL.UpdateApproverejectstatusSUP(status, regid, remarks, updateby, filepath);
        }
        public bool UpdateApproverejectstatusJoint(string status, string regid, string remarks, string updateby, string filepath)
        {

            return rDAL.UpdateApproverejectstatusJoint(status, regid, remarks, updateby, filepath);
        }


        public bool InsertSchemaRR(SchemaDocs sd)
        {

            return rDAL.InsertSchemaRR(sd);
        }

        //Token reg start Naresh
        public DataTable Insert_UserTokenRegistration(string Token_ID, string Issuer_Name, string Serial_Number,
                                                      string Org_Name, string Address, string label_No,
                                                    DateTime Valid_From, DateTime Valid_To, string Createdby,
                                                     string TokenType, string Tokenassignto, string Encryptiontype, string KeyID)
        {
            return rDAL.Insert_UserTokenRegistration(Token_ID, Issuer_Name, Serial_Number, Org_Name, Address, label_No, Valid_From, Valid_To, Createdby, TokenType, Tokenassignto, Encryptiontype, KeyID);
        }

        //Token reg end Naresh


        //Token validating start Naresh
        public DataTable GetTokenDetails(string userid)
        {
            return rDAL.GetTokenDetails(userid);
        }

        public bool UpdateRIApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateRIApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }
        public bool UpdateRIApproverejectstatus18ACT(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateRIApproverejectstatus18ACT(status, regid, remarks, updateby, fstatus, filepath);
        }
        public DataSet GetRequestsByDIOSid(string Regid)
        {

            return rDAL.GetRequestsByDIOSid(Regid);
        }
        public DataSet GetRequestsByDIOSid18Act(string Regid)
        {

            return rDAL.GetRequestsByDIOSid18Act(Regid);
        }
        public bool UpdateDIOSApproverejectstatus(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDIOSApproverejectstatus(status, regid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateDIOSApproverejectstatus18Act(string status, string regid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDIOSApproverejectstatus18Act(status, regid, remarks, updateby, fstatus, filepath);
        }
        //Token validating end Naresh

        #region " Edit RI & DIOS "
        public bool UpdateRIApproverejectstatusEdit_PNID(string status, string pnid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateRIApproverejectstatusEdit_PNID(status, pnid, remarks, updateby, fstatus, filepath);
        }

        public bool UpdateDIOSApproverejectstatusEdit_PNID(string status, string pnid, string remarks, string updateby, string fstatus, string filepath)
        {

            return rDAL.UpdateDIOSApproverejectstatusEdit_PNID(status, pnid, remarks, updateby, fstatus, filepath);
        }

        #endregion


    }
}
