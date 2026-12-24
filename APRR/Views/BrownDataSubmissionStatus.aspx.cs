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
    public partial class BrownDataSubmissionStatus : System.Web.UI.Page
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

                    }


                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }
        [WebMethod]
        public static List<BrownDataSubStatus> GetBrownDataSubStatus()
        {
            List<BrownDataSubStatus> lst = new List<BrownDataSubStatus>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataTable dsBoard = new DataTable();
                dsBoard = obj.GetDailyBrownDataSubmissionStatus();

                if (dsBoard.Rows.Count > 0)
                {
                    BrownDataSubStatus lstparams = null;

                    foreach (DataRow row in dsBoard.Rows)
                    {
                        lstparams = new BrownDataSubStatus()
                        {
                            SNO = row["SNo"].ToString(),
                            ProjectName = row["Project_Name"].ToString(),
                            NameOFLAO = row["NameOFLAO"].ToString(),
                            NameOfLAUnit = row["Name_Of_LA_Unit"].ToString(),
                            LAOUserID = row["LAO_UserID"].ToString(),
                            PNBTAwarsdStageNumber = row["PN_BT_AwarsdStage_Number_OffLine"].ToString(),
                            PNBTAwarsdStageExtent = row["PN_BT_AwarsdStage_Extent_OffLIne"].ToString(),

                            AwardsAlreadyPassedNumber = row["Awards_AlreadyPassed_Number_OffLine"].ToString(),
                            AwardsAlreadyPassedExtent = row["Awards_AlreadyPassed_Extent_Offline"].ToString(),

                            LAProcessYetToBeInitiatedNumber = row["LAProcess_YetToBeInitiated_Number_Offline"].ToString(),
                            LAProcessYetToBeInitiatedExtent = row["LAProcess_YetToBeInitiated_Extent_OffLine"].ToString(),

                            BrownDataUploadedNumber = row["BrownDataUploaded_PN_BT_AwarsdStage_Number"].ToString(),
                            BrownDataUploadedExtent = row["BrownDataUploaded_PN_BT_AwarsdStage_Extent"].ToString(),

                            BrownDataUploadedNumber1 = row["Awards_AlreadyPassed_Number_BrwonDataUploaded"].ToString(),
                            BrownDataUploadedExtent2 = row["Awards_AlreadyPassed_Extent_BrwonDataUploaded"].ToString(),
                            BrownDataUploadedNumber3 = row["LAProcess_YetToBeInitiated_Number_BrwonDataUploaded"].ToString(),
                            BrownDataUploadedExtent4 = row["LAProcess_YetToBeInitiated_Extent_BrwonDataUploaded"].ToString()

                        };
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

    }
}