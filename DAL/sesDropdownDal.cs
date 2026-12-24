using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web;


namespace DAL
{
    public class sesDropdownDal
    {
        //Get_All_Table_Formats
        public DataSet GetAllTableFormats()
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
            DataSet dthistory = new DataSet();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_All_Table_Formats";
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

  


        public DataTable GetAbstractOfHabitationsSocialstatus()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Soc_Abstract_TableOne";
                //cmd.Parameters.AddWithValue("@SurveyID", RowId);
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

        public DataTable GetRRSchemeProforma()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_RRSchemeProforma";
                //cmd.Parameters.AddWithValue("@SurveyID", RowId);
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


        public DataTable GetFamilyDetailsforEdit(string HouseholdID)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "get_Ses_FamilyMember";
                cmd.Parameters.AddWithValue("@HHSID", HouseholdID);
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

        public DataTable GetPDFDetails(string PdfID)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_PDFdetails";
                cmd.Parameters.AddWithValue("@PDFID", PdfID);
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

        public DataTable updatePDFRROdetails(string pdfID, string memberID, string remarks, string userID)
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
                //@RowId  @columnID  @value @UserID 


                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Update_RRO_PDF_FamilyMember_Status";
                cmd.Parameters.AddWithValue("@PDFID", pdfID);
                cmd.Parameters.AddWithValue("@FamilyMemberId", memberID);
                cmd.Parameters.AddWithValue("@Remarks", remarks);
                cmd.Parameters.AddWithValue("@RROUserID", userID);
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

        public DataTable updatePDFRROApprovedetails(sesRROApproveParams objsesRROApproveParams)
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
                //@RowId  @columnID  @value @UserID 


                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Update_sespdfdetails";
                cmd.Parameters.AddWithValue("@HHSID", objsesRROApproveParams.HHSID);
                cmd.Parameters.AddWithValue("@PDFID", objsesRROApproveParams.PDFID);
                cmd.Parameters.AddWithValue("@AccountNo", objsesRROApproveParams.AccountNo);
                cmd.Parameters.AddWithValue("@Bank_Name", objsesRROApproveParams.Bank_Name);
                cmd.Parameters.AddWithValue("@BranchName", objsesRROApproveParams.BranchName);
                cmd.Parameters.AddWithValue("@IFSC_Code", objsesRROApproveParams.IFSC_Code);
                cmd.Parameters.AddWithValue("@PlotID", objsesRROApproveParams.PlotID);
                cmd.Parameters.AddWithValue("@ColonyName", objsesRROApproveParams.ColonyName);
                cmd.Parameters.AddWithValue("@East", objsesRROApproveParams.East);
                cmd.Parameters.AddWithValue("@West", objsesRROApproveParams.West);
                cmd.Parameters.AddWithValue("@South", objsesRROApproveParams.South);
                cmd.Parameters.AddWithValue("@North", objsesRROApproveParams.North);
                cmd.Parameters.AddWithValue("@PaymentOfCattleAndPrettyShops", objsesRROApproveParams.PaymentOfCattleAndPrettyShops);
                cmd.Parameters.AddWithValue("@OneTimeAssistanceAllowance", objsesRROApproveParams.OneTimeAssistanceAllowance);
                cmd.Parameters.AddWithValue("@TransportationAllowance", objsesRROApproveParams.TransportationAllowance);
                cmd.Parameters.AddWithValue("@OneTimeResettlementAllowance", objsesRROApproveParams.OneTimeResettlementAllowance);
                cmd.Parameters.AddWithValue("@ChoiceOfAnnuity", objsesRROApproveParams.ChoiceOfAnnuity);
                cmd.Parameters.AddWithValue("@SpecialProvisionForSCOrST", objsesRROApproveParams.SpecialProvisionForSCOrST);
                cmd.Parameters.AddWithValue("@PaymentToArtisansAndSmallTraders", objsesRROApproveParams.PaymentToArtisansAndSmallTraders);
                cmd.Parameters.AddWithValue("@Remarks", objsesRROApproveParams.Remarks);
                cmd.Parameters.AddWithValue("@Totalbenefits", objsesRROApproveParams.TotalBenefitAmount);
                cmd.Parameters.AddWithValue("@createdBy", objsesRROApproveParams.CreatedBy);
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

        //
        public DataTable GetTradeorBusinessMaster()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Trade_Business_Get";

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
        public DataTable GetTypeofDisabilityMaster()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "DisabilityMaster_Get";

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

        public DataTable Getskillsknownmaster()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_SkillsKnown_MStr_API";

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
        public DataTable GetColumnsIds()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Ses_SurveyTableColumns";
                //cmd.Parameters.AddWithValue("@SurveyID", RowId);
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

        public DataTable GetsesDataUpdatedTrack(string RowID, string ColumnID, string UserID)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Ses_Update_Track_Log";
                cmd.Parameters.AddWithValue("@ColumnID", ColumnID); // @ColumnID @UserID ,@Ses_SurveyID    
                cmd.Parameters.AddWithValue("@UserID", UserID);
                cmd.Parameters.AddWithValue("@Ses_SurveyID", RowID);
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

