using APRR.Utillities;
using BAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class TrackGrievanceDocument : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["?enc"] != "")
            {
                string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                string path = QStringEncDecrypt.Decrypt(encryptedqstring);
                iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);

                //if (path.Contains("col"))
                //{
                //    string[] QueryStringparameters = path.Split(new char[] { '&' });

                //    if (QueryStringparameters != null)
                //    {
                //        path = QueryStringparameters[0].Split('=')[1].ToString().Trim();

                //    }

                //    if (path != "")
                //    {
                //        if (File.Exists(path))
                //        {
                //            iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);
                //        }
                //    }


                //}
                //else if (path.Contains("CRR"))
                //{
                //    string tid = "";
                //    string[] QueryStringparameters = path.Split(new char[] { '&' });
                //    if (QueryStringparameters != null)
                //    {
                //        tid = QueryStringparameters[0].Split('=')[1].ToString().Trim();

                //    }
                //    path = GeneratePdfs(tid);
                //    if (File.Exists(path))
                //    {
                //        iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);
                //    }
                //}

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
            //string[] stringParts = fileName.Split(new char[] { '.' });
            //string strType = stringParts[1];
            //Response.Clear();
            //Response.ClearContent();
            //Response.ClearHeaders();
            //Response.AddHeader("content-disposition", "attachment; filename=test.pdf");
            ////Set the content type as file extension type  
            //Response.ContentType = strType;
            ////Write the file content  
            //this.Response.BinaryWrite(fileContent);
            //this.Response.End();

            //string base64String = Convert.ToBase64String(fileContent, 0, fileContent.Length);
            //var pdfUrl = "data:application/pdf;base64," + base64String;
            //if1.Attributes.Add("src", pdfUrl);

        }

        public string GeneratePdfs(string id)
        {
            RequestsBAL rbal = new RequestsBAL();
            DataSet ds = rbal.GetProjectbyreqid(id);
            string pid = ds.Tables[0].Rows[0]["Created_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + pid + "\\" + id + "\\" + id + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"].ToString() + "\\" + pid + "\\" + id))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"].ToString() + "\\" + pid + "\\" + id);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/Form1Dynamic.aspx?t=" + id;
                    //string strappno = "?RequestId=" + lblAppNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    //if (report == "Requisitions")
                    //{
                    //    url = "http://localhost/Views/Form1.aspx";
                    //}
                    //else if (report == "Appendix-I")
                    //{
                    //    url = "http://localhost/Views/AppendixIReport.aspx";
                    //}
                    //else if (report == "Appendix-II")
                    //{
                    //    url = "http://localhost/Views/AppendixIIReport.aspx";
                    //}
                    //else if (report == "Appendix-III")
                    //{
                    //    url = "http://localhost/Views/AppendixIIIReport.aspx";

                    //}



                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + pid + "\\" + id;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvert.ConvertHtmlToPdf(url, fpath);
                   
                }
                catch (Exception ex)
                {
                    //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                    ex.Message.ToString();
                    result = false;
                }
            }

            return fpath;
        }

    }
}