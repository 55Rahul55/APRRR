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


namespace APRR.Views
{
    public partial class Profarma : System.Web.UI.Page
    {
        string RegistrationId = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {

            try
            {
                if (!IsPostBack)
                {
                    getdata("CRR00023");
                }

            }
            catch (Exception)
            {
               
                throw;
            }





        }

        public void getdata(string RegistrationId)
        {
            try
            {


                divdt.Visible = true;
                string strReportName = ""; strReportName = "profrma";
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                ReportParameter[] parms = new ReportParameter[1];
                parms[0] = new ReportParameter("Registration_id", RegistrationId);
                this.ReportViewer1.ServerReport.SetParameters(parms);
                this.ReportViewer1.ServerReport.Refresh();
                ReportViewer1.AsyncRendering = true;
                // h1report.InnerText = "OTS Patta Certificate";// + " Report";


            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}