        public DataTable updateSESdetails(string RowID, string columnID, string value, string userID)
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
                //@RowId  @columnID  @value @UserID


                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "DynamicUpdate_Ses_SurveyData";
                cmd.Parameters.AddWithValue("@RowId", RowID);
                cmd.Parameters.AddWithValue("@columnID", columnID);
                cmd.Parameters.AddWithValue("@value", value);
                cmd.Parameters.AddWithValue("@UserID", userID);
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

        public DataTable UpdateCattleCount(string RowID, string CattleID, string CattleCount, string CreatedBy)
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
                // @Ses_survey_RowID ,@CattleID,@CattleCount,@CreatedBy 
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Update_SES_cattle_details";
                cmd.Parameters.AddWithValue("@Ses_survey_RowID", RowID);
                cmd.Parameters.AddWithValue("@CattleID", CattleID);
                cmd.Parameters.AddWithValue("@CattleCount", CattleCount);
                cmd.Parameters.AddWithValue("@CreatedBy", CreatedBy);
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


        public DataTable UpdateTreeCount(string RowID, string TreeID, string TreeCount, string CreatedBy)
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
                //@Ses_survey_RowID , @TreeID, @TreeCount, @CreatedBy
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Update_SES_Tree_details";
                cmd.Parameters.AddWithValue("@Ses_survey_RowID", RowID);
                cmd.Parameters.AddWithValue("@TreeID", TreeID);
                cmd.Parameters.AddWithValue("@TreeCount", TreeCount);
                cmd.Parameters.AddWithValue("@CreatedBy", CreatedBy);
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



        public DataTable UpdatePSConfirmation(string RowID, string HHSID, string Remarks)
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
                //@RowID int,
                //@HHSID varchar(100),
                //@Remarks varchar(max)
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Update_PAconfirmation";
                cmd.Parameters.AddWithValue("@RowID", RowID);
                cmd.Parameters.AddWithValue("@HHSID", HHSID);
                cmd.Parameters.AddWithValue("@Remarks", Remarks);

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


        #region sesBasicDetails


        public DataTable RejectBeneficiary(string HHSID, string RowID, string flag, string CreatedBy)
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
                // @Ses_survey_RowID ,@CattleID,@CattleCount,@CreatedBy 
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Ses_Beneficiary_Rejection";
                cmd.Parameters.AddWithValue("@HHSID", HHSID);
                cmd.Parameters.AddWithValue("@ROWID", RowID);
                cmd.Parameters.AddWithValue("@Flag", flag);
                cmd.Parameters.AddWithValue("@Creadteby", CreatedBy);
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



        public DataTable GetOccupations()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Occupation_Master";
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

        public DataTable GetRelations()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Relation_Master";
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


        public DataTable GetEducationQualifications()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Education_Qualification_Master";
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


        public DataTable GetCaste()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Caste_Master";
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


        public DataTable GetBanks()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Banks_Master";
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


        public DataTable GetSubcastes(string castId)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_subcaste_Master";
                cmd.Parameters.AddWithValue("@casteid", castId);//@casteid     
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

        public DataTable Get_Familydetails(string RowId)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Ses_HouseHoldfamilymemberdetails";
                cmd.Parameters.AddWithValue("@SurveyID", RowId);//      Get_Ses_HouseHoldfamilymemberdetails '775'   @SurveyID 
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





        #endregion

        public DataTable FamilyDetails_Insert()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "";
                //cmd.Parameters.AddWithValue("@SurveyID", RowId);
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

        #region HouselevelDetails
        public DataTable GetCattleDetails(string rowid)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "GET_Ses_Cattle_Details";
                cmd.Parameters.AddWithValue("@Ses_survey_RowID", rowid);//@Ses_survey_RowID INT   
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

        public DataTable GetTreesDetails(string rowid)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "GET_Ses_tree_Details";
                cmd.Parameters.AddWithValue("@Ses_survey_RowID", rowid);//@Ses_survey_RowID INT   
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

        public DataTable GetTreesDetails()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Tree_List_Master";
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
        public DataTable GetHouseconstructionType()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_House_type_Master";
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

        public DataTable GetOptionTypes()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_OptionTypeMaster";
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

        public DataTable GetEntitlement_Master()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Entitlement_Master";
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
        public DataTable GetAnnuityTypeMaster()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_AnnuityTypesMaster";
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

