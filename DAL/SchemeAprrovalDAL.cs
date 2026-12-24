using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DAL
{
   public class SchemeAprrovalDAL
    {
        public DataTable Get_DistrictMaster()
        {

            SqlConnection con = Connections2.GetConnection();
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            if (!con.Database.Equals("APRR_Packages"))
            {
                con.ChangeDatabase("APRR_Packages");
            }
            DataTable dthistory = new DataTable();
            try
            {
                //Get_PdfFamilydetailsbyPDFIF(@PDFID Nvarchar(50)) Get_PdfFamilydetailsbyPDFID(@PDFID 
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_DistrictsMaster";
                //cmd.Parameters.AddWithValue("@PDFID", PDFID);
                cmd.Connection = con;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dthistory);
                return dthistory;
            }
            catch (SqlException sqx)
            {
                throw sqx;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

        }
        public DataTable Get_MandalMaster(string DistrictID)
        {

            SqlConnection con = Connections2.GetConnection();
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            if (!con.Database.Equals("APRR_Packages"))
            {
                con.ChangeDatabase("APRR_Packages");
            }
            DataTable dthistory = new DataTable();
            try
            {
                //Get_PdfFamilydetailsbyPDFIF(@PDFID Nvarchar(50)) Get_PdfFamilydetailsbyPDFID(@PDFID 
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_MandalsMaster";
                cmd.Parameters.AddWithValue("@DistrictID", DistrictID);
                cmd.Connection = con;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dthistory);
                return dthistory;
            }
            catch (SqlException sqx)
            {
                throw sqx;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

        }

        public DataTable Get_VillageMaster(string DistrictID, string MandalID)
        {

            SqlConnection con = Connections2.GetConnection();
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            if (!con.Database.Equals("APRR_Packages"))
            {
                con.ChangeDatabase("APRR_Packages");
            }
            DataTable dthistory = new DataTable();
            try
            {
                //Get_PdfFamilydetailsbyPDFIF(@PDFID Nvarchar(50)) Get_PdfFamilydetailsbyPDFID(@PDFID 
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_VillageMaster";
                cmd.Parameters.AddWithValue("@DistrictID", DistrictID);
                cmd.Parameters.AddWithValue("@MandalID", MandalID);
                cmd.Connection = con;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dthistory);
                return dthistory;
            }
            catch (SqlException sqx)
            {
                throw sqx;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

        }


        public DataTable Get_HabitationMaster(string DistrictID, string MandalID, string villageid)
        {

            SqlConnection con = Connections2.GetConnection();
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            if (!con.Database.Equals("APRR_Packages"))
            {
                con.ChangeDatabase("APRR_Packages");
            }
            DataTable dthistory = new DataTable();
            try
            {
                //Get_PdfFamilydetailsbyPDFIF(@PDFID Nvarchar(50)) Get_PdfFamilydetailsbyPDFID(@PDFID 
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Habitaions";
                cmd.Parameters.AddWithValue("@did", DistrictID);
                cmd.Parameters.AddWithValue("@mid", MandalID);
                cmd.Parameters.AddWithValue("@vid", villageid);
                cmd.Connection = con;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dthistory);
                return dthistory;
            }
            catch (SqlException sqx)
            {
                throw sqx;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

        }
        public DataSet GetScheme(string Distid, string MandalID, string Villageid, string Habitation)
        {

            SqlConnection con = Connections2.GetConnection();
            DataSet dthistory = new DataSet();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_DRAFT_SCHEME_Details_new";
                cmd.Parameters.AddWithValue("@DistID", Distid);
                cmd.Parameters.AddWithValue("@MandalID", MandalID);
                cmd.Parameters.AddWithValue("@VillageID", Villageid);
                cmd.Parameters.AddWithValue("@Habitation", Habitation);
                //@UserID
                cmd.Connection = con;
                con.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dthistory);
                return dthistory;
            }
            catch (SqlException sqx)
            {
                throw sqx;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

        }
        public DataSet GetCOLRemarks(string Distid, string MandalID, string Villageid, string Habitation)
        {

            SqlConnection con = Connections2.GetConnection();
            DataSet dthistory = new DataSet();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Remarks_COL_DRO_SS_SA";
                cmd.Parameters.AddWithValue("@DistID", Distid);
                cmd.Parameters.AddWithValue("@MandalID", MandalID);
                cmd.Parameters.AddWithValue("@VillageID", Villageid);
                cmd.Parameters.AddWithValue("@Habitation", Habitation);
                //@UserID
                cmd.Connection = con;
                con.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dthistory);
                return dthistory;
            }
            catch (SqlException sqx)
            {
                throw sqx;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

        }
        public bool UpdateSchemeCOL(string status, string remarks, string distid, string mandalid, string villagid, string habittionid, string updatedby)
        {
            bool result = false;
            SqlConnection con = Connections2.GetConnection();
            SqlCommand objCmd = null;

            try
            {
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                objCmd = new SqlCommand("Update_DRAFT_SCHEME_COL_new", con);
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.Parameters.AddWithValue("@Distid", distid);
                objCmd.Parameters.AddWithValue("@StatusID", status);
                objCmd.Parameters.AddWithValue("@Remarks", remarks);
                objCmd.Parameters.AddWithValue("@Mandalid", mandalid);
                objCmd.Parameters.AddWithValue("@Villageid", villagid);
                objCmd.Parameters.AddWithValue("@Habitation", habittionid);
                objCmd.Parameters.AddWithValue("@Create_By", updatedby);




                int count = objCmd.ExecuteNonQuery();
                if (count > 0)
                {
                    result = true;
                }
                else
                {
                    result = false;
                }

            }
            catch (SqlException e)
            {
                // throw new Exception(e.Message.ToString());
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

            return result;
        }

        public bool UpdateSchemeCOL_DRO(string status, string remarks, string distid, string mandalid, string villagid, string habittionid, string updatedby)
        {
            bool result = false;
            SqlConnection con = Connections2.GetConnection();
            SqlCommand objCmd = null;

            try
            {
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                objCmd = new SqlCommand("COL_DRO_Update_NEW", con);
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.Parameters.AddWithValue("@Distid", distid);
                objCmd.Parameters.AddWithValue("@Status", status);
                objCmd.Parameters.AddWithValue("@Remarks", remarks);
                objCmd.Parameters.AddWithValue("@Mandalid", mandalid);
                objCmd.Parameters.AddWithValue("@villageid", villagid);
                objCmd.Parameters.AddWithValue("@habitation", habittionid);
                objCmd.Parameters.AddWithValue("@Create_By", updatedby);




                int count = objCmd.ExecuteNonQuery();
                if (count > 0)
                {
                    result = true;
                }
                else
                {
                    result = false;
                }

            }
            catch (SqlException e)
            {
                // throw new Exception(e.Message.ToString());
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

            return result;
        }

        public bool UpdateSchemeCOL_SS(string status, string remarks, string distid, string mandalid, string villagid, string habittionid, string updatedby)
        {
            bool result = false;
            SqlConnection con = Connections2.GetConnection();
            SqlCommand objCmd = null;

            try
            {
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                objCmd = new SqlCommand("COL_Sec_SUPT_Update_NEW", con);
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.Parameters.AddWithValue("@Distid", distid);
                objCmd.Parameters.AddWithValue("@Status", status);
                objCmd.Parameters.AddWithValue("@Remarks", remarks);
                objCmd.Parameters.AddWithValue("@Mandalid", mandalid);
                objCmd.Parameters.AddWithValue("@villageid", villagid);
                objCmd.Parameters.AddWithValue("@habitation", habittionid);
                objCmd.Parameters.AddWithValue("@Create_By", updatedby);




                int count = objCmd.ExecuteNonQuery();
                if (count > 0)
                {
                    result = true;
                }
                else
                {
                    result = false;
                }

            }
            catch (SqlException e)
            {
                // throw new Exception(e.Message.ToString());
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

            return result;
        }

        public bool UpdateSchemeCOL_SA(string status, string remarks, string distid, string mandalid, string villagid, string habittionid, string updatedby)
        {
            bool result = false;
            SqlConnection con = Connections2.GetConnection();
            SqlCommand objCmd = null;

            try
            {
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                objCmd = new SqlCommand("COL_SA_Update_NEW", con);
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.Parameters.AddWithValue("@Distid", distid);
                objCmd.Parameters.AddWithValue("@Status", status);
                objCmd.Parameters.AddWithValue("@Remarks", remarks);
                objCmd.Parameters.AddWithValue("@Mandalid", mandalid);
                objCmd.Parameters.AddWithValue("@villageid", villagid);
                objCmd.Parameters.AddWithValue("@habitation", habittionid);
                objCmd.Parameters.AddWithValue("@Create_By", updatedby);




                int count = objCmd.ExecuteNonQuery();
                if (count > 0)
                {
                    result = true;
                }
                else
                {
                    result = false;
                }

            }
            catch (SqlException e)
            {
                // throw new Exception(e.Message.ToString());
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

            return result;
        }

    }
}
