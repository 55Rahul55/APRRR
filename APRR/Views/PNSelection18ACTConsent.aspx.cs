using APRR.Utillities;
using BAL;
using DAL;
using Microsoft.Reporting.WebForms;
using QRCoder;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class PNSelection18ACTConsent : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                Page.MaintainScrollPositionOnPostBack = true;
                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string ProjectID = "", DistID = "";
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string path = QStringEncDecrypt.Decrypt(encryptedqstring);
                        string[] QueryStringparameters = path.Split(new char[] { '&' });
                        if (QueryStringparameters != null)
                        {
                            hfregid.Value = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                            hfappid.Value = QueryStringparameters[1].Split('=')[1].ToString().Trim();
                            hdnidk.Value = QueryStringparameters[2].Split('=')[1].ToString().Trim();
                            DistID = QueryStringparameters[3].Split('=')[1].ToString().Trim();
                        }
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.UserID.ToString();
                            // DistID = portalUser.District_ID;
                        }
                        BindProjects(DistID);

                        BindDistricts();

                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(DistID).Selected = true;
                        ddlDistrict.Enabled = false;
                        BindMandal();
                        //  BindSurvey();
                        //BindGrids();


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindProjects(string did)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectsLAO18Act(hfuserid.Value.Trim(), hfrole.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));
                ddlProjectName.ClearSelection();
                ddlProjectName.Items.FindByValue(hfregid.Value).Selected = true;
                ddlProjectName.Enabled = false;

            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindDistricts()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }
        public void BindMandal()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal_PN18ACT(ddlDistrict.SelectedValue.Trim(), hfregid.Value, hfappid.Value);
                ddlMandal.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandal.DataSource = dtMandal;
                    ddlMandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandal.DataValueField = "MandalID";
                    ddlMandal.DataBind();
                }
                ddlMandal.Items.Insert(0, new ListItem("Select", ""));
                ddlVillage.Items.Insert(0, new ListItem("Select", ""));
                // ddlmandal.Items.Insert(0, new ListItem("ALL", "00"));
            }
            catch (Exception ex)
            {


            }

        }
        private void BindVillages()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village_PN18ACt(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim(), hfregid.Value, hfappid.Value);
                ddlVillage.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillage.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillage.DataTextField = "VillageName";
                    ddlVillage.DataValueField = "VillageID";
                    ddlVillage.DataBind();
                }
                ddlVillage.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindSurvey()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Form6A_Survey18Act(hfappid.Value.Trim());
                ddlRSRSurveyNo.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlRSRSurveyNo.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlRSRSurveyNo.DataTextField = "RSR_SurveyNo";
                    ddlRSRSurveyNo.DataValueField = "RSR_SurveyNo";
                    ddlRSRSurveyNo.DataBind();
                }
                ddlRSRSurveyNo.Items.Insert(0, new ListItem("All", "00"));
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindGrids()
        {
            UsersBAL ub = new UsersBAL();
            DataSet ds = new DataSet();
            pnlform.Visible = true;
            ds = ub.Get_Form6A_PN18ACT(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlRSRSurveyNo.SelectedValue.ToString(), ddlProjectName.SelectedValue.ToString(), hfappid.Value);
            if (ds.Tables[0].Rows.Count > 0)
            {
                gvAGFinal.DataSource = ds.Tables[0];
                gvAGFinal.DataBind();

            }
            else
            {
                gvAGFinal.DataSource = ds.Tables[0];
                gvAGFinal.DataBind();
                gvAGFinal.UseAccessibleHeader = true;
                gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;

            }
            if (ds.Tables[1].Rows.Count > 0)
            {
                GrdNonagri.DataSource = ds.Tables[1];
                GrdNonagri.DataBind();

            }
            else
            {
                GrdNonagri.DataSource = ds.Tables[1];
                GrdNonagri.DataBind();
                GrdNonagri.UseAccessibleHeader = true;
                GrdNonagri.HeaderRow.TableSection = TableRowSection.TableHeader;


            }
            if (ds.Tables[0].Rows.Count > 0 || ds.Tables[1].Rows.Count > 0)
            {
                btnGenerate.Enabled = true;
            }
            else
            {
                btnGenerate.Enabled = false;
            }
            bool agrichk = false, nonagrichk = false;
            foreach (GridViewRow item in gvAGFinal.Rows)
            {
                CheckBox chkMain = (CheckBox)item.FindControl("chkpn");
                if (chkMain.Checked)
                {
                    chkMain.Enabled = false;
                }
                else
                {
                    agrichk = true;
                }

            }

            foreach (GridViewRow item in GrdNonagri.Rows)
            {
                CheckBox chkMain = (CheckBox)item.FindControl("chknonpn");
                if (chkMain.Checked)
                {
                    chkMain.Enabled = false;
                }
                else
                {
                    nonagrichk = true;
                }
            }

            if (agrichk || nonagrichk)
            {
                btnGenerate.Enabled = true;
            }
            else
            {
                btnGenerate.Enabled = false;
            }
        }
        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ddlVillage.Items.Clear();
                BindMandal();

            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindVillages();
                pnlform.Visible = false;
                //  BindGrids();
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void gvAGFinal_PreRender(object sender, EventArgs e)
        {
            if (gvAGFinal.Rows.Count > 0)
            {
                gvAGFinal.UseAccessibleHeader = true;
                gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void GrdNonagri_PreRender(object sender, EventArgs e)
        {
            if (GrdNonagri.Rows.Count > 0)
            {
                GrdNonagri.UseAccessibleHeader = true;
                GrdNonagri.HeaderRow.TableSection = TableRowSection.TableHeader;
                GrdNonagri.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void ddlVillage_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindSurvey();
            BindGrids();


        }

        [WebMethod(EnableSession = true)]
        public static string GeneratePNs(List<string> lstagri, List<string> lstnonagri, string appid, string idk, string userid)
        {
            string pid = "", n = "";
            try
            {

                UsersBAL ub = new UsersBAL();
                DataTable adt = new DataTable();
                adt.Columns.Add("Agri_Child_ID");

                DataTable nadt = new DataTable();
                nadt.Columns.Add("NonAgri_Child_ID");
                foreach (string item in lstagri)
                {
                    DataRow dr = adt.NewRow();
                    dr["Agri_Child_ID"] = item;
                    adt.Rows.Add(dr);
                }

                foreach (string item in lstnonagri)
                {
                    DataRow dr = nadt.NewRow();
                    dr["NonAgri_Child_ID"] = item;
                    nadt.Rows.Add(dr);
                }
                DataTable res = ub.Save_GenPN18ACT_Consent(adt, nadt);
                if (res.Rows.Count > 0)
                {
                    pid = res.Rows[0]["PNID"].ToString();
                    //// string path = GeneratePdfs(appid, pid);
                    //n = GeneratePdfsFinal(appid, pid);
                    //ub.Save_PNPAth18ACT_Consent(appid, pid, n, n, userid, idk);

                    return "Saved$$" + pid;
                }



            }
            catch (Exception ex)
            {
                string data = appid + "," + pid + "," + userid + "," + idk + "," + n;
                SignBAL sbal = new SignBAL();
                sbal.Insert_Errors_UI(userid, "PNSelection18ACTConsent.aspx", ex.Message, data);
                return "Failed$$" + ex.Message;

            }
            return "Failed$$" + "Fail";

        }
        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            UsersBAL ub = new UsersBAL();
            try
            {
                DataTable adt = new DataTable();
                adt.Columns.Add("Agri_Child_ID");

                DataTable nadt = new DataTable();
                nadt.Columns.Add("NonAgri_Child_ID");
                int i = 0, j = 0;

                foreach (GridViewRow item in gvAGFinal.Rows)
                {
                    CheckBox chkMain = (CheckBox)item.FindControl("chkpn");
                    HiddenField hpnflag = (HiddenField)item.FindControl("hdnpnfagagri");
                    if (chkMain.Checked && hpnflag.Value == "N")
                    {
                        HiddenField hd = (HiddenField)item.FindControl("hdnidkagri");
                        DataRow dr = adt.NewRow();
                        dr["Agri_Child_ID"] = hd.Value;
                        adt.Rows.Add(dr);
                        i++;
                    }
                }
                foreach (GridViewRow item in GrdNonagri.Rows)
                {
                    CheckBox chkMain = (CheckBox)item.FindControl("chknonpn");
                    HiddenField hpnflag = (HiddenField)item.FindControl("hdnpnfagnonagri");
                    if (chkMain.Checked && hpnflag.Value == "N")
                    {
                        HiddenField hd = (HiddenField)item.FindControl("hdnidknonagri");
                        DataRow dr = nadt.NewRow();
                        dr["NonAgri_Child_ID"] = hd.Value;
                        nadt.Rows.Add(dr);
                        j++;
                    }
                }

                if (i > 0 || j > 0)
                {
                    DataTable res = ub.Save_GenPN18ACT(adt, nadt);
                    if (res.Rows.Count > 0)
                    {
                        string pid = res.Rows[0]["PNID"].ToString();
                        // string path=  GeneratePdfs(hfappid.Value, pid);
                        string n = GeneratePdfsFinal(hfappid.Value, pid);
                        //  System.IO.File.Copy(path, n);
                        ub.Save_PNPAth18ACT(hfappid.Value, pid, n, n, hfuserid.Value, hdnidk.Value);

                        string url = "/APRR/Views/Form6ADoc18ACT.aspx?" + QStringEncDecrypt.Encrypt("PNID=" + pid.Trim() + "&PID=" + hfappid.Value);
                        h1Doc.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + n);
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','PN Generated Successfully','success');", true);
                        BindGrids();
                        h1Doc.Visible = true;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please Check Atleast one Record','error');", true);
                }
            }
            catch (Exception)
            {

                throw;
            }
        }


        public string GenerateFormFPdfSSRS(string pid, string pnid)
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
                    DataSet dtData = objbal.Get_Form6A18ACT_Consent(pid);
                    string qrpath = QRCodeGeneration(pnid, pid, dtData.Tables[0].Rows[0]["DistName"].ToString(), gen.ToString());
                    string strReportName = ""; strReportName = "FormC_C"; //strReportName = "test1"; 
                    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                    ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                    ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                    ReportParameter[] parms = new ReportParameter[3];

                    parms[0] = new ReportParameter("projectID", hfappid.Value);
                    parms[1] = new ReportParameter("PNID", pnid);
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
        private string QRCodeGeneration(string PNID, string appid, string dist, string url)
        {
            string path = string.Empty;
            try
            {
                if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid))
                {
                    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid);
                }
                path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid + "\\" + PNID + "QR.jpeg";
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
        protected void btnnext_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/Form6A.aspx");

        }
        public static string GeneratePdfs(string pid, string pnid)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + pnid + ".pdf";
            bool result = false;
            string url = string.Empty;
            string CDate = DateTime.Now.ToString();
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + pid))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + pid);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormVIdynamic.aspx?pnid=" + pnid + "&pid=" + pid;// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid;// + RcNo + Date;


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
                        p.StartInfo.Arguments = switches + " " + url + " " + pnid + ".pdf";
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


        public static string GeneratePdfsFinal(string pid, string pnid)
        {
            bool result = false;
            string fpath = "";
            try
            {
                string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\" + pnid + "_Consent_Final.pdf";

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
        protected void ddlRSRSurveyNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindGrids();
            }
            catch (Exception)
            {

                throw;
            }



        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            UsersBAL ub = new UsersBAL();
            try
            {
                if (hdnpnid.Value != "")
                {
                    string path = GenerateFormFPdfSSRS(hfappid.Value, hdnpnid.Value);
                    ub.Save_PNPAth18ACT_Consent(hfappid.Value, hdnpnid.Value, path, path, hfuserid.Value, hdnidk.Value);
                    BindGrids();
                    h1Doc.Visible = true;
                    h1Doc.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + path);
                }
                //BindGrids();
                //h1Doc.Visible = true;
                //h1Doc.NavigateUrl = hdnurl.Value;
            }
            catch (Exception)
            {

                throw;
            }

        }
    }
}