        public DataTable getPdfids(string HHSID)
        {
            //Get_PDFIdsbyHHSID(@HHSID nvarchar(50))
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_PDFIdsbyHHSID";
                cmd.Parameters.AddWithValue("@HHSID", HHSID);//@Ses_survey_RowID INT   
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

        #endregion

        #region SesAdminData

        public DataSet Get_DynamicSesData(string percentagevalue)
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
            DataSet dthistory = new DataSet();
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "DynamicUpdateSesData";
                cmd.Parameters.AddWithValue("@percentagevalue", percentagevalue);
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
        public DataTable Get_RRComponent()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_R_R_Component_Table3";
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



        public int Insert_RRComponent(RRTable3_Params obj)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_R_R_Project_Component_Table3";
                cmd.Parameters.AddWithValue("@RRComponentID", obj.RRComponentID);
                cmd.Parameters.AddWithValue("@RRcomponentDes", obj.RRcomponentDes);
                cmd.Parameters.AddWithValue("@Area", obj.Area);
                cmd.Parameters.AddWithValue("@CreatedBy", DBNull.Value);
                cmd.Connection = con;
                int res = cmd.ExecuteNonQuery();
                return res;
                // SqlDataAdapter da = new SqlDataAdapter(cmd);
                //da.Fill(dthistory);
                //return dthistory;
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
        public int Insert_Remarks(Remarks_Params obj)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_Remarks";
                cmd.Parameters.AddWithValue("@Remarks", obj.Remarks);
                cmd.Parameters.AddWithValue("@OfficerName", obj.OfficerName);
                cmd.Parameters.AddWithValue("@OfficerDesignation", obj.OfficerDesignation);
                cmd.Parameters.AddWithValue("@CreatedDate", "");
                cmd.Parameters.AddWithValue("@CreatedBy", obj.CreatedBy);
                cmd.Connection = con;
                int res = cmd.ExecuteNonQuery();
                return res;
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
        public DataTable Get_Remarks()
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_Remarks";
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
        public DataTable Insert_ColonyDetails(ColonyParams obj)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_Colony_details";
                //  RowID	ColonyID	ColonyName	DistrictID	MandalID	VillageID	ColonyExtent
                //Latitude	Longitude	NoofPlotsintheColony	ExecutingAgency	EstimatedBenCount	
                // CreatedBy	CreatedDate	Is_Active	UpdatedBy	UpdatedDate


                cmd.Parameters.AddWithValue("@ColonyID", obj.ColonyId);
                cmd.Parameters.AddWithValue("@colonyName", obj.ColonyName);
                cmd.Parameters.AddWithValue("@estimatedbenefcount", obj.Estimatedbenf);
                cmd.Parameters.AddWithValue("@DistrictID", obj.DistrictID);
                cmd.Parameters.AddWithValue("@MandalID", obj.MandalID);
                cmd.Parameters.AddWithValue("@VillageID", obj.VillageID);
                cmd.Parameters.AddWithValue("@ColonyExtent", obj.ColonyExtent);
                cmd.Parameters.AddWithValue("@Latitude", obj.Latitude);
                cmd.Parameters.AddWithValue("@Longitude", obj.Longitude);
                cmd.Parameters.AddWithValue("@NoofPlotsintheColony", obj.NoofPlotsintheColony);
                cmd.Parameters.AddWithValue("@ExecutingAgency", obj.ExecutingAgency);
                cmd.Parameters.AddWithValue("@createdby", obj.CreatedBy);
                //cmd.Parameters.AddWithValue("@Cost", obj.Cost);
                //cmd.Parameters.AddWithValue("@Remarks", obj.Remarks); //Cost Remarks

                cmd.Connection = con;
                //int res = cmd.ExecuteNonQuery();
                //return res;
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
        public DataTable InsertCostEstimatesT3T4(costparams objparams)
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
                //@ColonyId varchar(100),
                //@type Colony_CostEstimatesT3T4_Type Readonly,
                //@CreatedBy varchar(50)
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Colony_CostEstimatesT3T4_Insert";
                cmd.Parameters.AddWithValue("@ColonyId", objparams.ColID);
                cmd.Parameters.AddWithValue("@type", objparams.Colony_CostEstimatesT3T4_Type);//@type
                cmd.Parameters.AddWithValue("@CreatedBy", objparams.CreatedBy);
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
        public DataTable Get_Seqnum(string tablename)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "GET_SEQUENCE_NUMBER";
                cmd.Parameters.AddWithValue("@TABLE_NAME", tablename);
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
        public DataTable Get_ColonyDetails(string CreatedBy)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_UserWiseColonyDetails";
                cmd.Parameters.AddWithValue("@CreatedBy", CreatedBy);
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
        public DataTable Get_ColonyAminities(string ColnyId)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Colony_CostEstimatesT3T4_Get";
                cmd.Parameters.AddWithValue("@ColonyID", ColnyId);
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
        public int Delete_ColonyDetails(string ColonyID, string UserID)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Inactive_Ses_colony";
                cmd.Parameters.AddWithValue("@ColonyID", ColonyID);
                cmd.Parameters.AddWithValue("@UserID", UserID);
                cmd.Connection = con;
                int res = cmd.ExecuteNonQuery();
                return res;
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
        public int Delete_ColonyAminities(string ColonyID)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Colony_CostEstimatesT3T4_Delete";
                cmd.Parameters.AddWithValue("@ColonyID", ColonyID);
                //cmd.Parameters.AddWithValue("@UserID", UserID);
                cmd.Connection = con;
                int res = cmd.ExecuteNonQuery();
                return res;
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
        public DataTable Get_HHSWiseData(string HouseId)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_HHSWiseData";
                cmd.Parameters.AddWithValue("@HHSID", HouseId);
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

        public DataTable Get_PDFfamilies(string HouseId, string Flag)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 700;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_SES_PDF_Data";
                cmd.Parameters.AddWithValue("@HHSID", HouseId);
                cmd.Parameters.AddWithValue("@Flag", Flag);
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

        public DataTable Get_PDFDDData(string HouseId)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_SES_PDFDetails";
                cmd.Parameters.AddWithValue("@HSSID", HouseId);// @HSSID nvarchar(140)  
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
        public DataTable Get_PDFWisefamilydetails(string PDFID)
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
                cmd.CommandTimeout = 600;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_PdfFamilydetailsbyPDFID";
                cmd.Parameters.AddWithValue("@PDFID", PDFID);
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
        public DataTable Update_RRO_PDF_Family_Status(string HHSID, string PDFID, string Flag, string Remarks, string Createdby)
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

                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Update_RRO_PDF_Family_Status";
                cmd.Parameters.AddWithValue("@HHSID", HHSID);
                cmd.Parameters.AddWithValue("@PDFID", PDFID);
                cmd.Parameters.AddWithValue("@Flag", Flag);
                cmd.Parameters.AddWithValue("@Remarks", Remarks);//@Createdby
                cmd.Parameters.AddWithValue("@Createdby", Createdby);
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
        public DataTable Update_MRO_PDF_Family_Status(string HHSID, string PDFID, string Flag, string Remarks, string CreatedBy)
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

                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Update_MRO_PDF_Family_Status";
                cmd.Parameters.AddWithValue("@HHSID", HHSID);
                cmd.Parameters.AddWithValue("@PDFID", PDFID);
                cmd.Parameters.AddWithValue("@Flag", Flag);
                cmd.Parameters.AddWithValue("@Remarks", Remarks); //@CreatedBy
                cmd.Parameters.AddWithValue("@CreatedBy", CreatedBy);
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

        public DataTable Update_MRO_PDF_Family_Relations(string HHSID, string PDFID, string RowID, string RelationID)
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

                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Update_MRO_PDF_Family_Relations";
                //@HHSID nvarchar(50), @PDFID nvarchar(50), @RowID nvarchar(50), @RelationID
                cmd.Parameters.AddWithValue("@HHSID", HHSID);
                cmd.Parameters.AddWithValue("@PDFID", PDFID);
                cmd.Parameters.AddWithValue("@RowID", RowID);
                cmd.Parameters.AddWithValue("@RelationID", RelationID);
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


        public DataTable InsertDetails(Saveparams objparams)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "HHSFamilyPAFPDFConformation";
                cmd.Parameters.AddWithValue("@flag", objparams.flag);
                cmd.Parameters.AddWithValue("@HHSID", objparams.HHSID);
                cmd.Parameters.AddWithValue("@Type", objparams.SES_PDFDetails_Type);
                cmd.Parameters.AddWithValue("@CreatedBy", objparams.CreatedBy);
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

        public DataTable Get_SesPdfdetails(string HSSID)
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Get_SES_PDFDetails";
                cmd.Parameters.AddWithValue("@HSSID", HSSID);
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
        #endregion


        public DataTable SesSurveyDetails_Insert(SesSurveyDetails_Params obj)
        {
            //  int res=0 ;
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
                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_ses_surveyData";
                cmd.Parameters.AddWithValue("@MANDAL_NAME", DBNull.Value);
                cmd.Parameters.AddWithValue("@SACHIVALAYAM_NAME", DBNull.Value);
                cmd.Parameters.AddWithValue("@SACHIVALAYAM_CODE", DBNull.Value);
                cmd.Parameters.AddWithValue("@HABITATION_NAME", DBNull.Value);
                cmd.Parameters.AddWithValue("@HOUSEHOLD_ID", DBNull.Value);
                cmd.Parameters.AddWithValue("@Name", obj.Name);
                cmd.Parameters.AddWithValue("@DATE_OF_BIRTH", obj.DATE_OF_BIRTH);
                cmd.Parameters.AddWithValue("@GENDER", obj.GENDER);
                cmd.Parameters.AddWithValue("@CASTEID", obj.CASTE);
                cmd.Parameters.AddWithValue("@SUB_CASTEID", obj.SUB_CASTE);
                cmd.Parameters.AddWithValue("@AADHAR", obj.AADHAR);
                cmd.Parameters.AddWithValue("@RATION_CARD", obj.Ration_Card);
                cmd.Parameters.AddWithValue("@OCCUPATIONID", obj.OCCUPATION);
                cmd.Parameters.AddWithValue("@IS_DISABLED_PERSON", obj.Is_Disabled_Person);
                cmd.Parameters.AddWithValue("@RELATIONID", obj.RELATION);
                cmd.Parameters.AddWithValue("@EDUCATION_QUALIFICATIONID", obj.EDUCATION_QUALIFICATION);
                cmd.Parameters.AddWithValue("@PHONE_NUMBER", obj.PHONE_NUMBER);
                cmd.Parameters.AddWithValue("@IS_BANK_DETAILS_AVAILABLE", obj.IS_BANK_DETAILS_AVAILABLE);
                //IS_BANK_DETAILS_AVAILABLE
                cmd.Parameters.AddWithValue("@NAME_OF_BANK", obj.NAME_OF_BANK);
                cmd.Parameters.AddWithValue("@NAME_OF_BANK_BRANCH", obj.NAME_OF_BANK_BRANCH);
                cmd.Parameters.AddWithValue("@BANK_ACCOUNT", obj.BANK_ACCOUNT);
                cmd.Parameters.AddWithValue("@IFSC", obj.IFSC);
                cmd.Parameters.AddWithValue("@FATHER_NAME", obj.FATHER_NAME);
                cmd.Parameters.AddWithValue("@MOTHER_NAME", obj.MOTHER_NAME);
                cmd.Parameters.AddWithValue("@MARRIED_STATUS", obj.MARRIED_STATUS);
                cmd.Parameters.AddWithValue("@IS_MARRIAGE_CERT_AVAILABLE", obj.IS_MARRIAGE_CERT_AVAILABLE);
                //IS_MARRIAGE_CERT_AVAILABLE21
                cmd.Parameters.AddWithValue("@FAMILY_REMARKS", DBNull.Value);
                cmd.Parameters.AddWithValue("@SKILLS_REQUIRED", DBNull.Value);
                cmd.Parameters.AddWithValue("@SKILLS_KNOWN", DBNull.Value);
                cmd.Parameters.AddWithValue("@TRIBAL_TYPE", DBNull.Value);
                cmd.Parameters.AddWithValue("@TRIBAL_OPTION", DBNull.Value);
                cmd.Parameters.AddWithValue("@PREFERTO_MANDAL", DBNull.Value);
                cmd.Parameters.AddWithValue("@PREFERTO_HABITATIONS", DBNull.Value);
                cmd.Parameters.AddWithValue("@PREFERTO_COLONY", DBNull.Value);
                cmd.Parameters.AddWithValue("@PANCHAYAT_REMARKS", DBNull.Value);
                cmd.Parameters.AddWithValue("@PANCHAYAT_DR_NO", obj.panchayat_dr_no);
                cmd.Parameters.AddWithValue("@HOUSE_TAX_ASSESSMENT_NO", obj.house_tax_assessment_no);
                cmd.Parameters.AddWithValue("@ELECTRICITY_CONSUMER_NO", obj.electricity_consumer_no);
                cmd.Parameters.AddWithValue("@HOUSE_CONDITION", obj.house_condition);
                cmd.Parameters.AddWithValue("@CATTLSEHED", obj.cattleshed);
                cmd.Parameters.AddWithValue("@ANNUAL_INCOME_FAMILY", obj.annual_income_family);
                cmd.Parameters.AddWithValue("@CATTLE_LIST_ARRY", DBNull.Value);
                cmd.Parameters.AddWithValue("@KITCHEN_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@TOILETS_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@TREES_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@HOUSE_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@PETTY_KIRANA_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@CATTLESHED_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@ANYOTHER_ASSETS_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@HOUSE_TAX_ASSESSMENT_NOFILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@ELECTRICITY_CONSUMER_NOFILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@HOUSE_TAX_ASSESSMENT_NOSTATUS2", DBNull.Value);
                cmd.Parameters.AddWithValue("@HOUSE_TAX_ASSESSMENT_NOSTATUS3", DBNull.Value);
                cmd.Parameters.AddWithValue("@HOUSE_TAX_ASSESSMENT_NOSTATUS4", DBNull.Value);
                cmd.Parameters.AddWithValue("@AADHAR_IMAGE", DBNull.Value);
                cmd.Parameters.AddWithValue("@MARRIAGE_CERTIFICATEIMG", DBNull.Value);
                cmd.Parameters.AddWithValue("@PASSPORT_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@VOTERID_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@DRIVINGLICENCE_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@SCHOOL_TC_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@SCHOOL_MARKLIST", DBNull.Value);
                cmd.Parameters.AddWithValue("@PERSON_DESIBLITY_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@PANCARD_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@CASTE_CERTIFICATE", DBNull.Value);
                cmd.Parameters.AddWithValue("@RATION_CARD_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@DIVORCE_CERTIFICATE", DBNull.Value);
                cmd.Parameters.AddWithValue("@BANK_DETAILS_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@OTHER_STUDY_CERTIFICATE_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@DEATH_CERTIFICATE", DBNull.Value);
                cmd.Parameters.AddWithValue("@BACK_RATION_CARD_FILE", DBNull.Value);
                cmd.Parameters.AddWithValue("@CREATED_DATE", DBNull.Value);
                cmd.Parameters.AddWithValue("@CREATED_BY", DBNull.Value);
                cmd.Parameters.AddWithValue("@UPDATED_DATE", DBNull.Value);
                cmd.Parameters.AddWithValue("@UPDATED_BY", DBNull.Value);
                cmd.Parameters.AddWithValue("@ISACTIVE", DBNull.Value);
                cmd.Parameters.AddWithValue("@IS_PDF_PAF", DBNull.Value);
                cmd.Parameters.AddWithValue("@IS_PS_CONFIRM", DBNull.Value);
                cmd.Parameters.AddWithValue("@PS_CONFIRMED_DATE", DBNull.Value);
                cmd.Parameters.AddWithValue("@PS_USER_ID", DBNull.Value);
                cmd.Parameters.AddWithValue("@IS_MRO_CONFIRM", DBNull.Value);
                cmd.Parameters.AddWithValue("@MRO_CONFIRMED_DATE", DBNull.Value);
                cmd.Parameters.AddWithValue("@MRO_USERID", DBNull.Value);
                cmd.Parameters.AddWithValue("@IS_RRO_CONFIRM", DBNull.Value);
                cmd.Parameters.AddWithValue("@RRO_CONFIRMED_DATE", DBNull.Value);
                cmd.Parameters.AddWithValue("@RRO_USER_ID", DBNull.Value);
                cmd.Parameters.AddWithValue("@IS_VOTERCARD_AVAILABLE", obj.Is_VoterCardAvailable);
                cmd.Parameters.AddWithValue("@IS_DRIVING_LICENSE_AVAILABLE", obj.Is_Driving_license_Available);
                cmd.Parameters.AddWithValue("@IS_SCHOOL_TC_AVAILABLE", obj.Is_School_TC_Available);
                cmd.Parameters.AddWithValue("@IS_ANYOTHER_STUDYCERTIFICATE_AVAILABLE", obj.IsAnyOther_StudyCertificate_Available);
                cmd.Parameters.AddWithValue("@IS_MARKS_LIST_AVAILABLE", obj.Is_Marks_list_Available);
                cmd.Parameters.AddWithValue("@IS_PAN_AVAILABLE", obj.Is_Pan_Available);
                cmd.Parameters.AddWithValue("@IS_PASSPORT_AVAILABLE", obj.Is_Passport_Available);
                cmd.Parameters.AddWithValue("@IS_PRETTY_KIRANA_SHOP_AVAILABLE", obj.Is_Pretty_Kirana_Shop_Available);
                cmd.Parameters.AddWithValue("@IS_TOILET_AVAILABLE", obj.Is_Toilet_Available);
                cmd.Parameters.AddWithValue("@IS_KITCHEN_AVAILABLE", obj.Is_Kitchen_Available);
                cmd.Parameters.AddWithValue("@IS_TREES_AVAILABLE", obj.Is_Trees_Available);
                cmd.Parameters.AddWithValue("@ANY_OTHER_ASSETS", obj.Any_Other_Assets);
                cmd.Connection = con;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dthistory);
                // res = cmd.ExecuteNonQuery();

                return dthistory;
            }

