using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BAL
{
   public class SchemeAprrovalBAL
    {
        SchemeAprrovalDAL obj = new SchemeAprrovalDAL();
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
        public DataTable Get_HabitationMaster(string DistrictID, string MandalID, string villageid)
        {
            return obj.Get_HabitationMaster(DistrictID, MandalID, villageid);
        }
        public DataSet GetScheme(string Distid, string MandalID, string Villageid, string Habitation)
        {

            return obj.GetScheme(Distid, MandalID, Villageid, Habitation);
        }
        public DataSet GetCOLRemarks(string Distid, string MandalID, string Villageid, string Habitation)
        {

            return obj.GetCOLRemarks(Distid, MandalID, Villageid, Habitation);
        }
        public bool UpdateSchemeCOL(string status, string remarks, string distid, string mandalid, string villagid, string habittionid, string updatedby)
        {
           
            return obj.UpdateSchemeCOL(status,remarks,distid,mandalid,villagid,habittionid,updatedby);
        }
        public bool UpdateSchemeCOL_DRO(string status, string remarks, string distid, string mandalid, string villagid, string habittionid, string updatedby)
        {

            return obj.UpdateSchemeCOL_DRO(status, remarks, distid, mandalid, villagid, habittionid, updatedby);
        }
        public bool UpdateSchemeCOL_SS(string status, string remarks, string distid, string mandalid, string villagid, string habittionid, string updatedby)
        {

            return obj.UpdateSchemeCOL_SS(status, remarks, distid, mandalid, villagid, habittionid, updatedby);
        }
        public bool UpdateSchemeCOL_SA(string status, string remarks, string distid, string mandalid, string villagid, string habittionid, string updatedby)
        {

            return obj.UpdateSchemeCOL_SA(status, remarks, distid, mandalid, villagid, habittionid, updatedby);
        }
    }
}
