using APRR.Utillities;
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
    public partial class DraftDeclarationDoc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    if (false)
                    {
                        Response.Redirect("/APRR/Views/Login.aspx");
                    }
                    else
                    {

                        if (Request.QueryString["?enc"] != "")
                        {
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string path = QStringEncDecrypt.Decrypt(encryptedqstring);


                            if (path.Contains("RCNO") || path.Contains("Date") || path.Contains("Pid") || path.Contains("Did"))
                            {
                                string RCNo = "";
                                // string pid = "";
                                string Date = "";
                                string Pid = "";
                                string Did = "";
                                string[] QueryStringparameters = path.Split(new char[] { '&' });
                                if (QueryStringparameters != null)
                                {
                                    RCNo = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                                    Date = QueryStringparameters[1].Split('=')[1].ToString().Trim();
                                    Pid = QueryStringparameters[2].Split('=')[1].ToString().Trim();
                                    Did = QueryStringparameters[3].Split('=')[1].ToString().Trim();


                                }
                                path = GeneratePdfs(RCNo, Date, Pid, Did);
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

        }

        public string GeneratePdfs(string RCNo, string Date, string Pid, string Did)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRDDEntryDOC"] + "\\" + Date + "\\" + RCNo + ".pdf";
            bool result = false;
            string url = string.Empty;
            string CDate = DateTime.Now.ToString();
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRDDEntryDOC"].ToString() + "\\" + Date))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRDDEntryDOC"].ToString() + "\\" + Date);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/DraftForm.aspx?RCNO=" + RCNo + "&Date=" + Date + "&Pid=" + Pid + "&Did=" + Did;// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //url = "http://localhost/Views/DraftDeclaration.aspx?RCNO=" + RCNo + "&Date=" + Date + "&Pid=" + Pid + "&Did=" + Did;// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //url = "http://localhost/Views/Form1.aspx?t=" + id;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();
                    //DraftForm

                    string path = ConfigurationManager.AppSettings["APRRDDEntryDOC"] + "\\" + Date;// + RcNo + Date;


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
                        p.StartInfo.Arguments = switches + " " + url + " " + RCNo + ".pdf";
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
                            p.WaitForExit();
                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                            // read the exit code, close process
                            int returnCode = p.ExitCode;
                            p.Close();
                            result = true;
                        }
                        catch (Exception ex)
                        {

                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                            p.Close();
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