            catch (SqlException sqx)
            {
                throw sqx;
                //sqx.Message.ToString();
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
            //   return res;

        }

        public int Insert_OldAminities(ParamsOLD objparams)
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

                SqlCommand cmd = new SqlCommand();
                cmd.CommandTimeout = 300;
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Insert_OldAminitiesSave";  //@Component_Name,@Description,@Area,@Cost,@Remarks
                cmd.Parameters.AddWithValue("@Component_Name", objparams.ComponentName);
                cmd.Parameters.AddWithValue("@Description", objparams.Description);
                cmd.Parameters.AddWithValue("@Area", objparams.Area);
                cmd.Parameters.AddWithValue("@Cost", objparams.Cost);
                cmd.Parameters.AddWithValue("@Remarks", objparams.Remarks);
                cmd.Connection = con;
                //SqlDataAdapter da = new SqlDataAdapter(cmd);
                //da.Fill(dthistory);
                //return dthistory;
                int res = cmd.ExecuteNonQuery();
                return res;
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

    }

    public class RRTable3_Params
    {

        public string RRComponentID { get; set; }
        public string RRcomponentDes { get; set; }
        public string Area { get; set; }
        public string CreatedBy { get; set; }
    }
    public class Remarks_Params
    {

        public string Remarks { get; set; }
        public string OfficerName { get; set; }
        public string OfficerDesignation { get; set; }
        public string createddate { get; set; }
        public string CreatedBy { get; set; }
    }
    public class ColonyParams
    {

