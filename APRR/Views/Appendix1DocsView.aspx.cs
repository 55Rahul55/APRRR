using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Appendix1DocsView : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    //string PageName = Request.QueryString["PageName"].ToString();
                    if (Session["PortalUser"] == null)
                    {

                        Response.Redirect("/APRR/Views/Login.aspx");


                    }
                    else
                    {
                        if (Request != null && Request.QueryString["?enc"] != null)
                        {
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                            string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                            if (QueryStringparameters != null && QueryStringparameters.Length > 0)
                            {
                                //string ReachID = QueryStringparameters[0];
                                //string IndentID = QueryStringparameters[1];

                                string fpath = QueryStringparameters[0];// dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString().Trim();

                                //string fpath = "F:" + dbpath.Substring(18);
                                //Response.Write(fpath);
                                //string fpath = "F:\\APRRDOCS\\Appendix1\\" + ProjectID + "\\"++"\\.pdf";  //F:\APRRDOCS\Appendix1\CRR00001\Agriculture
                                iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + fpath);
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
        

        //public string GeneratePdfs(string id)
        //{
        //    string fpath = "E:\\APRR\\CRR\\" + id + ".pdf";
        //    bool result = false;
        //    string url = string.Empty;
        //    if (!File.Exists(fpath))
        //    {
        //        try
        //        {
        //            DateTime cretaedDate = DateTime.Now.Date;
        //            url = "http://localhost/Views/Form1.aspx";
        //            //string strappno = "?RequestId=" + lblAppNo.Text.Trim();
        //            //string strUserid = "&Userid=" + lblUserId.Text.Trim();

        //            //if (report == "Requisitions")
        //            //{
        //            //    url = "http://localhost/Views/Form1.aspx";
        //            //}
        //            //else if (report == "Appendix-I")
        //            //{
        //            //    url = "http://localhost/Views/AppendixIReport.aspx";
        //            //}
        //            //else if (report == "Appendix-II")
        //            //{
        //            //    url = "http://localhost/Views/AppendixIIReport.aspx";
        //            //}
        //            //else if (report == "Appendix-III")
        //            //{
        //            //    url = "http://localhost/Views/AppendixIIIReport.aspx";

        //            //}



        //            string path = "E:\\APRR\\CRR\\";

        //            if (!Directory.Exists(path))
        //            {
        //                Directory.CreateDirectory(path);
        //            }
        //            string pathEXE = @"E:\PDFEXE\";

        //            var wkhtmlDir = path;
        //            var wkhtml = pathEXE + "Amaravathiack.exe";

        //            //   var wkhtmlDir = @"D:\Pdf\ICG\";
        //            //   var wkhtml = @"D:\PDFEXE\IncomeGen.exe";

        //            using (var p = new Process())
        //            {
        //                p.StartInfo.CreateNoWindow = true;
        //                p.StartInfo.RedirectStandardOutput = true;
        //                p.StartInfo.RedirectStandardError = true;
        //                p.StartInfo.RedirectStandardInput = true;
        //                p.StartInfo.UseShellExecute = false;
        //                p.StartInfo.FileName = wkhtml;
        //                p.StartInfo.WorkingDirectory = wkhtmlDir;

        //                string switches = "";
        //                switches += "--print-media-type ";
        //                switches += "--margin-top 5mm --margin-bottom 5mm --margin-right 10mm --margin-left 10mm ";
        //                switches += "--page-size A4 ";
        //                switches += "--disable-smart-shrinking";
        //                p.StartInfo.Arguments = switches + " " + url + " " + id + ".pdf";
        //                try
        //                {
        //                    p.Start();
        //                    //read output
        //                    byte[] buffer = new byte[327689];
        //                    byte[] file;
        //                    using (var ms = new MemoryStream())
        //                    {
        //                        while (true)
        //                        {
        //                            int read = p.StandardOutput.BaseStream.Read(buffer, 0, buffer.Length);

        //                            if (read <= 0)
        //                            {
        //                                break;
        //                            }
        //                            ms.Write(buffer, 0, read);
        //                        }
        //                        file = ms.ToArray();
        //                    }
        //                    // wait or exit
        //                    p.WaitForExit();
        //                    //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
        //                    // read the exit code, close process
        //                    int returnCode = p.ExitCode;
        //                    p.Close();
        //                    result = true;
        //                }
        //                catch (Exception ex)
        //                {

        //                    //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
        //                    //p.Close();
        //                    //result = false;
        //                }
        //            }
        //        }
        //        catch (Exception ex)
        //        {
        //            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
        //            ex.Message.ToString();
        //            result = false;
        //        }
        //    }

        //    return fpath;
        //}
    }
}