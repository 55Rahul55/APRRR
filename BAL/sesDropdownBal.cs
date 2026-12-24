using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BAL
{
    public class sesDropdownBal
    {
        sesDropdownDal obj = new sesDropdownDal();
        public DataSet GetAllTableFormats()
        {
            return obj.GetAllTableFormats();

        }
       

        public DataTable GetAbstractOfHabitationsSocialstatus()
        {
            return obj.GetAbstractOfHabitationsSocialstatus();

        }
        public DataTable GetRRSchemeProforma()
        {
            return obj.GetRRSchemeProforma();
        }
        public DataTable GetFamilyDetailsforEdit(string HouseholdID)
        {
            return obj.GetFamilyDetailsforEdit(HouseholdID);
        }
        public DataTable GetPDFDetails(string pdfID)
        {
            return obj.GetPDFDetails(pdfID);
        }

        public DataTable UpdatePDFRROConfirmation(string pdfID,string memberID,string remarks,string userID)
        {
            return obj.updatePDFRROdetails(pdfID,memberID,remarks,userID);
        }

        public DataTable updatePDFRROApprovedetails(sesRROApproveParams objsesRROApproveParams)
        {
            return obj.updatePDFRROApprovedetails(objsesRROApproveParams);
        }

        public DataTable GetColumnsIds()
        {
            return obj.GetColumnsIds();
        }

        public DataTable UpdateCattleCount(string RowID, string CattleID, string CattleCount, string CreatedBy)
        {
            return obj.UpdateCattleCount(RowID, CattleID, CattleCount, CreatedBy);
        }

        public DataTable UpdateTreeCount(string RowID, string TreeID, string TreeCount, string CreatedBy)
        {
            return obj.UpdateTreeCount(RowID, TreeID, TreeCount, CreatedBy);
        }

        public DataTable UpdatePSConfirmation(string RowID, string HHSID, string Remarks)
        {

            return obj.UpdatePSConfirmation(RowID, HHSID, Remarks);
        }

        public DataTable updateSESdetails(string RowID, string columnID, string value, string userID)
        {
            return obj.updateSESdetails(RowID,columnID,value,userID);
        }
        public DataTable GetsesDataUpdatedTrack(string RowID, string columnID,  string userID)
        {
            return obj.GetsesDataUpdatedTrack(RowID, columnID, userID);
        }

        #region sesBasicDetails

        public DataTable RejectBeneficiary(string HHSID, string RowID, string flag, string CreatedBy)
        {

            return obj.RejectBeneficiary(HHSID, RowID,  flag,  CreatedBy);

        }
        public DataTable GetOccupations()
        {
            return obj.GetOccupations();
        }
        //GetTradeorBusinessMaster
        public DataTable GetTradeorBusinessMaster()
        {
            return obj.GetTradeorBusinessMaster();
        }
        public DataTable GetTypeofDisabilityMaster()
        {
            return obj.GetTypeofDisabilityMaster();
        }
        public DataTable Getskillsknownmaster()
        {
            return obj.Getskillsknownmaster();
        }
        public DataTable GetRelations()
        {
            return obj.GetRelations();
        }
        public DataTable GetEducationQualifications()
        {
            return obj.GetEducationQualifications();
        }

        public DataTable GetCaste()
        {
            return obj.GetCaste();
        }
        public DataTable GetSubcastes(string castId)
        {
            return obj.GetSubcastes(castId);
        }
        public DataTable GetBanks()
        {
            return obj.GetBanks();
        }
        public DataTable GetFamilyDetails(string RowId)
        {
            return obj.Get_Familydetails(RowId);
        }
        #endregion

        #region HouselevelDetails
        //GetOptionTypes
        public DataTable GetOptionTypes()
        {
            return obj.GetOptionTypes();
        }
        public DataTable GetEntitlement_Master()
        {
            return obj.GetEntitlement_Master();
        }
        public DataTable GetAnnuityTypeMaster()
        {
            return obj.GetAnnuityTypeMaster();
        }
        public DataTable getPdfids(string HHSID)
        {
            return obj.getPdfids(HHSID);
        }

        public DataTable GetCattleDetails(string rowid)
        {
            return obj.GetCattleDetails(rowid);
        }

        public DataTable GetTreesDetails(string rowid)
        {
            return obj.GetTreesDetails(rowid);
        }


        public DataTable GetHouseconstructionType()
        {
            return obj.GetHouseconstructionType();
        }
        #endregion

        #region SesAdminData

        public DataSet Get_DynamicSesData(string percentagevalue)
        {
            return obj.Get_DynamicSesData(percentagevalue);
        }
        public DataTable Get_RRComponent()
        {
            return obj.Get_RRComponent();
        }
        public int Insert_RRComponent(RRTable3_Params param)
        {
            return obj.Insert_RRComponent(param);
        }
        public DataTable Insert_ColonyDetails(ColonyParams cparam)
        {
            return obj.Insert_ColonyDetails(cparam);
        }
        public int Insert_Remarks(Remarks_Params rparam)
        {
            return obj.Insert_Remarks(rparam);
        }
        public DataTable Get_Remarks()
        {
            return obj.Get_Remarks();
        }

        public DataTable InsertCostEstimates(costparams objparams)
        {
            return obj.InsertCostEstimatesT3T4(objparams);
        }
        public DataTable Get_Seqnum(string tablename)
        {
            return obj.Get_Seqnum(tablename);
        }
        public DataTable Get_ColonyDetails(string CreatedBy)
        {
            return obj.Get_ColonyDetails(CreatedBy);
        }
        public DataTable Get_ColonyAmenities(string ColnyId)
        {
            return obj.Get_ColonyAminities(ColnyId);
        }

        public int Delete_ColonyDetails(string ColonyID, string UserID)
        {
            return obj.Delete_ColonyDetails(ColonyID, UserID);
        }
        public int Delete_ColonyAminities(string ColonyID)
        {
            return obj.Delete_ColonyAminities(ColonyID);
        }
        public DataTable Get_HHSWiseData(string Houseid)
        {
            return obj.Get_HHSWiseData(Houseid);
        }
        public DataTable Get_PDFfamilies(string HouseId, string Flag)
        {
            return obj.Get_PDFfamilies(HouseId, Flag);
        }
        public DataTable Get_PDFDDData(string HouseId)
        {
            return obj.Get_PDFDDData(HouseId);
        }
        public DataTable Get_PDFWisefamilydetails(string PDFID)
        {
            return obj.Get_PDFWisefamilydetails(PDFID);
        }
        
        public DataTable Update_RRO_PDF_Family_Status(string HHSID, string PDFID, string Flag, string Remarks, string Createdby)
        {
            return obj.Update_RRO_PDF_Family_Status(HHSID, PDFID, Flag, Remarks, Createdby);
        }
        public DataTable Update_MRO_PDF_Family_Status(string HHSID, string PDFID, string Flag, string Remarks, string CreatedBy)
        {
            return obj.Update_MRO_PDF_Family_Status(HHSID, PDFID, Flag, Remarks, CreatedBy);
        }
        public DataTable Update_MRO_PDF_Family_Relations(string HHSID, string PDFID, string RowID, string RelationID)
        {
            return obj.Update_MRO_PDF_Family_Relations(HHSID, PDFID, RowID, RelationID);
        }
        public DataTable InsertDetails(Saveparams objparams)
        {
            return obj.InsertDetails(objparams);
        }

        public DataTable Get_SesPdfdetails(string HSSID)
        {
            return obj.Get_SesPdfdetails(HSSID);
        }
        #endregion

        public DataTable SesSurveyDetails_Insert(SesSurveyDetails_Params param)
        {
            return obj.SesSurveyDetails_Insert(param);
        }

        public DataTable FamilyDetails_Insert()
        {
            return obj.FamilyDetails_Insert();
        }

        public DataTable Get_DistrictMaster()
        {
            return obj.Get_DistrictMaster();
        }
        public DataTable Get_MandalMaster(string DistrictID)
        {
            return obj.Get_MandalMaster(DistrictID);
        }
        public DataTable Get_VillageMaster(string DistrictID, string MandalID)
        {
            return obj.Get_VillageMaster(DistrictID, MandalID);
        }
        public int Insert_OldAminities(ParamsOLD objparams)
        {
            return obj.Insert_OldAminities(objparams);
        }
    }
}