        public string ColonyId { get; set; }
        public string ColonyName { get; set; }
        public string Estimatedbenf { get; set; }
        public string CreatedBy { get; set; }

        public string DistrictID { get; set; }

        public string MandalID { get; set; }
        public string VillageID { get; set; }
        public decimal ColonyExtent { get; set; }
        public string Latitude { get; set; }
        public string Longitude { get; set; }
        public int NoofPlotsintheColony { get; set; }
        public string ExecutingAgency { get; set; }
        //public decimal Cost { get; set; }
        //public string Remarks { get; set; }



    }

    public class ParamsOLD
    {
        public string ComponentName { get; set; }

        public string Description { get; set; }
        public string Area { get; set; }
        public string Cost { get; set; }
        public string Remarks { get; set; }

    }
    public class costparams
    {
        public string ColID { get; set; }

        public DataTable Colony_CostEstimatesT3T4_Type { get; set; }
        public string CreatedBy { get; set; }
    }
    public class Saveparams
    {
        public string flag { get; set; }
        public string HHSID { get; set; }
        public DataTable SES_PDFDetails_Type { get; set; }
        public string CreatedBy { get; set; }
    }
    public class SesSurveyDetails_Params
    {
        //@MANDAL_NAME,  SACHIVALAYAM_NAME, /@SACHIVALAYAM_CODE, @HABITATION_NAME,  @HOSEHOLD_ID, @Name,//@DATE_OF_BIRTH, //@GENDER,//@CASTE, //@SUB_CASTE,    
        //@AADHAR,//@Ration_Card,//@OCCUPATION,//@Is_Disabled_Person,//@RELATION ,//@EDUCATION_QUALIFICATION ,//@PHONE_NUMBER ,//@NAME_OF_BANK,//@NAME_OF_BANK_BRANCH,    
        //@BANK_ACCOUNT //@IFSC ,//@FATHER_NAME,//@MOTHER_NAME, /@MARRIED_STATUS,/@FAMILY_REMARKS, /@skillsrequired,            
        //@skillsknown, /@tribal_type,@tribal_option,@preferto_mandal, @preferto_habitations, @preferto_colony @panchayat_remarks @panchayat_dr_no @house_tax_assessment_no ,    
        //@electricity_consumer_no @house_condition @cattleshed @annual_income_family @cattle_list_arry @kitchen_file,@toilets_file,  @trees_file,  @house_file,    
        //@petty_kirana_file,@cattleshed_file, @anyotherassets_file,@house_tax_assessment_nofile, @electricity_consumer_nofile,/@house_tax_assessment_nostatus2,    
        //@house_tax_assessment_nostatus3,@house_tax_assessment_nostatus4, @aadharimage,    @marriagecirtificateimg ,@passportfile,@voteridfile ,            
        //@drivinglicencefile, @schooltcfile,@school_marklist, @persondesibilityfile, @pancardfile, @caste_certificate @ration_card_file @divorce_certificate ,    
        //@bank_details_file @other_study_cirtificate_file,@death_certificate, @back_ration_card_file @createddate @createdBY, @Updateddate,UpdatedBY, 
        //@ISACTIVE @IS_pdf_Paf @IS_PS_Confirm @PS_Confirmed_Date,@PS_UserID, @IS_MRO_Confirm ,@MRO_Confirmed_Date, @MRO_UserID , @IS_RRO_Confirm,@RRO_Confirmed_Date ,    
        //@RRO_UserID @Is_VoterCardAvailable @Is_Driving_license_Available @Is_School_TC_Available,@IsAnyOther_StudyCertificate_Available,    
        //@Is_Marks_list_Available ,@Is_Pan_Available @Is_Passport_Available @Is_Pretty_Kirana_Shop_Available@Is_Toilet_Available @Is_Kitchen_Available ,    
        //@Is_Trees_Available  @Any_Other_Assets

