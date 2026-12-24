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
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class PNSelection : System.Web.UI.Page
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
                            hfappid.Value= QueryStringparameters[1].Split('=')[1].ToString().Trim();
                            hdnidk.Value = QueryStringparameters[2].Split('=')[1].ToString().Trim();
                            DistID= QueryStringparameters[3].Split('=')[1].ToString().Trim();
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

                dtDist = objbal.GetProjectsLAO(hfuserid.Value.Trim(), hfrole.Value.Trim());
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
                dtMandal = objbal.Get_Mandal_PN(ddlDistrict.SelectedValue.Trim(),hfregid.Value,hfappid.Value);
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
                DataTable dtvill = objbal.Get_Village_PN(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim(),hfregid.Value, hfappid.Value);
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
                DataTable dtvill = objbal.Get_Form6A_Survey(hfappid.Value.Trim());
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
            ds = ub.Get_Form6A_PN(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlRSRSurveyNo.SelectedValue.ToString(),ddlProjectName.SelectedValue.ToString(),hfappid.Value);
            if (ds.Tables[0].Rows.Count>0)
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
                LinkButton lnk = (LinkButton)item.FindControl("lnksubmitremarkagri");
                TextBox txtremarks = (TextBox)item.FindControl("txtremarks");
                if (chkMain.Checked)
                {
                    chkMain.Enabled = false;
                    lnk.Visible = false;
                    txtremarks.Enabled = false;
                }
                else
                {
                    agrichk = true;
                    lnk.Visible = true;
                    txtremarks.Enabled = true;
                }

            }
           
            foreach (GridViewRow item in GrdNonagri.Rows)
            {
                CheckBox chkMain = (CheckBox)item.FindControl("chknonpn");
                LinkButton lnk = (LinkButton)item.FindControl("lnksubmitremarknonagri");
                TextBox txtremarks = (TextBox)item.FindControl("txtremarks");
                if (chkMain.Checked)
                {
                    chkMain.Enabled = false;
                    lnk.Visible = false;
                    txtremarks.Enabled = false;
                }
                else
                {
                    nonagrichk = true;
                    lnk.Visible = true;
                    txtremarks.Enabled = true;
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

        [WebMethod(EnableSession =true)]
        public static string GeneratePNs(List<string> lstagri,List<string> lstnonagri,string appid,string idk,string userid)
        {
            string pid = "",n="",telugupath="";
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
                DataTable res = ub.Save_GenPN(adt, nadt);
                if (res.Rows.Count > 0)
                {
                    pid = res.Rows[0]["PNID"].ToString();
                   // string path = GeneratePdfs(appid, pid);
                     n = GeneratePdfsFinal(appid, pid);
                    telugupath= GeneratePdfsFinalTelugu(appid, pid);
                    ub.Save_PNPAth(appid, pid, n, n, userid, idk, telugupath);

                    return "Saved$$" + "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + n);
                }
                
            }
            catch (Exception ex)
            {
                string data = appid + "," + pid + "," + userid+","+ idk+","+n;
                SignBAL sbal = new SignBAL();
                sbal.Insert_Errors_UI(userid, "PNSelection.aspx", ex.Message, data);
                return "Failed$$"+ex.Message;
               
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
                int i = 0,j=0;
             
                foreach (GridViewRow item in gvAGFinal.Rows)
                {
                    CheckBox chkMain = (CheckBox)item.FindControl("chkpn");
                    HiddenField hpnflag = (HiddenField)item.FindControl("hdnpnfagagri");
                    if (chkMain.Checked && hpnflag.Value=="N")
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
              
                if (i>0 || j>0)
                {
                    DataTable res = ub.Save_GenPN(adt, nadt);
                    if (res.Rows.Count>0)
                    {
                        string pid = res.Rows[0]["PNID"].ToString();
                       // string path=  GeneratePdfs(hfappid.Value, pid);
                        string n = GeneratePdfsFinal(hfappid.Value, pid);
                      string  telugupath = GeneratePdfsFinalTelugu(hfappid.Value, pid);
                        //  System.IO.File.Copy(path, n);
                        ub.Save_PNPAth(hfappid.Value, pid, n,n,hfuserid.Value,hdnidk.Value,telugupath);
                      
                        string url = "/APRR/Views/Form6ADoc.aspx?" + QStringEncDecrypt.Encrypt("PNID=" + pid.Trim()+"&PID="+ hfappid.Value);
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




        protected void btnnext_Click(object sender, EventArgs e)
        {
            Response.Redirect("/APRR/Views/Form6A.aspx");

        }
        public static string GeneratePdfs(string pid, string pnid)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid + "\\" + pnid + ".pdf";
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
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormVIdynamic.aspx?pnid=" + pnid + "&pid=" + pid;// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid;// + RcNo + Date;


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
            
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid + "\\" + pnid + "_Final.pdf";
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
                    url = "http://localhost/Views/FormVIFinaldynamic.aspx?pnid=" + pnid + "&pid=" + pid+"&URL="+ gen.ToString();// + "&RcNo=" + RcNo + "&Date=" + Date;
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


        public static string GeneratePdfsFinalTelugu(string pid, string pnid)
        {

            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs"] + "\\" + pid + "\\" + pnid + "_TeluguFinal.pdf";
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
        protected void ddlRSRSurveyNo_SelectedIndexChanged(object sender, EventArgs e)
        {
           
                BindGrids();
            
           
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
      
            BindGrids();
            h1Doc.Visible = true;
            h1Doc.NavigateUrl = hdnurl.Value;
        }

        protected void gvAGFinal_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName== "updateremarks")
            {
                UsersBAL ubal = new UsersBAL();
                GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
               string remarks=   ((TextBox)row.FindControl("txtremarks")).Text;
                string idk = e.CommandArgument.ToString();

                ubal.UpdateRemarksAgrinonagri(idk, remarks, "AGRI");
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Remarks Updated Successfully','success');", true);
                BindGrids();
            }
        }

        protected void GrdNonagri_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "updateremarks")
            {
                UsersBAL ubal = new UsersBAL();
                GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                string remarks = ((TextBox)row.FindControl("txtremarks")).Text;
                string idk = e.CommandArgument.ToString();

                ubal.UpdateRemarksAgrinonagri(idk, remarks, "NONAGRI");
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Remarks Updated Successfully','success');", true);
                BindGrids();
            }
        }
    }

    public class AGri_Nongri
    {
        public List<string> Agriids { get; set; }

        public List<string> NonAgriids { get; set; }
    }
}