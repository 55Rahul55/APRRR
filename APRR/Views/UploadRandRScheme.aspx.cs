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
    public partial class UploadRandRScheme : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static List<CLDashboardColumns> GetProjectWiseApproved_RRs()
        {
            List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                
                dsBoard = obj.GetRandRDetails();

                if (dsBoard.Tables[0].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[0].Rows)
                    {
                        CLDashboardColumns lstparams = new CLDashboardColumns();

                        lstparams.SNO = row["SNo"].ToString();                   
                        lstparams.ProjectName = row["ProjectName"].ToString();
                        lstparams.DistrictName = row["DistName"].ToString();
                        lstparams.MandalName = row["MandalName"].ToString();
                        lstparams.VillageName = row["HABITATION_NAME"].ToString();
                        lstparams.Subject = row["Subject"].ToString();
                        lstparams.URL = row["Upload_FilePath"].ToString();
                      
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