using APRR.SurveyService;
using APRR.Utillities;
using BAL;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Net;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DAL;
using QRCoder;

namespace APRR.Views
{
    public partial class Test : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                    string path = "";//PN2023562001
                    string PNID = "PN2023562001";
                    string unquiefilename = PNID.Substring(PNID.Length - 6);
                    string ForwardDate = DateTime.Now.ToString("yyyy-MM-dd");
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','"+ ForwardDate + "','success');", true);
                   // txtpn.Text = unquiefilename;
                    UsersBAL objBal = new UsersBAL();
                    DataSet dtDLNC = new DataSet();
                    //CRR00308	2023565	PN2023565001
                    //dtDLNC = objBal.Get_AwardGenerationDetails("1", "CRR00308", "2023565", "PN2023565001");
                    //lit1.Text = dtDLNC.Tables[0].Rows[0]["Read"].ToString();
                    //DataCFMS();

                    //Sendmail sm = new Sendmail();
                    //  string msg = string.Format(SMSTemplates.Appointments, "Tahsildar", "dalitha bandhu project", "LAO001", "123456");
                    //string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority);
                    //lblid.Text = websiteurl;
                    //  GenerateDDFinalPdfs("", "", "", "", "","");
                    // SendSMSService.Sendmessage(msg, "9515026964");
                    // PN202301300113  202301000078
                    // GeneratePdfsFinalnew("2023001", "PN2023001001");
                    //     GeneratePdfs("2023008");

                    // string msg=  sm.SendMail("sainaveen1991@gmail.com", "Support@aptonline.in", "Approved", "Dear Team, </br> Your Project is Approved. Please find below login credentials.</br></br><strong>Login Details:</strong></br>UserName:</br>Password: 123456", "");
                    // lblsurvey.Text = msg;
                    // PN202211260004  202211000015
                    //   lblid.Text = "202211000015  PN202211260004";


                    // string path=   GeneratePdfs("CRR00023");
                    //  iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + path);
                    //SendSMSService sm = new SendSMSService();
                    // sm.Sendmessage();
                    //   List<string> lst = PopulateSurveyNumber("1", "18", "118050", DateTime.Now.Year.ToString(), "");
                    //"1-10"
                    //  List<string> lst =   lblsurvey.Text = string.Join(",", lst);

                    //List<APRR.SurveyService.pahani> lst = PopulateSurveyDetails("1", "18", "118050", "1-11");
                    //lblsurvey.Text = string.Join(",", lst[0].pPattadar_Name);
                    //BindNonAgricultureData();
                 //   DD202212120007_PN202212100076_12_12_2022_11_30_32_AM_Final
                    //path = GenerateawardFormDPdfs("");
                    //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    //WebClient req = new WebClient();
                    //HttpResponse response = HttpContext.Current.Response;
                    //string filePath = path;
                    //response.Clear();
                    //response.ClearContent();
                    //response.ClearHeaders();
                    //response.Buffer = true;
                    //response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
                    //byte[] data = req.DownloadData(filePath);
                    //response.BinaryWrite(data);
                    //response.End();
                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        private void DataCFMS()
        {
            try
            {

                //Webservice URL : https://qascfms.apcfss.in:44301/RESTAdapter/Expenditure/BillGeneration 
                //Username: expcmapp
                //Password : $expbill$17


                WebRequest req = WebRequest.Create(@"https://qascfms.apcfss.in:44301/RESTAdapter/Expenditure/BillGeneration");
                req.Method = "GET";
                req.Headers["Authorization"] = "Basic " + Convert.ToBase64String(Encoding.Default.GetBytes("expcmapp:$expbill$17"));
                //req.Credentials = new NetworkCredential("username", "password");
                HttpWebResponse resp = req.GetResponse() as HttpWebResponse;


                //var client = new RestClient("myWebApiRouteName");
                //var request = new RestRequest(Method.POST);
                //request.AddHeader("Postman-Token", "46c23eba-8ca6-4ede-b4fe-161473dc063a");
                //request.AddHeader("cache-control", "no-cache");
                //request.AddHeader("Content-Type", "application/json");
                //request.AddParameter("undefined", messageBody, ParameterType.RequestBody);

                //try
                //{
                //    IRestResponse response = client.Execute(request);
                //    Console.WriteLine(response.Content);
                //}
                //catch (Exception ex)
                //{
                //    Console.WriteLine(ex.Message);
                //}
            }
            catch (Exception)
            {




                throw;
            }
        }

     
      