        public string MANDAL_NAME { get; set; }
        public string SACHIVALAYAM_NAME { get; set; }
        public string SACHIVALAYAM_CODE { get; set; }
        public string HABITATION_NAME { get; set; }
        public string HOSEHOLD_ID { get; set; }
        public string Name { get; set; }
        public string DATE_OF_BIRTH { get; set; }
        public string GENDER { get; set; }
        public string CASTE { get; set; }
        public string SUB_CASTE { get; set; }
        public string AADHAR { get; set; }
        public string Ration_Card { get; set; }
        public string OCCUPATION { get; set; }
        public string Is_Disabled_Person { get; set; }
        public string RELATION { get; set; }
        public string EDUCATION_QUALIFICATION { get; set; }
        public string PHONE_NUMBER { get; set; }
        public string NAME_OF_BANK { get; set; }
        public string NAME_OF_BANK_BRANCH { get; set; }
        public string BANK_ACCOUNT { get; set; }
        public string IFSC { get; set; }
        public string FATHER_NAME { get; set; }
        public string MOTHER_NAME { get; set; }
        public string MARRIED_STATUS { get; set; }
        public string FAMILY_REMARKS { get; set; }
        public string skillsrequired { get; set; }
        public string skillsknown { get; set; }
        public string tribal_type { get; set; }
        public string tribal_option { get; set; }
        public string preferto_mandal { get; set; }
        public string preferto_habitations { get; set; }
        public string preferto_colony { get; set; }
        public string panchayat_remarks { get; set; }
        public string panchayat_dr_no { get; set; }
        public string house_tax_assessment_no { get; set; }
        public string electricity_consumer_no { get; set; }
        public string house_condition { get; set; }
        public string cattleshed { get; set; }
        public string annual_income_family { get; set; }
        public string cattle_list_arry { get; set; }
        public string kitchen_file { get; set; }
        public string toilets_file { get; set; }
        public string trees_file { get; set; }
        public string house_file { get; set; }
        public string petty_kirana_file { get; set; }
        public string cattleshed_file { get; set; }
        public string anyotherassets_file { get; set; }
        public string house_tax_assessment_nofile { get; set; }
        public string electricity_consumer_nofile { get; set; }
        public string house_tax_assessment_nostatus2 { get; set; }
        public string house_tax_assessment_nostatus3 { get; set; }
        public string house_tax_assessment_nostatus4 { get; set; }
        public string aadharimage { get; set; }
        public string marriagecirtificateimg { get; set; }
        public string passportfile { get; set; }
        public string voteridfile { get; set; }
        public string drivinglicencefile { get; set; }
        public string schooltcfile { get; set; }
        public string school_marklist { get; set; }
        public string persondesibilityfile { get; set; }
        public string pancardfile { get; set; }
        public string caste_certificate { get; set; }
        public string ration_card_file { get; set; }
        public string divorce_certificate { get; set; }
        public string bank_details_file { get; set; }
        public string other_study_cirtificate_file { get; set; }
        public string death_certificate { get; set; }
        public string back_ration_card_file { get; set; }
        public string createddate { get; set; }
        public string createdBY { get; set; }
        public string Updateddate { get; set; }
        public string UpdatedBY { get; set; }
        public string ISACTIVE { get; set; }
        public string IS_pdf_Paf { get; set; }
        public string IS_PS_Confirm { get; set; }
        public string PS_Confirmed_Date { get; set; }
        public string PS_UserID { get; set; }
        public string IS_MRO_Confirm { get; set; }
        public string MRO_Confirmed_Date { get; set; }
        public string MRO_UserID { get; set; }
        public string IS_RRO_Confirm { get; set; }
        public string RRO_Confirmed_Date { get; set; }
        public string RRO_UserID { get; set; }
        public string Is_VoterCardAvailable { get; set; }
        public string Is_Driving_license_Available { get; set; }
        public string Is_School_TC_Available { get; set; }
        public string IsAnyOther_StudyCertificate_Available { get; set; }
        public string Is_Marks_list_Available { get; set; }
        public string Is_Pan_Available { get; set; }
        public string Is_Passport_Available { get; set; }
        public string Is_Pretty_Kirana_Shop_Available { get; set; }
        public string Is_Toilet_Available { get; set; }
        public string Is_Kitchen_Available { get; set; }
        public string Is_Trees_Available { get; set; }
        public string Any_Other_Assets { get; set; }
        public string IS_MARRIAGE_CERT_AVAILABLE { get; set; }
        public string IS_BANK_DETAILS_AVAILABLE { get; set; }
    }


