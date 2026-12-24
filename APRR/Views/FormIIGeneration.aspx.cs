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
    public partial class FormIIGeneration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string ProjectID = string.Empty, Createdbyid = string.Empty, RequisitionNo = string.Empty, PNID = string.Empty, DDID = string.Empty;
            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
            string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
            if (QueryStringparameters != null)
            {

                ProjectID = QueryStringparameters[0].Split('=')[1];
                RequisitionNo = QueryStringparameters[1].Split('=')[1];
                PNID = QueryStringparameters[2].Split('=')[1];
                DDID = QueryStringparameters[3].Split('=')[1];
                getdata(portalUser.District_ID, ProjectID, RequisitionNo, PNID, DDID);
                //getdata("5", "CRR00048", "202212000073", "PN202212120095", "DD202212120020");
            }
            
        }
        public void getdata(string did, string ProjectID, string RequisitionNo, string PIN, string DDID)
        {
            try
            {

                // (@did varchar(5),@ProjectID varchar(50),@RequisitionNo varchar(50),@PIN varchar(50),@DDID varchar(50))  
                divdt.Visible = true;
                string strReportName = ""; strReportName = "FormIX";
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                ReportParameter[] parms = new ReportParameter[5];
                parms[0] = new ReportParameter("did", did);
                parms[1] = new ReportParameter("ProjectID", ProjectID);
                parms[2] = new ReportParameter("RequisitionNo", RequisitionNo);
                parms[3] = new ReportParameter("PIN", PIN);
                parms[4] = new ReportParameter("DDID", DDID);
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