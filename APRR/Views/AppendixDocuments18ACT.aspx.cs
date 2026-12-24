using APRR.Utillities;
using BAL;
using DAL;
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
    public partial class AppendixDocuments18ACT : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    if (Session["LoginUserName"] == null)
                    {
                        Response.Redirect("/APRR/Views/Login.aspx");
                    }
                    else
                    {
                          
                        if (Request.QueryString["?enc"] != "")
                        {
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string path = QStringEncDecrypt.Decrypt(encryptedqstring);
                            if (path.Contains("col"))
                            {
                                string[] QueryStringparameters = path.Split(new char[] { '&' });

                                if (QueryStringparameters != null)
                                {
                                    path = QueryStringparameters[0].Split('=')[1].ToString().Trim();

                                }

                                if (path != "")
                                {
                                    if (File.Exists(path))
                                    {
                                        iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);
                                    }
                                }


                            }
                            else if (path.Contains("CRR"))
                            {

                                string tid = "";
                                string[] QueryStringparameters = path.Split(new char[] { '&' });
                                if (QueryStringparameters != null)
                                {
                                    tid = QueryStringparameters[0].Split('=')[1].ToString().Trim();

                                }
                                path = GeneratePdfs(tid);
                                if (File.Exists(path))
                                {
                                    
                                    iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);
                                }
                            }
                            else if (path.Contains("FormA1"))
                            {
                                //Session["FormA1A2Project"]
                                string tid = "";
                                string[] QueryStringparameters = path.Split(new char[] { '&' });
                                if (QueryStringparameters != null)
                                {
                                    tid = QueryStringparameters[0].Split('=')[1].ToString().Trim();

                                }
                                path = GeneratePdfsFormA1(tid);
                                if (File.Exists(path))
                                {

                                    iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);
                                }
                            }
                            else if (path.Contains("FormA2"))
                            {
                                //Session["FormA1A2Project"]
                                string tid = "";
                                string[] QueryStringparameters = path.Split(new char[] { '&' });
                                if (QueryStringparameters != null)
                                {
                                    tid = QueryStringparameters[0].Split('=')[1].ToString().Trim();

                                }
                                path = GeneratePdfsFormA2(tid);
                                if (File.Exists(path))
                                {

                                    iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);
                                }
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
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string ProjectID = "";
            if (portalUser != null)
            {
                ProjectID = portalUser.UserID.ToString();
            }

          //  string pid = ProjectID;// ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + id + "\\" + id + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"].ToString() + "\\" + pid + "\\" + id))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"].ToString() + "\\" + pid + "\\" + id);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/Form1Dynamic18ACT.aspx?t=" + id;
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



                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + id;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvert.ConvertHtmlToPdf(url, fpath);
                    //   var wkhtmlDir = @"D:\Pdf\ICG\";
                    //   var wkhtml = @"D:\PDFEXE\IncomeGen.exe";

                    //using (var p = new Process())
                    //{
                    //    p.StartInfo.CreateNoWindow = true;
                    //    p.StartInfo.RedirectStandardOutput = true;
                    //    p.StartInfo.RedirectStandardError = true;
                    //    p.StartInfo.RedirectStandardInput = true;
                    //    p.StartInfo.UseShellExecute = false;
                    //    p.StartInfo.FileName = wkhtml;
                    //    p.StartInfo.WorkingDirectory = wkhtmlDir;

                    //    string switches = "";
                    //    switches += "--print-media-type ";
                    //    switches += "--margin-top 5mm --margin-bottom 5mm --margin-right 10mm --margin-left 10mm ";
                    //    switches += "--page-size A4 ";
                    //    switches += "--disable-smart-shrinking";
                    //    p.StartInfo.Arguments = switches + " " + url + " " + id+".pdf";
                    //    try
                    //    {
                    //        p.Start();
                    //        //read output
                    //        byte[] buffer = new byte[327689];
                    //        byte[] file;
                    //        using (var ms = new MemoryStream())
                    //        {
                    //            while (true)
                    //            {
                    //                int read = p.StandardOutput.BaseStream.Read(buffer, 0, buffer.Length);

                    //                if (read <= 0)
                    //                {
                    //                    break;
                    //                }
                    //                ms.Write(buffer, 0, read);
                    //            }
                    //            file = ms.ToArray();
                    //        }
                    //        // wait or exit
                    //        if (!p.WaitForExit(60000))
                    //        {
                    //            p.Kill();
                    //        }
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                    //        // read the exit code, close process
                    //        int returnCode = p.ExitCode;
                    //        p.Close();
                    //        result = true;
                    //    }
                    //    catch (Exception ex)
                    //    {
                    //        p.Close();
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                    //        //p.Close();
                    //        //result = false;
                    //    }
                    //}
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

        public string GeneratePdfsFormA1(string id)
        {
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);

            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string ProjectID = "";
            if (portalUser != null)
            {
                ProjectID = portalUser.UserID.ToString();
            }

            string pid = ProjectID.Trim();// ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + id + "\\" + id + "FormA1.pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"].ToString() + "\\" + pid + "\\" + id))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"].ToString() + "\\" + pid + "\\" + id);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;


                    string Params = QStringEncDecrypt.Encrypt(id + "|" + pid + "|" + Session["FormA1A2Project"].ToString());

                    //url = "http://localhost/Views/FormA1.aspx?t=" + id + "|" + pid + "|" + Session["FormA1A2Project"].ToString();
                    url = "http://localhost/Views/FormA1.aspx?" + Params;

                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + id;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";


                    using (var p = new Process())
                    {
                        p.StartInfo.CreateNoWindow = true;
                        p.StartInfo.RedirectStandardOutput = true;
                        p.StartInfo.RedirectStandardError = true;
                        p.StartInfo.RedirectStandardInput = true;
                        p.StartInfo.UseShellExecute = false;
                        p.StartInfo.FileName = wkhtml;
                        p.StartInfo.WorkingDirectory = wkhtmlDir;

                        string switches = "";
                        switches += "--print-media-type ";
                        switches += "--margin-top 5mm --margin-bottom 5mm --margin-right 10mm --margin-left 10mm ";
                        switches += "--page-size A4 ";
                        switches += "--disable-smart-shrinking";
                        p.StartInfo.Arguments = switches + " " + url + " " + id + "FormA1.pdf";
                        try
                        {
                            p.Start();
                            //read output
                            byte[] buffer = new byte[327689];
                            byte[] file;
                            using (var ms = new MemoryStream())
                            {
                                while (true)
                                {
                                    int read = p.StandardOutput.BaseStream.Read(buffer, 0, buffer.Length);

                                    if (read <= 0)
                                    {
                                        break;
                                    }
                                    ms.Write(buffer, 0, read);
                                }
                                file = ms.ToArray();
                            }
                            // wait or exit
                            if (!p.WaitForExit(60000))
                            {
                                p.Kill();
                            }
                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                            // read the exit code, close process
                            int returnCode = p.ExitCode;
                            p.Close();
                            result = true;
                        }
                        catch (Exception ex)
                        {
                            p.Close();
                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                            //p.Close();
                            //result = false;
                        }
                    }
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

        public string GeneratePdfsFormA2(string id)
        {
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);

            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string ProjectID = "";
            if (portalUser != null)
            {
                ProjectID = portalUser.UserID.ToString();
            }

            string pid = ProjectID.Trim();// ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + id + "\\" + id + "FormA2.pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"].ToString() + "\\" + pid + "\\" + id))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"].ToString() + "\\" + pid + "\\" + id);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;

                    string Params = QStringEncDecrypt.Encrypt(id + "|" + pid + "|" + Session["FormA1A2Project"].ToString());

                    //url = "http://localhost/Views/FormA2.aspx?t=" + id + "|" + pid + "|" + Session["FormA1A2Project"].ToString();
                    url = "http://localhost/Views/FormA2.aspx?" + Params;

                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + id;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";


                    using (var p = new Process())
                    {
                        p.StartInfo.CreateNoWindow = true;
                        p.StartInfo.RedirectStandardOutput = true;
                        p.StartInfo.RedirectStandardError = true;
                        p.StartInfo.RedirectStandardInput = true;
                        p.StartInfo.UseShellExecute = false;
                        p.StartInfo.FileName = wkhtml;
                        p.StartInfo.WorkingDirectory = wkhtmlDir;

                        string switches = "";
                        switches += "--print-media-type ";
                        switches += "--margin-top 5mm --margin-bottom 5mm --margin-right 10mm --margin-left 10mm ";
                        switches += "--page-size A4 ";
                        switches += "--disable-smart-shrinking";
                        p.StartInfo.Arguments = switches + " " + url + " " + id + "FormA2.pdf";
                        try
                        {
                            p.Start();
                            //read output
                            byte[] buffer = new byte[327689];
                            byte[] file;
                            using (var ms = new MemoryStream())
                            {
                                while (true)
                                {
                                    int read = p.StandardOutput.BaseStream.Read(buffer, 0, buffer.Length);

                                    if (read <= 0)
                                    {
                                        break;
                                    }
                                    ms.Write(buffer, 0, read);
                                }
                                file = ms.ToArray();
                            }
                            // wait or exit
                            if (!p.WaitForExit(60000))
                            {
                                p.Kill();
                            }
                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                            // read the exit code, close process
                            int returnCode = p.ExitCode;
                            p.Close();
                            result = true;
                        }
                        catch (Exception ex)
                        {
                            p.Close();
                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                            //p.Close();
                            //result = false;
                        }
                    }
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