    public class sessurveydetailsparamsList
    {
        public List<sessurveydetailsparams> objsurveyparams { get; set; }
    }

    public class sessurveydetailsparams
    {

        public string ColumnID { get; set; }
        public string Value { get; set; }



    }


    public class sesdetailsUpdateTrackparams
    {

        public string ColumnID { get; set; }



    }

    public class CattleCountParams
    {
        public string CattleID { get; set; }
        public string CattleCount { get; set; }

    }


    public class TreeCountParams
    {
        public string TreeID { get; set; }
        public string TreeCount { get; set; }

    }

    public class sesRROApproveParams
    {
        public string HHSID { get; set; }
        public string PDFID { get; set; }
        public string AccountNo { get; set; }
        public string Bank_Name { get; set; }
        public string BranchName { get; set; }
        public string IFSC_Code { get; set; }
        public string PlotID { get; set; }
        public string ColonyName { get; set; }
        public string East { get; set; }
        public string West { get; set; }
        public string North { get; set; }
        public string South { get; set; }
        public string PaymentOfCattleAndPrettyShops { get; set; }
        public string OneTimeAssistanceAllowance { get; set; }
        public string TransportationAllowance { get; set; }
        public string OneTimeResettlementAllowance { get; set; }
        public string ChoiceOfAnnuity { get; set; }
        public string SpecialProvisionForSCOrST { get; set; }
        public string PaymentToArtisansAndSmallTraders { get; set; }
        public string TotalBenefitAmount { get; set; }
        public string Remarks { get; set; }
        public string CreatedBy { get; set; }
    }

}
