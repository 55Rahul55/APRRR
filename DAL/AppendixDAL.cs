using DAL.VModels;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DAL
{
    public class AppendixDAL
    {
        public DataTable GetProJNameAndDeptNameDAL(string regId)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_User_Wise_Project_Details_APP_2";
                cmd.Parameters.AddWithValue("@Registration_ID", regId);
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
        public DataTable Get_Appendix3_Details_DAL(string regId)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Appendix_3_Details";
                cmd.Parameters.AddWithValue("@ProjectID", regId);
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

        public DataTable Get_Appendix2_Details_DAL(string regId)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Appendix_2_Details";
                cmd.Parameters.AddWithValue("@ProjectID", regId);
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

        public bool InsertAppendixTwoDAL(Appendix2VM appvm)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_Appendix_2";
                cmd.Parameters.AddWithValue("@ProjectID", appvm.CreatedBy);
                cmd.Parameters.AddWithValue("@NameOfProject", appvm.NameOfProject);
                cmd.Parameters.AddWithValue("@NameOfDept", appvm.NameOfDept);
               
                cmd.Parameters.AddWithValue("@PurposeOfAcquisition", appvm.PurposeOfAcquisition);
                cmd.Parameters.AddWithValue("@RequisitionOfActByGov2_1", appvm.RequisitionOfActByGov2_1);
                cmd.Parameters.AddWithValue("@RequistionOfAct2_1_ATo2_F", appvm.RequistionOfAct2_1_ATo2_F);
                cmd.Parameters.AddWithValue("@RequistionOfAct2_2_AOrB", appvm.RequistionOfAct2_2_AOrB);
                cmd.Parameters.AddWithValue("@FamiliesAffectedOfAct3_C_IToVI", appvm.FamiliesAffectedOfAct3_C_IToVI);
                cmd.Parameters.AddWithValue("@RequistionOfAct40", appvm.RequistionOfAct40);
                cmd.Parameters.AddWithValue("@RequistionOfAct40_OnGround", appvm.RequistionOfAct40_OnGround);
                cmd.Parameters.AddWithValue("@LandToBeAcquired", appvm.LandToBeAcquired);
                if (appvm.LandToBeAcquired_OnDate!="")
                {
                    cmd.Parameters.AddWithValue("@LandToBeAcquired_OnDate", appvm.LandToBeAcquired_OnDate);
                }
                else 
                {
                    cmd.Parameters.AddWithValue("@LandToBeAcquired_OnDate", DBNull.Value);
                }
                cmd.Parameters.AddWithValue("@Terms_Negotiation", appvm.Terms_Negotiation);
                if (appvm.Negotiation_FilePath=="")
                {
                    cmd.Parameters.AddWithValue("@Negotiation_FilePath", DBNull.Value);

                }
                else
                {
                    cmd.Parameters.AddWithValue("@Negotiation_FilePath", appvm.Negotiation_FilePath);
                }
             
                cmd.Parameters.AddWithValue("@DateOfIssue_ForProject", appvm.DateOfIssue_ForProject);
                cmd.Parameters.AddWithValue("@Project_FilePath", appvm.Project_FilePath);
                cmd.Parameters.AddWithValue("@RequisitionOfField_After_6WeeksFromTheDateOfProject", appvm.RequisitionOfField_After_6WeeksFromTheDateOfProject);
                cmd.Parameters.AddWithValue("@ReasonsForDelay", appvm.ReasonsForDelay);
                cmd.Parameters.AddWithValue("@RequiredLandTime", appvm.RequiredLandTim);
                cmd.Parameters.AddWithValue("@CreatedBy", appvm.ProjectID);
                cmd.Parameters.AddWithValue("@CreatedDate", appvm.CreatedDate);
                cmd.Parameters.AddWithValue("@SystemIP", appvm.SystemIP);

                cmd.Parameters.AddWithValue("@RequisitionOfActByGov2_1Remarks", appvm.RequisitionOfActByGov2_1Remarks);
                cmd.Parameters.AddWithValue("@RequistionOfAct2_1_ATo2_FRemarks", appvm.RequistionOfAct2_1_ATo2_FRemarks);
                cmd.Parameters.AddWithValue("@RequistionOfAct2_2_AOrBRemarks", appvm.RequistionOfAct2_2_AOrBRemarks);
                cmd.Parameters.AddWithValue("@RequistionOfAct40Remarks", appvm.RequistionOfAct40Remarks);
                cmd.Parameters.AddWithValue("@LandToBeAcquiredRemarks", appvm.LandToBeAcquiredRemarks);
                cmd.Parameters.AddWithValue("@RequisitionOfField_After_6WeeksFromTheDateOfProjectRemarks", appvm.RequisitionOfField_After_6WeeksRemarks);
                cmd.Parameters.AddWithValue("@Requisition_Sign", appvm.RequisitionSign);
                cmd.Parameters.AddWithValue("@Sec_Flag", appvm.SecFlagForGo);
                cmd.Parameters.AddWithValue("@Sec_Documnet", appvm.SecFileUploadPath);


                //@UserID
                cmd.Connection = con;
                con.Open();
                int i = cmd.ExecuteNonQuery();
                if (i>0)
                {
                    return true;
                }
                else
                {
                    return false;
                }
                //SqlDataAdapter da = new SqlDataAdapter(cmd);
                //da.Fill(dthistory);
                //return dthistory;
              
            }
            catch (SqlException sqx)
            {
                throw sqx;
            }
            catch (Exception ex)
            {
                return false;
                throw ex;
               
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
            return false;
        }

        public bool InsertAppendix3DAL(string projectname, string depatletter, DateTime? date, decimal estprojectcost, string createdBy, DateTime? CreatedDate, string sysIp,string pid)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_Appendix_3";
                cmd.Parameters.AddWithValue("@ProjectID", pid);
                cmd.Parameters.AddWithValue("@NameOfProject", projectname);
                cmd.Parameters.AddWithValue("@DeptLetterNo", depatletter);
                if (date!=null)
                {
                    cmd.Parameters.AddWithValue("@Date", date);
                }
                else
                {
                    cmd.Parameters.AddWithValue("@Date", DBNull.Value);
                }
                
                if (estprojectcost>0)
                {
                    cmd.Parameters.AddWithValue("@EstimatedCostOfProject", estprojectcost);
                }
                else
                {
                    cmd.Parameters.AddWithValue("@EstimatedCostOfProject", DBNull.Value);
                }
                cmd.Parameters.AddWithValue("@CreatedBy", createdBy);
                cmd.Parameters.AddWithValue("@CreatedDate", CreatedDate);
                cmd.Parameters.AddWithValue("@SystemIP", sysIp);
                //@UserID
                cmd.Connection = con;
                con.Open();
                int i = cmd.ExecuteNonQuery();
                if (i>0)
                {
                    return true;

                }
                else
                {
                    return false;
                }
                //SqlDataAdapter da = new SqlDataAdapter(cmd);
                //da.Fill(dthistory);
              
            }
            catch (SqlException sqx)
            {
                return false;
                throw sqx;
            }
            catch (Exception ex)
            {
                return false;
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
        public DataTable Update_Appendix3_FinalSub_DAL(string regId,string path)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Appendix_FinelSubmission_Update";
                cmd.Parameters.AddWithValue("@ProjectID", regId);
                cmd.Parameters.AddWithValue("@reqpath", path);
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

        public DataTable GetAppendixFinalSubmissionFlag(string ReqNo)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Appendix_FinelSubmission_Flag";
                cmd.Parameters.AddWithValue("@ProjectID", ReqNo);
                cmd.Parameters.AddWithValue("@reqpath", DBNull.Value);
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

        //        Get_Appendix_FinelSubmission_Flag]   
        //(  
        //@ProjectID varchar(50),  
        //@reqpath varchar(max)=null 



        #region " Appendix 2 18 Act "

        public bool InsertAppendixTwoDAL18ACT(Appendix2VM appvm)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_Appendix_2_18Act";
                cmd.Parameters.AddWithValue("@ProjectID", appvm.ProjectID);
                cmd.Parameters.AddWithValue("@NameOfProject", appvm.NameOfProject);
                cmd.Parameters.AddWithValue("@Total_Area", appvm.Total_Area);
                cmd.Parameters.AddWithValue("@Religious_Structures", appvm.Religious_Structures);
                cmd.Parameters.AddWithValue("@Reasons_for_Inclusion", appvm.Reasons_for_Inclusion);
                cmd.Parameters.AddWithValue("@CreatedBy", appvm.CreatedBy);
                cmd.Parameters.AddWithValue("@CreatedDate", appvm.CreatedDate);
                cmd.Parameters.AddWithValue("@SystemIP", appvm.SystemIP);
                cmd.Parameters.AddWithValue("@Sec_Flag", appvm.SecFlagForGo);
                cmd.Parameters.AddWithValue("@Sec_Documnet", appvm.SecFileUploadPath);
                cmd.Parameters.AddWithValue("@Form_A1", appvm.FormA1UploadPath);
                cmd.Parameters.AddWithValue("@Form_A2", appvm.FormA2UploadPath);
                cmd.Parameters.AddWithValue("@PurposeOfAcquisition", appvm.PurposeOfAcquisition);
                //@PurposeOfAcquisition

                //@ProjectID varchar(50),
                //@NameOfProject varchar(100),
                //@Total_Area decimal(18, 4),
                //@Religious_Structures Varchar(5),
                //@Reasons_for_Inclusion nvarchar(800),
                //@CreatedBy varchar(50),
                //@CreatedDate datetime,
                //@SystemIP nvarchar(25)


                //@UserID
                cmd.Connection = con;
                con.Open();
                int i = cmd.ExecuteNonQuery();
                if (i > 0)
                {
                    return true;
                }
                else
                {
                    return false;
                }
                //SqlDataAdapter da = new SqlDataAdapter(cmd);
                //da.Fill(dthistory);
                //return dthistory;

            }
            catch (SqlException sqx)
            {
                throw sqx;
            }
            catch (Exception ex)
            {
                return false;
                throw ex;

            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
            return false;
        }

        public DataTable Get_Appendix2_Details_DAL18ACT(string regId)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Appendix_2_Details_18Act";
                cmd.Parameters.AddWithValue("@ProjectID", regId);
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

        #endregion

        #region " Appendix 3 18 Act "

        public bool InsertAppendix3DAL18ACT(string projectname, string depatletter, DateTime? date, decimal estprojectcost, string createdBy, DateTime? CreatedDate, string sysIp, string pid)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_Appendix_3_18Act";
                cmd.Parameters.AddWithValue("@ProjectID", pid);
                cmd.Parameters.AddWithValue("@NameOfProject", projectname);
                cmd.Parameters.AddWithValue("@DeptLetterNo", depatletter);
                cmd.Parameters.AddWithValue("@Date", date);
                cmd.Parameters.AddWithValue("@EstimatedCostOfProject", estprojectcost);
                cmd.Parameters.AddWithValue("@CreatedBy", createdBy);
                cmd.Parameters.AddWithValue("@CreatedDate", CreatedDate);
                cmd.Parameters.AddWithValue("@SystemIP", sysIp);
                //@UserID
                cmd.Connection = con;
                con.Open();
                int i = cmd.ExecuteNonQuery();
                if (i > 0)
                {
                    return true;

                }
                else
                {
                    return false;
                }
                //SqlDataAdapter da = new SqlDataAdapter(cmd);
                //da.Fill(dthistory);

            }
            catch (SqlException sqx)
            {
                return false;
                throw sqx;
            }
            catch (Exception ex)
            {
                return false;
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

        public DataTable Get_Appendix3_Details_DAL18ACT(string regId)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Appendix_3_Details_18Act";
                cmd.Parameters.AddWithValue("@ProjectID", regId);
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

        public DataTable Update_Appendix3_FinalSub_DAL18ACT(string regId, string path,string FormA1Filepath,string FormA2Filepath)
        {
            SqlConnection con = Connections2.GetConnection();
            DataTable dthistory = new DataTable();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Appendix_FinelSubmission_Update_18Act";
                cmd.Parameters.AddWithValue("@ProjectID", regId);
                cmd.Parameters.AddWithValue("@reqpath", path);
                cmd.Parameters.AddWithValue("@FormA1Filepath", FormA1Filepath);
                cmd.Parameters.AddWithValue("@FormA2Filepath", FormA2Filepath);

                //@FormA1Filepath varchar(max) = null,
                //@FormA2Filepath  varchar(max) = null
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

        #endregion




    }

}
