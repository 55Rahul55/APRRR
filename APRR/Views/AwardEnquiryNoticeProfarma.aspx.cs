using System;
using System.Linq;
using System.Web.UI.WebControls;
using BAL;
using DAL;
using System.Data;
using APRR.Utillities;
using Microsoft.Reporting.WebForms;
using System.Web.UI;
using System.IO;
using System.Configuration;
using System.Web;

namespace APRR.Views
{
    public partial class AwardEnquiryNoticeProfarma : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            try
            {
                if (!IsPostBack)
                {
                    #region Code
                    string ProjectID = string.Empty;
                    string RegNo = string.Empty;
                    string Pnid = string.Empty;
                    string DDID = string.Empty;
                    string SurveyNo = string.Empty;
                    string LandType = string.Empty;

                    string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                    string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                    if (QueryStringparameters != null)
                    {

                        ProjectID = QueryStringparameters[0].Split('=')[1];
                        RegNo = QueryStringparameters[1].Split('=')[1];
                        Pnid = QueryStringparameters[2].Split('=')[1];
                        DDID = QueryStringparameters[3].Split('=')[1];
                        SurveyNo = QueryStringparameters[4].Split('=')[1];
                        LandType = QueryStringparameters[5].Split('=')[1];

                        // getdata('CRR00099','202301000075','PN202301300116');
                        getdata(ProjectID, RegNo, Pnid, DDID, SurveyNo, LandType);
                    }
                    #endregion
                }

            }
            catch (Exception)
            {

                throw;
            }



        }
        public void getdata(string ProjectID, string RegNo, string Pnid,string DDID, string SurveyNo, string LandType)
        {
            try
            {
                divdt.Visible = true;
                string strReportName = ""; strReportName = "AwardEnqy";
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                ReportParameter[] parms = new ReportParameter[6];
                parms[0] = new ReportParameter("ProjectID", ProjectID);
                parms[1] = new ReportParameter("RegNo", RegNo);
                parms[2] = new ReportParameter("Pnid", Pnid);
                parms[3] = new ReportParameter("DDID", DDID);
                parms[4] = new ReportParameter("Land_Parcel_SurveyNo", SurveyNo);
                parms[5] = new ReportParameter("LandType", LandType);

                this.ReportViewer1.ServerReport.SetParameters(parms);
                this.ReportViewer1.ServerReport.Refresh();
                ReportViewer1.AsyncRendering = false;
                // h1report.InnerText = "Test Report";// + " Report";


            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}