        private static bool customXertificateValidation(object sender, System.Security.Cryptography.X509Certificates.X509Certificate cert, X509Chain chain, System.Net.Security.SslPolicyErrors error)
        {

            return true;

        }
        public  List<string> PopulateSurveyNumber(string distId, string mandalId, string villageId, string docYear, string userid)
        {


            List<string> strSurveyNos = new List<string>();
            try
            {
                WSPahaniSoapClient ws = new WSPahaniSoapClient();
                bool customXertificateValidation1 = true;
                ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
                //ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
                //ServicePointManager.ServerCertificateValidationCallback += new System.Net.Security.RemoteCertificateValidationCallback(customXertificateValidation);
                //List<APRR.SurveyService.pahani> ssd = ws.GetCurrentPahaniDetails(Convert.ToInt32(distId), Convert.ToInt32(mandalId), Convert.ToInt32(villageId), "1-11", int.Parse(docYear.Trim()), "ws_land", "en9rgy5tar");

                string UserID = "Land_WL";
                string Password = "L@nD@2023";

                Survey_No_str[] objSurveyNos = ws.GetSurveyNumberDetails(distId, mandalId, villageId, int.Parse(docYear.Trim()), UserID, Password);

                //  bool customXertificateValidation1 = true;
                // 
                // Survey_No_str[] objSurveyNos = objWSPahani.GetSurveyNumberDetails(distId, mandalId, villageId, int.Parse(docYear.Trim()));


                if (objSurveyNos.Length > 0)
                {

                    string errorno = objSurveyNos[0].dist_code.ToString();
                    if (errorno.Equals("9995"))
                    {
                        return strSurveyNos;
                    }
                    else if (errorno.Equals("9996"))
                    {
                        return strSurveyNos;
                    }
                    else if (errorno.Equals("9997"))
                    {
                        return strSurveyNos;
                    }
                    else if (errorno.Equals("9998"))
                    {
                        return strSurveyNos;
                    }
                    else if (errorno.Equals("9999"))
                    {
                        return strSurveyNos;
                    }
                    else if (errorno.Equals("9996"))
                    {
                        return strSurveyNos;
                    }
                    else
                    {
                        for (int i = 0; i < objSurveyNos.Length; i++)
                        {
                            strSurveyNos.Add(objSurveyNos[i].survey_No.Trim());

                        }

                        if (userid.ToLower().Contains("weds"))
                        {
                            strSurveyNos.Add("Other Survey Number" + "$" + "other");
                        }

                    }

                }



            }
            catch (Exception ex)
            {

                //lblsurvey.Text = ex.ToString();
                //throw new ApplicationException(ErrorCode.GetErrorMessage("AdangalCertificateApplicationFormDB", "Select(string)", ex.Message,
                //    "E", "11", conn, tx), ex);
            }

            return strSurveyNos;

        }
        public List<APRR.SurveyService.pahani> PopulateSurveyDetails(string distId, string mandalId, string villageId, string surveyno)
        {


            List<APRR.SurveyService.pahani> strSurveydetails = new List<APRR.SurveyService.pahani>();
            try
            {
                WSPahaniSoapClient ws = new WSPahaniSoapClient();
                bool customXertificateValidation1 = true;
                ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
              
                strSurveydetails = ws.GetCurrentPahaniDetails(Convert.ToInt32(distId), Convert.ToInt32(mandalId), Convert.ToInt32(villageId), surveyno, int.Parse(DateTime.Now.Year.ToString()), "ws_land", "en9rgy5tar");



            }
            catch (Exception ex)
            {

                return null;
                //throw new ApplicationException(ErrorCode.GetErrorMessage("AdangalCertificateApplicationFormDB", "Select(string)", ex.Message,
                //    "E", "11", conn, tx), ex);
            }
            return strSurveydetails;



        }

        //private void BindNonAgricultureData()
        //{
        //    try
        //    {
        //        DataTable dtNonAG = new DataTable();
        //        dtNonAG.Columns.AddRange(new DataColumn[21] {new DataColumn("SNo"), new DataColumn("RSRSurveyNo"), new DataColumn("RSRExtent"),
        //            new DataColumn("RSRSubDivision"),new DataColumn("RSRSubDivExtent"), new DataColumn("LandClassification"),
        //            new DataColumn("KhathaNo"),new DataColumn("AadharNo"), new DataColumn("PattadharName"), new DataColumn("FatherName"),
        //            new DataColumn("PhoneNo"),new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
        //            new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
        //            new DataColumn("South"),new DataColumn("Type"),new DataColumn("SubType"),new DataColumn("Count")}); //

        //        dtNonAG.Rows.Add("1", "12-87/A", "1", "Test", "0.5", "Residential", "1389", "987456213548", "Test Name", "Test Father", "9874563215", "2", "Full", "1", "East", "West",
        //            "North", "South", "Trees", "Teak", "10"); //
        //        dtNonAG.Rows.Add("2", "12-87/B2", "2", "Test", "2", "Commercial", "1520", "655855555555", "Test Name", "Test Father", "8547512586", "2", "Full", "1", "East 1", "West1",
        //            "North1", "South1", "Tanks", "Tanks", "20");

        //        if (dtNonAG.Rows.Count > 0)
        //        {
        //            ViewState["NonAG"] = dtNonAG;
        //            GridView1.DataSource = dtNonAG;
        //            GridView1.DataBind();
        //        }

        //        GridView1.DataSource = dtNonAG;
        //        GridView1.DataBind();

        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void chk_CheckedChanged(object sender, EventArgs e)
        {

        }
   

