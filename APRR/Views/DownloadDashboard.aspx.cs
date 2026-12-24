using APRR.Utillities;
using BAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class DownloadDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {

                    if (Request.QueryString["?enc"] != "")
                    {
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string path = QStringEncDecrypt.Decrypt(encryptedqstring);

                        if (path.Contains("AadhaarNo"))
                        {
                            string AadhaarNo = "";
                            string[] QueryStringparameters = path.Split(new char[] { '&' });
                            if (QueryStringparameters != null)
                            {
                                AadhaarNo = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                            }
                            path = DownloadDashboardData(AadhaarNo);
                            if (File.Exists(path))
                            {
                                iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);
                            }
                        }

                    }
                }


                catch (Exception)
                {

                    throw;
                }
            }
        }
        public byte[] FileToByteArray(string fileName)
        {
            byte[] fileContent = null;
            System.IO.FileStream fs = new System.IO.FileStream(fileName, System.IO.FileMode.Open, System.IO.FileAccess.Read);
            System.IO.BinaryReader binaryReader = new System.IO.BinaryReader(fs);
            long byteLength = new System.IO.FileInfo(fileName).Length;
            fileContent = binaryReader.ReadBytes((Int32)byteLength);
            fs.Close();
            fs.Dispose();
            binaryReader.Close();
            return fileContent;
        }

        public string DownloadDashboardData(string AadhaarNo)
        {
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + AadhaarNo + ".pdf";

            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");

            bool result = false;
            string url = string.Empty;
            //if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + AadhaarNo +  "\\"))
            //{
            //    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + AadhaarNo +  "\\");
            //}
            if (File.Exists(fpath))
            {
                File.Delete(fpath);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/DownloadBenDashboard.aspx?AadhaarNo=" + AadhaarNo;

                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + AadhaarNo + "\\" + dt;
                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvert.ConvertHtmlToPdf(url, fpath);
                }
                catch (Exception ex)
                {
                    ex.Message.ToString();
                    result = false;
                }
            }
            return fpath;
        }
    }
}