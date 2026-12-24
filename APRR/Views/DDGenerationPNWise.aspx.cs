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
    public partial class DDGenerationPNWise : System.Web.UI.Page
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
                        if (path.Contains("idk"))
                        {
                            //string rc = Request.QueryString["RCNO"];
                            //string qdate = Request.QueryString["Date"].ToString();
                          
                            //string Pid = Request.QueryString["Pid"];
                            //string Did = Request.QueryString["Did"];
                           
                            string[] QueryStringparameters = path.Split(new char[] { '&' });
                            if (QueryStringparameters != null)
                            {
                                hfddid.Value = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                             

                            }
                            if (portalUser != null)
                            {
                                hfuserid.Value = portalUser.UserID.ToString();
                                hfrole.Value = portalUser.RoleID.ToString();
                                ProjectID = portalUser.UserID.ToString();
                                DistID = portalUser.District_ID;
                                
                                // hfddid.Value = Session["DDIDK"].ToString();
                            }
                            BindProjects(DistID);

                            BindDistricts();

                            ddlDistrict.ClearSelection();
                            ddlDistrict.Items.FindByValue(DistID).Selected = true;
                            ddlDistrict.Enabled = false;
                        }
                      
                     

                    }
                }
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

        public void BindProjects(string did)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable fdt = new DataTable();
                fdt.Columns.Add("ProjectID");
                fdt.Columns.Add("Project_Name");
                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectsLAODD(did, hfuserid.Value);
                if (dtDist.Rows.Count > 0)
                {
                    //foreach (DataRow dr in dtDist.Rows)
                    //{
                    //   DataSet ds=  objbal.GetProjectsValidationDD(did, dr["ProjectID"].ToString());
                    //    if (ds.Tables[0].Rows[0]["flag"].ToString()=="Y")
                    //    {
                    //        fdt.Rows.Add(dr["ProjectID"].ToString(),dr["Project_Name"].ToString());
                    //    }
                    //}
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));
         
           

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindAppids()
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL ub = new UsersBAL();
                    DataSet ads = ub.GET_APPNO_DD(ddlProjectName.SelectedValue.ToString(), hfuserid.Value, portalUser.District_ID);
                    if (ads.Tables[0].Rows.Count > 0)
                    {
                        if (ads.Tables[0].Rows.Count > 0)
                        {
                            ddlappno.DataSource = ads.Tables[0];
                            ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                            ddlappno.DataValueField = "Registration_ID";
                            ddlappno.DataBind();
                        }
                        ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                    }
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString()!="00")
            {
                BindAppids();
            }
            //try
            //{
            //    if (ddlProjectName.SelectedValue.ToString() != "00")
            //    {
            //        UsersBAL objbal = new UsersBAL();
            //        DataTable dtDist = new DataTable();
            //        dtDist= objbal.GetLAODD(hfuserid.Value, ddlProjectName.SelectedValue.ToString(),ddlDistrict.SelectedValue.ToString());
            //        if (dtDist.Rows.Count>0)
            //        {
            //            pnlpns.Visible = true;
            //            gvPNLAO.DataSource = dtDist;
            //            gvPNLAO.DataBind();
            //        }
            //        else
            //        {
            //            pnlpns.Visible = true;
            //            gvPNLAO.DataSource = dtDist;
            //            gvPNLAO.DataBind();
            //        }
            //    }
            //}
            //catch (Exception ex)
            //{

            //    throw;
            //}
          
        }

        protected void gvPNLAO_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnpath");
                if (Recivedstatus.Value != "")
                {
                    HyperLink hypnlink = (HyperLink)e.Row.FindControl("hypnlink");
                    hypnlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Recivedstatus.Value); ;
                }
            }
        }

        protected void gvPNLAO_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    hfpnid.Value = tid;
                    h1Doc.Visible = false;
                    BindGrids();
                }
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
          
            ds = ub.Get_DD_PN(hfpnid.Value);
            if (ds!=null)
            {
               
                pnllaorecords.Visible = true;
                if (ds.Tables[1].Rows.Count > 0)
                {
                    gvAGFinal.DataSource = ds.Tables[1];
                    gvAGFinal.DataBind();
                   btnGenerate.Visible = true;
                }
                else
                {
                    gvAGFinal.DataSource = ds.Tables[1];
                    gvAGFinal.DataBind();
                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                if (ds.Tables[2].Rows.Count > 0)
                {
                    GrdNonagri.DataSource = ds.Tables[2];
                    GrdNonagri.DataBind();
                    btnGenerate.Visible = true;
                }
                else
                {
                    GrdNonagri.DataSource = ds.Tables[2];
                    GrdNonagri.DataBind();
                    GrdNonagri.UseAccessibleHeader = true;
                    GrdNonagri.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                foreach (GridViewRow item in gvAGFinal.Rows)
                {
                    CheckBox chkMain = (CheckBox)item.FindControl("chkpn");
                    if (chkMain.Checked)
                    {
                        chkMain.Enabled = false;
                    }
                }
                foreach (GridViewRow item in GrdNonagri.Rows)
                {
                    CheckBox chkMain = (CheckBox)item.FindControl("chknonpn");
                    if (chkMain.Checked)
                    {
                        chkMain.Enabled = false;
                    }
                }
            }
            else
            {
                pnllaorecords.Visible = false;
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
        public void clear()
        {
            ddlProjectName.ClearSelection();
            pnllaorecords.Visible = false;
            pnlpns.Visible = false;
        }
        //protected void btnGenerate_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        UsersBAL ub = new UsersBAL();
        //        DataTable adt = new DataTable();
        //        adt.Columns.Add("Agri_LAO_ChildID");

        //        DataTable nadt = new DataTable();
        //        nadt.Columns.Add("NonAgri_LAO_ChildID");
        //        int i = 0, j = 0;
        //        foreach (GridViewRow item in gvAGFinal.Rows)
        //        {
        //            CheckBox chkMain = (CheckBox)item.FindControl("chkpn");
        //            HiddenField hpnflag = (HiddenField)item.FindControl("hdnpnfagagri");
        //            if (chkMain.Checked && hpnflag.Value == "N")
        //            {
        //                HiddenField hd = (HiddenField)item.FindControl("hdnidkagri");
        //                DataRow dr = adt.NewRow();
        //                dr["Agri_LAO_ChildID"] = hd.Value;
        //                adt.Rows.Add(dr);
        //                i++;
        //            }
        //        }
        //        foreach (GridViewRow item in GrdNonagri.Rows)
        //        {
        //            CheckBox chkMain = (CheckBox)item.FindControl("chknonpn");
        //            HiddenField hpnflag = (HiddenField)item.FindControl("hdnpnfagnonagri");
        //            if (chkMain.Checked && hpnflag.Value == "N")
        //            {
        //                HiddenField hd = (HiddenField)item.FindControl("hdnidknonagri");
        //                DataRow dr = nadt.NewRow();
        //                dr["NonAgri_LAO_ChildID"] = hd.Value;
        //                nadt.Rows.Add(dr);
        //                j++;
        //            }
        //        }
        //        if (i > 0 || j > 0)
        //        {
                   
        //            DataTable res = ub.Save_GenDD(hfddid.Value, hfpnid.Value,adt,nadt,hfuserid.Value,"");
        //            if (res.Rows.Count > 0)
        //            {
                      

        //                if (res.Rows[0]["Msg"].ToString()== "Updated")
        //                {
                          
        //                    string Autoddid = res.Rows[0]["DDID"].ToString();
        //                    string path = GeneratePdfs(ddlProjectName.SelectedValue.ToString(), ddlDistrict.SelectedValue.ToString(),  hfpnid.Value, hfddid.Value, Autoddid);
        //                    string Finalpath = GenerateFinalPdfs(ddlProjectName.SelectedValue.ToString(), ddlDistrict.SelectedValue.ToString(), hfpnid.Value, hfddid.Value, Autoddid,ddlappno.SelectedValue.ToString());
        //                    ub.Save_DD(ddlappno.SelectedValue.ToString(), Autoddid, hfpnid.Value, path, Finalpath, hfuserid.Value, ddlDistrict.SelectedValue.ToString());
        //                    //  ub.Save_DDPAth(hfddid.Value, path, hfuserid.Value,ddlappno.SelectedValue.ToString());
        //                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','DD Generated Successfully','success');", true);
        //                     BindGrids();
                          
        //                    if (path!="")
        //                    {
        //                        h1Doc.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + path);
        //                        h1Doc.Visible = true;
        //                    }
                        
        //                }
        //                else
        //                {
        //                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Failed to Generate DD','error');", true);
        //                    clear();
        //                    return;
        //                }
                      
                     

        //                //string url = "/APRR/Views/Form6ADoc.aspx?" + QStringEncDecrypt.Encrypt("PNID=" + pid.Trim() + "&PID=" + hfappid.Value);
        //                //h1Doc.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + path); ;
                   
        //            }
        //        }
        //        else
        //        {
        //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please Check Atleast one Record','error');", true);
        //        }
        //    }
        //    catch (Exception )
        //    {


        //        throw;
        //    }
        //}
        public static string GeneratePdfs(string Pid, string Did,string PNID,string idk,string Autoddid)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRDDEntryDOC"] + "\\" + PNID + "\\" + Autoddid+"_"+PNID+"_" + dt + ".pdf";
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
                    url = "http://localhost/Views/DraftForm.aspx?Pid=" + Pid + "&Did=" + Did+ "&PNID="+ PNID+ "&idk="+idk+ "&Autoddid="+ Autoddid;// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //url = "http://localhost/Views/DraftDeclaration.aspx?RCNO=" + RCNo + "&Date=" + Date + "&Pid=" + Pid + "&Did=" + Did;// + "&RcNo=" + RcNo + "&Date=" + Date;
                    //url = "http://localhost/Views/Form1.aspx?t=" + id;
                    //string strappno = "?RequestId=" + lblRcNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();
                    //DraftForm

                    string path = ConfigurationManager.AppSettings["APRRDDEntryDOC"] + "\\" + PNID;// + RcNo + Date;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "RR.exe";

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
                        p.StartInfo.Arguments = switches + " " + url + " " + Autoddid + "_" + PNID + "_" + dt + ".pdf";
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
                            //p.Close();
                            //result = false;
                        }
                    }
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

        public static string GenerateFinalPdfs(string Pid, string Did, string PNID, string idk, string Autoddid,string Appid)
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
        protected void btnnext_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }

        protected void ddlappno_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00")
                {
                    UsersBAL objbal = new UsersBAL();
                    DataTable dtDist = new DataTable();
                    dtDist = objbal.GetLAODD(hfuserid.Value, ddlappno.SelectedValue.ToString(), ddlDistrict.SelectedValue.ToString());
                    if (dtDist.Rows.Count > 0)
                    {
                        pnlpns.Visible = true;
                        gvPNLAO.DataSource = dtDist;
                        gvPNLAO.DataBind();
                    }
                    else
                    {
                        pnlpns.Visible = true;
                        gvPNLAO.DataSource = dtDist;
                        gvPNLAO.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            BindGrids();
            h1Doc.Visible = true;
            h1Doc.NavigateUrl = hdnurl.Value;
        }


        [WebMethod(EnableSession = true)]
        public static string GenerateDDs(List<string> lstagri, List<string> lstnonagri, string pnid, string idk,string Pid,string Did,string Userid,string Appid)
        {
            try
            {
             
                UsersBAL ub = new UsersBAL();
                DataTable adt = new DataTable();
                adt.Columns.Add("Agri_LAO_ChildID");
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable nadt = new DataTable();
                nadt.Columns.Add("NonAgri_LAO_ChildID");
                int i = 0, j = 0;
                foreach (string item in lstagri)
                {
                    DataRow dr = adt.NewRow();
                    dr["Agri_LAO_ChildID"] = item;
                    adt.Rows.Add(dr);
                }

                foreach (string item in lstnonagri)
                {
                    DataRow dr = nadt.NewRow();
                    dr["NonAgri_LAO_ChildID"] = item;
                    nadt.Rows.Add(dr);
                }
                DataTable res = ub.Save_GenDD(idk, pnid, adt, nadt, portalUser.UserID, "");
                if (res.Rows.Count > 0)
                {
                    if (res.Rows[0]["Msg"].ToString() == "Updated")
                    {
                        string Autoddid = res.Rows[0]["DDID"].ToString();
                       // string path = GeneratePdfs(Pid, Did,pnid, idk, Autoddid);
                        string Finalpath = GenerateFinalPdfs(Pid, Did, pnid, idk, Autoddid, Appid);

                        string FinalpathTelugu = GenerateFinalPdfsTelugu(Pid, Did, pnid, idk, Autoddid, Appid);

                        ub.Save_DD(Appid, Autoddid, pnid, Finalpath, Finalpath, Userid, Did, FinalpathTelugu);
                        if (Finalpath != "")
                        {
                            return "Saved$$" + "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Finalpath);
                        }
                        else
                        {
                            return "Failed$$" + "Fail";
                        }
                    }
                }
            }
            catch (Exception)
            {

                return "Failed$$" + "Fail";
            }



            return "Failed$$" + "Fail";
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




    }
}