        protected void btnpn_Click(object sender, EventArgs e)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            // GeneratePNPdfsFinal(txtreg.Text, txtpn.Text);
            // GeneratePdfsFinalTelugu(txtreg.Text, txtpn.Text);
            string path=  GeneratePdfsFinalformcconsent(txtreg.Text, txtpn.Text);
            WebClient req = new WebClient();
            HttpResponse response = HttpContext.Current.Response;
            string filePath = path;
            response.Clear();
            response.ClearContent();
            response.ClearHeaders();
            response.Buffer = true;
            response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
            byte[] data = req.DownloadData(filePath);
            response.BinaryWrite(data);
            response.End();
        }

        public static string GeneratePNPdfsFinal(string pid, string pnid)
        {

            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid + "\\" + pnid+"_"+dt + "_Final.pdf";

            bool result = false;
            string url = string.Empty;
            string CDate = DateTime.Now.ToString();
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs"].ToString() + "\\" + pid))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs"].ToString() + "\\" + pid);
            }
            if (!File.Exists(fpath))
            {
                try
                {

                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pnid.Trim() + "&ty=PN");
                    DateTime cretaedDate = DateTime.Now.Date;
                    Uri gen = new Uri(websiteurl);
                    url = "http://localhost/Views/FormVIFinaldynamic.aspx?pnid=" + pnid + "&pid=" + pid + "&URL=" + gen.ToString();// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid;// + RcNo + Date;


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

        public static string GeneratePdfsFinalTelugu(string pid, string pnid)
        {

            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid + "\\" + pnid + dt + "_TeluguFinal.pdf";
            bool result = false;
            string url = string.Empty;
            string CDate = DateTime.Now.ToString();
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs"].ToString() + "\\" + pid))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs"].ToString() + "\\" + pid);
            }
            if (!File.Exists(fpath))
            {
                try
                {

                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pnid.Trim() + "&ty=PN");
                    DateTime cretaedDate = DateTime.Now.Date;
                    Uri gen = new Uri(websiteurl);
                    url = "http://localhost/Views/FormVIFinaldynamicTelugu.aspx?pnid=" + pnid + "&pid=" + pid + "&URL=" + gen.ToString();// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid;// + RcNo + Date;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";

                    PdfConvert.ConvertHtmlToPdf(url, fpath);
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
                    //    switches += "--margin-top 1mm --margin-bottom 1mm --margin-right 5mm --margin-left 5mm ";
                    //    switches += "--page-size A4 ";
                    //    switches += "--disable-smart-shrinking";
                    //    p.StartInfo.Arguments = switches + " " + url + " " + pnid + "_Final.pdf";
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
                    //        p.WaitForExit();
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                    //        // read the exit code, close process
                    //        int returnCode = p.ExitCode;
                    //        p.Close();
                    //        result = true;
                    //    }
                    //    catch (Exception ex)
                    //    {

                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                    //        p.Close();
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

        public string GenerateREQPdfs(string id)
        {
            RequestsBAL rbal = new RequestsBAL();
            DataSet ds = rbal.GetRequestsByCOLid(id);
            string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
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

        public string GenerateFormDPdfs(string pid)
        {
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=PN2023548001&ty=FormD");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + "FormD" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormDDoc.aspx?pnid=C2024592001&pid=CRR00321&reqid=2024592&type=1&url=" + gen.ToString();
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



                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\";


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvert_pagenumbers.ConvertHtmlToPdf(url, fpath);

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
        public string GenerateawardFormDPdfs(string pid)
        {
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=PN2023548001&ty=FormD");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + "Award" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    //1	CRR00308	2023565	PN2023565001
                    DateTime cretaedDate = DateTime.Now.Date;
                   url = "http://localhost/Views/AwargenerationDoc.aspx?type=1&PID=CRR00308&Appid=2023565&PNID=PN2023565001";
                    //url = "http://localhost/Views/AwargenerationDoc.aspx?type=1&PID=CRR00304&Appid=2023551&PNID=PN2023551001";
                    //string strappno = "?RequestId=" + lblAppNo.Text.Trim(); 1	CRR00304	2023551	PN2023551001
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



                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\";


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvertAward.ConvertHtmlToPdf(url, fpath);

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
        public string GenerateFormFPdfs(string pid)
        {
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=PN2023548001&ty=FormD");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + "FormF" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormFDoc.aspx?pnid=PN2023548001&pid=CRR00014&reqid=2023548&type=1&url=" + gen.ToString();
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



                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\";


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


        public string GenerateFormGPdfs(string pid)
        {
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=PN2023548001&ty=FormD");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + "FormG" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormGVIDoc.aspx?pnid=PN2023548001&pid=CRR00014&reqid=2023548&type=1&url=" + gen.ToString();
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



                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\";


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
        protected void btnreq_Click(object sender, EventArgs e)
        {
            GenerateREQPdfs(txtreg.Text);
        }

        protected void btndd_Click(object sender, EventArgs e)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string path=  GenerateDDFinalPdfs(txtProjectID.Text, "8", txtpn.Text, "5", txtdd.Text, txtreg.Text);

            WebClient req = new WebClient();
            HttpResponse response = HttpContext.Current.Response;
            string filePath = path;
            response.Clear();
            response.ClearContent();
            response.ClearHeaders();
            response.Buffer = true;
            response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
            byte[] data = req.DownloadData(filePath);
            response.BinaryWrite(data);
            response.End();
        }
        public static string GenerateDDFinalPdfs(string Pid, string Did, string PNID, string idk, string Autoddid, string Appid)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRDDEntryDOC"] + "\\" + PNID + "\\" + Autoddid + "_" + PNID + "_" + dt + "_Final.pdf";
            bool result = false;
            string url = string.Empty;
            string CDate = DateTime.Now.ToString();
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRDDEntryDOC"].ToString() + "\\" + PNID))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRDDEntryDOC"].ToString() + "\\" + PNID);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + Autoddid.Trim() + "&ty=DD");
                    Uri gen = new Uri(websiteurl);
                    //   string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?URL=" + Encrypted.EncyptIt("pnid=" + PNID.Trim() + "&pid=" + Appid.Trim()+"&DDID="+ Autoddid + "&ty=DD");
                    url = "http://localhost/Views/DraftFormFinalDynamic.aspx?Pid=" + Pid + "&Did=" + Did + "&PNID=" + PNID + "&idk=" + idk + "&Autoddid=" + Autoddid + "&URL=" + gen.ToString();// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //url = "http://localhost/Views/DraftDeclaration.aspx?RCNO=" + RCNo + "&Date=" + Date + "&Pid=" + Pid + "&Did=" + Did;// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //url = "http://localhost/Views/Form1.aspx?t=" + id;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();
                    //DraftForm

                    string path = ConfigurationManager.AppSettings["APRRDDEntryDOC"] + "\\" + PNID;// + RcNo + Date;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "RR.exe";
                    PdfConvert.ConvertHtmlToPdf(url, fpath);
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
                    //    switches += "--margin-top 1mm --margin-bottom 1mm --margin-right 5mm --margin-left 5mm ";
                    //    switches += "--page-size A4 ";
                    //    switches += "--disable-smart-shrinking";
                    //    p.StartInfo.Arguments = switches + " " + url + " " + Autoddid + "_" + PNID + "_" + dt + "_Final.pdf";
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
                    //        p.WaitForExit();
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                    //        // read the exit code, close process
                    //        int returnCode = p.ExitCode;
                    //        p.Close();
                    //        result = true;
                    //    }
                    //    catch (Exception ex)
                    //    {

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
                    fpath = "";
                    result = false;
                }
            }

            return fpath;
        }

        public static string GenerateFinalPdfsTelugu(string Pid, string Did, string PNID, string idk, string Autoddid, string Appid)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRDDEntryDOC"] + "\\" + PNID + "\\" + Autoddid + "_" + PNID + "_" + dt + "_TeluguFinal.pdf";
            bool result = false;
            string url = string.Empty;
            string CDate = DateTime.Now.ToString();
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRDDEntryDOC"].ToString() + "\\" + PNID))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRDDEntryDOC"].ToString() + "\\" + PNID);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + Autoddid.Trim() + "&ty=DD");
                    Uri gen = new Uri(websiteurl);
                    //   string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?URL=" + Encrypted.EncyptIt("pnid=" + PNID.Trim() + "&pid=" + Appid.Trim()+"&DDID="+ Autoddid + "&ty=DD");
                    url = "http://localhost/Views/DraftFormFinalDynamicTelugu.aspx?Pid=" + Pid + "&Did=" + Did + "&PNID=" + PNID + "&idk=" + idk + "&Autoddid=" + Autoddid + "&URL=" + gen.ToString();// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //url = "http://localhost/Views/DraftDeclaration.aspx?RCNO=" + RCNo + "&Date=" + Date + "&Pid=" + Pid + "&Did=" + Did;// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //url = "http://localhost/Views/Form1.aspx?t=" + id;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();
                    //DraftForm

                    string path = ConfigurationManager.AppSettings["APRRDDEntryDOC"] + "\\" + PNID;// + RcNo + Date;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "RR.exe";
                    PdfConvert.ConvertHtmlToPdf(url, fpath);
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
                    //    switches += "--margin-top 1mm --margin-bottom 1mm --margin-right 5mm --margin-left 5mm ";
                    //    switches += "--page-size A4 ";
                    //    switches += "--disable-smart-shrinking";
                    //    p.StartInfo.Arguments = switches + " " + url + " " + Autoddid + "_" + PNID + "_" + dt + "_Final.pdf";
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
                    //        p.WaitForExit();
                    //        //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                    //        // read the exit code, close process
                    //        int returnCode = p.ExitCode;
                    //        p.Close();
                    //        result = true;
                    //    }
                    //    catch (Exception ex)
                    //    {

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
                    fpath = "";
                    result = false;
                }
            }

            return fpath;
        }


        public static string GeneratePdfsFinalformcconsent(string pid, string pnid)
        {
            bool result = false;
            string fpath = "";
            try
            {
                string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + pnid+ dt  + "_Consent_Final.pdf";

                string url = string.Empty;
                string CDate = DateTime.Now.ToString();
                if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + pid))
                {
                    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + pid);
                }
                if (!File.Exists(fpath))
                {
                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pnid.Trim() + "&ty=PN");
                    DateTime cretaedDate = DateTime.Now.Date;
                    Uri gen = new Uri(websiteurl);
                    url = "http://localhost/Views/FormVIFinaldynamic18ACTConsent.aspx?pnid=" + pnid + "&pid=" + pid + "&URL=" + gen.ToString();// + "&RcNo=" + RcNo + "&Date=" + Date;
                                                                                                                                               //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                                                                                                                                               //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid;// + RcNo + Date;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";

                    PdfConvert_pagenumbers.ConvertHtmlToPdf(url, fpath);
                }


            }
            catch (Exception ex)
            {
                //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                ex.Message.ToString();
                result = false;
            }
            return fpath;
        }

        protected void btnformd_Click(object sender, EventArgs e)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
          string path=  GenerateFormDPdfs("");
            WebClient req = new WebClient();
            HttpResponse response = HttpContext.Current.Response;
            string filePath = path;
            response.Clear();
            response.ClearContent();
            response.ClearHeaders();
            response.Buffer = true;
            response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
            byte[] data = req.DownloadData(filePath);
            response.BinaryWrite(data);
            response.End();
        }

        protected void btnformf_Click(object sender, EventArgs e)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string path = GenerateFormFPdfs("CRR00314", "2024585", "1", "C2024585001001", "C2024585001");
            WebClient req = new WebClient();
            HttpResponse response = HttpContext.Current.Response;
            string filePath = path;
            response.Clear();
            response.ClearContent();
            response.ClearHeaders();
            response.Buffer = true;
            response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
            byte[] data = req.DownloadData(filePath);
            response.BinaryWrite(data);
            response.End();
        }

        public static string GenerateFormFPdfs(string pid, string appid, string type, string DDID, string PNID)
        {
          
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + DDID.Trim() + "&ty=FormF");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormF" + "\\" + "FormF" + "_" + type + "_" + DDID + "_" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormF" + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormF" + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormFDoc.aspx?DDID=" + DDID + "&type=" + type + "&PNID=" + PNID + "&appid=" + appid + "&url=" + gen.ToString();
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



                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormF" + "\\";


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvert_pagenumbers.ConvertHtmlToPdf(url, fpath);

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

        protected void btnrdlc_Click(object sender, EventArgs e)
        {
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string path = ConfigurationManager.AppSettings["Appendix1Docs18ACT"] + "\\" + dt.ToString() + ".pdf";
            //string type = "1";
            //string projectid = "CRR00315";
            //string appid = "2024586";
            //string formcid = "C2024586001";
            //string DDID = "C2024586001004";
            //string strReportName = ""; strReportName = "Weaver_FormF_NEW";
            //ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
            //ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
            //ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
            //ReportParameter[] parms = new ReportParameter[4];
            //parms[0] = new ReportParameter("type", "1");
            //parms[1] = new ReportParameter("RegID", "2024586");
            //parms[2] = new ReportParameter("Form_C_ID", "C2024586001");
            //parms[3] = new ReportParameter("DDID", "C2024586001004");

            //this.ReportViewer1.ServerReport.SetParameters(parms);
            //this.ReportViewer1.ServerReport.Refresh();
            //ReportViewer1.AsyncRendering = false;

            //string[] streamids;
            //string minetype;
            //string encod;
            //string fextension;
            //string deviceInfo =
            //  "<DeviceInfo>" +
            //  "  <OutputFormat>EMF</OutputFormat>" +
            //  "  <PageWidth>8.5in</PageWidth>" +
            //  "  <PageHeight>11in</PageHeight>" +
            //  "  <MarginTop>0.25in</MarginTop>" +
            //  "  <MarginLeft>0.25in</MarginLeft>" +
            //  "  <MarginRight>0.25in</MarginRight>" +
            //  "  <MarginBottom>0.25in</MarginBottom>" +
            //  "</DeviceInfo>";
            //Warning[] warnings;
            //byte[] rpbybe = ReportViewer1.ServerReport.Render("PDF", deviceInfo, out minetype, out encod, out fextension, out streamids,
            //   out warnings);
            //using (FileStream fs = new FileStream(path, FileMode.Create))
            //{
            //    fs.Write(rpbybe, 0, rpbybe.Length);
            //}
            getdata("","","","","","","","");
        }

        public void getdata(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string Land_Parcel_SurveyNo, string AwardNo, string Type)
        {
            try
            {
                byte[] Qrbyte = QRCodeGeneration("C2024286002", "ELURU", "URL");
                //divdt.Visible = true;
                string strReportName = ""; strReportName = "Weaver_FormF_NEW"; //strReportName = "test1"; 
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                ReportParameter[] parms = new ReportParameter[4];
                string imgpath = new Uri(Server.MapPath("~/Images/11.jpg")).AbsoluteUri;
                parms[0] = new ReportParameter("type", "1");
                parms[1] = new ReportParameter("RegID", "2024586");
                parms[2] = new ReportParameter("Form_C_ID", "C2024586001");
                parms[3] = new ReportParameter("DDID", "C2024586001004");
                //parms[4] = new ReportParameter("ImgQR", "test");
                //parms[5] = new ReportParameter("QRCode", Convert.ToBase64String(Qrbyte));
                //   parms[4] = new ReportParameter("ImgQR", "file:///"+"\\10.100.101.105\\E$\\Nawin\\Capture.jpg");
                this.ReportViewer1.ServerReport.SetParameters(parms);
                this.ReportViewer1.ServerReport.Refresh();
                ReportViewer1.AsyncRendering = false;
                // h1report.InnerText = "Test Report";// + " Report";
                ExportPDF(ReportViewer1, "PDF", "Weaver_FormF_NEW");

            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        private byte[] QRCodeGeneration(string PNID, string dist, string url)
        {
            string path = string.Empty;
            byte[] ret = null;
            try
            {

                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);


                ObjQR = ObjMain.CreateQrCode("PN ID :" + PNID.Trim() + "\n" + "District Name :" + dist.ToUpper() + "\n" + "Click Below URL" + "\n" + url, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                using (MemoryStream stream = new MemoryStream())
                {
                    //  imgqr.
                    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                    ret = stream.ToArray();
                    //if (File.Exists(path))
                    //{
                    //    File.Delete(path);
                    //}

                    //imgBit.Save(path);
                    stream.Close();
                }

                return ret;

            }
            catch (Exception)
            {

                throw;
            }
        }
        public bool ExportPDF(ReportViewer viewer, string exportType, string reportsTitle)

        {

            try

            {
                string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");

                Warning[] warnings = null;
                string[] streamIds = null;
                string mimeType = string.Empty;
                string encoding = string.Empty;
                string extension = string.Empty;
                string filetype = string.Empty;
                string path = ConfigurationManager.AppSettings["Appendix1Docs18ACT"] + "\\" + dt.ToString() + ".pdf";
                filetype = exportType == "PDF" ? "PDF" : exportType;
                string[] streamids;
                string minetype;
                string encod;
                string fextension;
                //string deviceInfo =
                //  "<DeviceInfo>" +
                //  "  <OutputFormat>EMF</OutputFormat>" +
                //  "  <PageWidth>8.5in</PageWidth>" +
                //  "  <PageHeight>11in</PageHeight>" +
                //  "  <MarginTop>0.25in</MarginTop>" +
                //  "  <MarginLeft>0.25in</MarginLeft>" +
                //  "  <MarginRight>0.25in</MarginRight>" +
                //  "  <MarginBottom>0.25in</MarginBottom>" +
                //  "</DeviceInfo>";
                if (!Directory.Exists(ConfigurationManager.AppSettings["Appendix1Docs18ACT"] + "\\"))
                {
                    Directory.CreateDirectory(ConfigurationManager.AppSettings["Appendix1Docs18ACT"] + "\\");
                }
                byte[] rpbybe = ReportViewer1.ServerReport.Render("PDF", null, out minetype, out encod, out fextension, out streamids,
                   out warnings);
                using (FileStream fs = new FileStream(path, FileMode.Create))
                {
                    fs.Write(rpbybe, 0, rpbybe.Length);
                }
                //byte[] bytes = viewer.ServerReport.Render(filetype, null, // deviceinfo not needed for csv
                //out mimeType, out encoding, out extension, out streamIds, out warnings);
               // string path = ConfigurationManager.AppSettings["APRRDDEntryDOC"].ToString() + "\\" + ddlPN.SelectedValue.ToString() + "\\" + ddlDDID.SelectedValue.ToString() + "\\";
            
                //FileStream fs = new FileStream(path, FileMode.OpenOrCreate);
                //fs.Write(bytes, 0, bytes.Length);
                //fs.Close();
            }

            catch (Exception ex)
            {
            }
            return true;
        }

        protected void btnfromcrdlc_Click(object sender, EventArgs e)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            if (ddl18acttype.SelectedValue=="1")
            {
               string path= GenerateFormCVolPdfSSRS(txtreg.Text, txtpn.Text);
                WebClient req = new WebClient();
                HttpResponse response = HttpContext.Current.Response;
                string filePath = path;
                response.Clear();
                response.ClearContent();
                response.ClearHeaders();
                response.Buffer = true;
                response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
                byte[] data = req.DownloadData(filePath);
                response.BinaryWrite(data);
                response.End();
            }
            if (ddl18acttype.SelectedValue == "2")
            {
                string path = GenerateFormCConPdfSSRS(txtreg.Text, txtpn.Text);
                WebClient req = new WebClient();
                HttpResponse response = HttpContext.Current.Response;
                string filePath = path;
                response.Clear();
                response.ClearContent();
                response.ClearHeaders();
                response.Buffer = true;
                response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
                byte[] data = req.DownloadData(filePath);
                response.BinaryWrite(data);
                response.End();
            }
        }
        public string GenerateFormCVolPdfSSRS(string pid, string pnid)
        {
            UsersBAL objbal = new UsersBAL();
            string[] streamids;
            string minetype;
            string encod;
            string fextension;
            Warning[] warnings = null;
            string[] streamIds = null;
            string mimeType = string.Empty;
            string encoding = string.Empty;
            string extension = string.Empty;
            string filetype = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + pnid + dt + "_Final.pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + pid))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + pid);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pnid.Trim() + "&ty=PN");
                    Uri gen = new Uri(websiteurl);
                    DateTime cretaedDate = DateTime.Now.Date;
                    DataSet dtData = objbal.Get_Form6A18ACT(pid);
                    string qrpath = QRfromcCodeGeneration(pnid, pid, dtData.Tables[0].Rows[0]["DistName"].ToString(), gen.ToString());
                    string strReportName = ""; strReportName = "FormC_V"; //strReportName = "test1"; 
                    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                    ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                    ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                    ReportParameter[] parms = new ReportParameter[3];

                    parms[0] = new ReportParameter("projectID", txtreg.Text);
                    parms[1] = new ReportParameter("PNID", txtpn.Text);
                    parms[2] = new ReportParameter("QRimg", "file:///" + qrpath);
                    //parms[3] = new ReportParameter("type", rbtnlstAGNonAG.SelectedValue.ToString());
                    //  parms[4] = new ReportParameter("QRimg", "file:///" + qrpath);

                    this.ReportViewer1.ServerReport.SetParameters(parms);
                    this.ReportViewer1.ServerReport.Refresh();
                    ReportViewer1.AsyncRendering = false;
                    byte[] rpbybe = ReportViewer1.ServerReport.Render("PDF", null, out minetype, out encod, out fextension, out streamids,
                          out warnings);
                    using (FileStream fs = new FileStream(fpath, FileMode.Create))
                    {
                        fs.Write(rpbybe, 0, rpbybe.Length);
                    }
                    return fpath;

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
        public string GenerateFormCConPdfSSRS(string pid, string pnid)
        {
            UsersBAL objbal = new UsersBAL();
            string[] streamids;
            string minetype;
            string encod;
            string fextension;
            Warning[] warnings = null;
            string[] streamIds = null;
            string mimeType = string.Empty;
            string encoding = string.Empty;
            string extension = string.Empty;
            string filetype = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + pnid + dt + "_Final.pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + pid))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + pid);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pnid.Trim() + "&ty=PN");
                    Uri gen = new Uri(websiteurl);
                    DateTime cretaedDate = DateTime.Now.Date;
                    DataSet dtData = objbal.Get_Form6A18ACT(pid);
                    string qrpath = QRfromcCodeGeneration(pnid, pid, dtData.Tables[0].Rows[0]["DistName"].ToString(), gen.ToString());
                    string strReportName = ""; strReportName = "FormC_V"; //strReportName = "test1"; 
                    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                    ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                    ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                    ReportParameter[] parms = new ReportParameter[3];

                    parms[0] = new ReportParameter("projectID", txtreg.Text);
                    parms[1] = new ReportParameter("PNID", txtpn.Text);
                    parms[2] = new ReportParameter("QRimg", "file:///" + qrpath);
                    //parms[3] = new ReportParameter("type", rbtnlstAGNonAG.SelectedValue.ToString());
                    //  parms[4] = new ReportParameter("QRimg", "file:///" + qrpath);

                    this.ReportViewer1.ServerReport.SetParameters(parms);
                    this.ReportViewer1.ServerReport.Refresh();
                    ReportViewer1.AsyncRendering = false;
                    byte[] rpbybe = ReportViewer1.ServerReport.Render("PDF", null, out minetype, out encod, out fextension, out streamids,
                          out warnings);
                    using (FileStream fs = new FileStream(fpath, FileMode.Create))
                    {
                        fs.Write(rpbybe, 0, rpbybe.Length);
                    }
                    return fpath;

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
        private string QRfromcCodeGeneration(string PNID, string appid, string dist, string url)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string path = string.Empty;
            try
            {
                PNID = "Test";
                appid = "Test";
                dist = "Test";
                url = "Test";
                if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid))
                {
                    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid);
                }
                path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid + "\\" + PNID+ dt + "QR.jpeg";
                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);


                ObjQR = ObjMain.CreateQrCode("PN ID :" + PNID.Trim() + "\n" + "District Name :" + dist.ToUpper() + "\n" + "Click Below URL" + "\n" + url, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                using (MemoryStream stream = new MemoryStream())
                {
                    //  imgqr.
                    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                    //  imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                    //if (File.Exists(path))
                    //{
                    //    File.Delete(path);
                    //}

                    //imgBit.Save(path);
                    if (File.Exists(path))
                    {
                        File.Delete(path);
                    }

                    imgBit.Save(path);
                    stream.Close();
                    return path;
                }



            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btonformdrdlc_Click(object sender, EventArgs e)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            if (ddl18acttype.SelectedValue == "1")
            {
                string path = GenerateFormDVolPdfsSSRS("");
                WebClient req = new WebClient();
                HttpResponse response = HttpContext.Current.Response;
                string filePath = path;
                response.Clear();
                response.ClearContent();
                response.ClearHeaders();
                response.Buffer = true;
                response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
                byte[] data = req.DownloadData(filePath);
                response.BinaryWrite(data);
                response.End();
            }
            if (ddl18acttype.SelectedValue == "2")
            {
                string path = GenerateFormDConPdfsSSRS("");
                WebClient req = new WebClient();
                HttpResponse response = HttpContext.Current.Response;
                string filePath = path;
                response.Clear();
                response.ClearContent();
                response.ClearHeaders();
                response.Buffer = true;
                response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
                byte[] data = req.DownloadData(filePath);
                response.BinaryWrite(data);
                response.End();
            }
        }
        public string GenerateFormDVolPdfsSSRS(string pid)
        {

            string[] streamids;
            string minetype;
            string encod;
            string fextension;
            Warning[] warnings = null;
            string[] streamIds = null;
            string mimeType = string.Empty;
            string encoding = string.Empty;
            string extension = string.Empty;
            string filetype = string.Empty;
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + txtreg.Text.Trim() + "&ty=FormD");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + txtProjectID.Text + "\\" + txtreg.Text + "\\" + txtpn.Text + "\\" + "FormD" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + txtProjectID.Text + "\\" + txtreg.Text + "\\" + txtpn.Text + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + txtProjectID.Text + "\\" + txtreg.Text + "\\" + txtpn.Text + "\\");
            }

            string qrpath = QRfromcCodeGeneration(txtpn.Text, gen.ToString(), txtProjectID.Text, txtreg.Text);
            string strReportName = ""; strReportName = "FormD_V"; //strReportName = "test1"; 
            ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
            ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
            ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
            ReportParameter[] parms = new ReportParameter[5];

            parms[0] = new ReportParameter("ProjectID", txtProjectID.Text);
            parms[1] = new ReportParameter("RequisitionNo", txtreg.Text);
            parms[2] = new ReportParameter("Form_C_Number", txtpn.Text);
            parms[3] = new ReportParameter("type", ddlagrinonagri.SelectedValue.ToString());
            parms[4] = new ReportParameter("QRimg", "file:///" + qrpath);

            this.ReportViewer1.ServerReport.SetParameters(parms);
            this.ReportViewer1.ServerReport.Refresh();
            ReportViewer1.AsyncRendering = false;
            byte[] rpbybe = ReportViewer1.ServerReport.Render("PDF", null, out minetype, out encod, out fextension, out streamids,
                  out warnings);
            using (FileStream fs = new FileStream(fpath, FileMode.Create))
            {
                fs.Write(rpbybe, 0, rpbybe.Length);
            }
            return fpath;
        }

        public string GenerateFormDConPdfsSSRS(string pid)
        {

            string[] streamids;
            string minetype;
            string encod;
            string fextension;
            Warning[] warnings = null;
            string[] streamIds = null;
            string mimeType = string.Empty;
            string encoding = string.Empty;
            string extension = string.Empty;
            string filetype = string.Empty;
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pid.Trim() + "&ty=FormD");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + txtProjectID.Text + "\\" + txtreg.Text + "\\" + txtpn.Text + "\\" + "FormD" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + txtProjectID.Text + "\\" + txtreg.Text + "\\" + txtpn.Text + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + txtProjectID.Text + "\\" + txtreg.Text + "\\" + txtpn.Text + "\\");
            }

            string qrpath = QRfromcCodeGeneration(txtpn.Text, gen.ToString(), txtProjectID.Text, txtreg.Text);
            string strReportName = ""; strReportName = "FormD_C"; //strReportName = "test1"; 
            ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
            ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
            ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
            ReportParameter[] parms = new ReportParameter[5];

            parms[0] = new ReportParameter("ProjectID", txtProjectID.Text);
            parms[1] = new ReportParameter("RequisitionNo", txtreg.Text);
            parms[2] = new ReportParameter("Form_C_Number", txtpn.Text);
            parms[3] = new ReportParameter("type", ddlagrinonagri.SelectedValue.ToString());
            parms[4] = new ReportParameter("QRimg", "file:///" + qrpath);

            this.ReportViewer1.ServerReport.SetParameters(parms);
            this.ReportViewer1.ServerReport.Refresh();
            ReportViewer1.AsyncRendering = false;
            byte[] rpbybe = ReportViewer1.ServerReport.Render("PDF", null, out minetype, out encod, out fextension, out streamids,
                  out warnings);
            using (FileStream fs = new FileStream(fpath, FileMode.Create))
            {
                fs.Write(rpbybe, 0, rpbybe.Length);
            }
            return fpath;
        }

        public string GenerateFormFPdfSSRS(string pid, string appid, string type, string DDID, string PNID)
        {
            string[] streamids;
            string minetype;
            string encod;
            string fextension;
            Warning[] warnings = null;
            string[] streamIds = null;
            string mimeType = string.Empty;
            string encoding = string.Empty;
            string extension = string.Empty;
            string filetype = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + DDID.Trim() + "&ty=FormF");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormF" + "\\" + "FormF" + "_" + type + "_" + DDID + "_" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormF" + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormF" + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    string qrpath = QRfromcCodeGeneration(txtpn.Text, gen.ToString(), pid, appid);
                    string strReportName = ""; strReportName = "FormF"; //strReportName = "test1"; 
                    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                    ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                    ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                    ReportParameter[] parms = new ReportParameter[5];

                    parms[0] = new ReportParameter("DDID", DDID);
                    parms[1] = new ReportParameter("RegID", appid);
                    parms[2] = new ReportParameter("Form_C_ID", PNID);
                    parms[3] = new ReportParameter("type", ddlagrinonagri.SelectedValue.ToString());
                    parms[4] = new ReportParameter("QRimg", "file:///" + qrpath);

                    this.ReportViewer1.ServerReport.SetParameters(parms);
                    this.ReportViewer1.ServerReport.Refresh();
                    ReportViewer1.AsyncRendering = false;
                    byte[] rpbybe = ReportViewer1.ServerReport.Render("PDF", null, out minetype, out encod, out fextension, out streamids,
                          out warnings);
                    using (FileStream fs = new FileStream(fpath, FileMode.Create))
                    {
                        fs.Write(rpbybe, 0, rpbybe.Length);
                    }
                    return fpath;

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

        protected void btnformf_Click1(object sender, EventArgs e)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string path = GenerateFormFPdfSSRS(txtProjectID.Text, txtreg.Text, ddlagrinonagri.SelectedValue.ToString(), txtdd.Text, txtpn.Text);
            WebClient req = new WebClient();
            HttpResponse response = HttpContext.Current.Response;
            string filePath = path;
            response.Clear();
            response.ClearContent();
            response.ClearHeaders();
            response.Buffer = true;
            response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
            byte[] data = req.DownloadData(filePath);
            response.BinaryWrite(data);
            response.End();
            
        }

        protected void bttnddtelugu_Click(object sender, EventArgs e)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string path = GenerateFinalPdfsTelugu(txtProjectID.Text, "8", txtpn.Text, "5", txtdd.Text, txtreg.Text);

            WebClient req = new WebClient();
            HttpResponse response = HttpContext.Current.Response;
            string filePath = path;
            response.Clear();
            response.ClearContent();
            response.ClearHeaders();
            response.Buffer = true;
            response.AddHeader("Content-Disposition", "attachment;filename=" + dt + ".pdf");
            byte[] data = req.DownloadData(filePath);
            response.BinaryWrite(data);
            response.End();
        }
    }

    public static class Printer
{
    public const string HtmlToPdfExePath = "wkhtmltopdf.exe";

    public static bool GeneratePdf(string commandLocation, StreamReader html, Stream pdf, Size pageSize)
    {
        Process p;
        StreamWriter stdin;
        ProcessStartInfo psi = new ProcessStartInfo();

        psi.FileName = Path.Combine(commandLocation, HtmlToPdfExePath);
        psi.WorkingDirectory = Path.GetDirectoryName(psi.FileName);

        // run the conversion utility
        psi.UseShellExecute = false;
        psi.CreateNoWindow = true;
        psi.RedirectStandardInput = true;
        psi.RedirectStandardOutput = true;
        psi.RedirectStandardError = true;

        // note: that we tell wkhtmltopdf to be quiet and not run scripts
        psi.Arguments = "-q -n --disable-smart-shrinking " + (pageSize.IsEmpty? "" : "--page-width " + pageSize.Width +  "mm --page-height " + pageSize.Height + "mm") + " - -";

        p = Process.Start(psi);

        try {
            stdin = p.StandardInput;
            stdin.AutoFlush = true;
            stdin.Write(html.ReadToEnd());
            stdin.Dispose();

            CopyStream(p.StandardOutput.BaseStream, pdf);
            p.StandardOutput.Close();
            pdf.Position = 0;

            p.WaitForExit(10000);

            return true;
        } catch {
            return false;

        } finally {
            p.Dispose();
        }
    }

    public static void CopyStream(Stream input, Stream output)
    {
        byte[] buffer = new byte[32768];
        int read;
        while ((read = input.Read(buffer, 0, buffer.Length)) > 0) {
            output.Write(buffer, 0, read);
        }
    }


     
    }
}