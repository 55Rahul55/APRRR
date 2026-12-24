using APRR.Utillities;
using BAL;
using DAL;
using Microsoft.Reporting.WebForms;
using QRCoder;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace APRR.Views
{
    public partial class FormFGeneration : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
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
                        hfuserid.Value = portalUser.UserID.ToString();
                        if (portalUser != null)
                        {

                        }
                        BindProject();

                    }
                }
            }
            catch (Exception)
            {

            }
        }

        public void BindProject()
        {
            try
            {
                DataTable dtProj = new DataTable();
                ddlProject.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    //  [Project_Name_Get_LAO_PN_FormD]   @did @UserID
                    //ProjectID	Project_Name   (@did @UserID
                    dtProj = objbal.Get_ProjectName_From_DConsent("", hfuserid.Value);
                    if (dtProj.Rows.Count > 0)
                    {
                        ddlProject.DataSource = dtProj;
                        ddlProject.DataTextField = "Project_Name"; // ProjectID	Project_Name 	Project_Name  ProjectID	Project_Name
                        ddlProject.DataValueField = "ProjectID";
                        ddlProject.DataBind();
                    }

                }
                ddlProject.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindReq()
        {
            try
            {
                DataTable dtReq = new DataTable();
                ddlRequisition.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_RegNo_FORME_Consent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), "");
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlRequisition.DataSource = dtReq;
                        ddlRequisition.DataTextField = "Requisition_Number"; // ProjectID	Project_Name
                        ddlRequisition.DataValueField = "Requisition_Number";
                        ddlRequisition.DataBind();
                    }
                }
                ddlRequisition.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }

        public void BindFormc()
        {
            try
            {
                DataTable dtReq = new DataTable();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_PN_FORME_Consent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString());
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlfromc.DataSource = dtReq;
                        ddlfromc.DataTextField = "Form_C_Number"; // ProjectID	Project_Name
                        ddlfromc.DataValueField = "Form_C_Number";
                        ddlfromc.DataBind();
                    }
                }
                ddlfromc.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }

        public void BindGrid()
        {
            if (rbtnlstAGNonAG.SelectedValue.ToString() != "" && ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00")
            {
                DataTable dt = objbal.Get_Agri_NonAgri_FORM_F(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString(), ddlfromc.SelectedValue.ToString());
                if (dt.Rows.Count > 0)
                {
                    btnGenerate.Visible = true;
                    gvAGFinal.DataSource = dt;
                    gvAGFinal.DataBind();
                    pnlform.Visible = true;
                    foreach (GridViewRow item in gvAGFinal.Rows)
                    {
                        CheckBox chkMain = (CheckBox)item.FindControl("chkpn");
                        if (chkMain.Checked)
                        {
                            chkMain.Enabled = false;
                        }
                    }
                }
                else
                {
                    btnGenerate.Visible = false;
                    gvAGFinal.DataSource = dt;
                    gvAGFinal.DataBind();
                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                    pnlform.Visible = true;
                }
            }
            else
            {
                pnlform.Visible = false;
            }
        }
        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00")
                {
                    BindReq();
                    ddlfromc.Items.Clear();
                    pnlform.Visible = false;
                }
            }
            catch (Exception)
            {


            }
        }

        protected void ddlRequisition_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00")
                {
                    ddlfromc.Items.Clear();
                    BindFormc();
                    pnlform.Visible = false;
                }
                else
                {
                    pnlform.Visible = false;
                }
                //  BindGrid();

            }
            catch (Exception ex)
            {


                throw;
            }
        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlRequisition.Items.Clear();
            ddlfromc.Items.Clear();
            pnlform.Visible = false;
        }

        protected void lnkdownload_Click(object sender, EventArgs e)
        {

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

        //protected void gvAGFinal_RowCommand(object sender, GridViewCommandEventArgs e)
        //{
        //    try
        //    {
        //        UsersBAL bal = new UsersBAL();
        //        if (e.CommandName == "Downloadforme")
        //        {

        //            GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
        //            string idk = e.CommandArgument.ToString();
        //            string path = GenerateFormDPdfs(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedItem.Text, idk);


        //            if (path != string.Empty)
        //            {
        //                string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
        //                WebClient req = new WebClient();
        //                HttpResponse response = HttpContext.Current.Response;
        //                string filePath = path;
        //                response.Clear();
        //                response.ClearContent();
        //                response.ClearHeaders();
        //                response.Buffer = true;
        //                response.AddHeader("Content-Disposition", "attachment;filename=FormE1_" + dt + ".pdf");
        //                byte[] data = req.DownloadData(filePath);
        //                response.BinaryWrite(data);
        //                response.End();
        //            }
        //        }
        //        if (e.CommandName == "acceptence")
        //        {
        //            GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
        //            string idk = e.CommandArgument.ToString();
        //            DataTable res = bal.UpdateAcceptence(idk, rbtnlstAGNonAG.SelectedValue.ToString());
        //            if (res.Rows[0][0].ToString() == "1")
        //            {
        //                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Acceptance Submitted Successfully!','success');", true);
        //                BindGrid();
        //            }
        //            else
        //            {
        //                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Failed to Submit!','success');", true);
        //                BindGrid();
        //            }

        //        }

        //    }
        //    catch (Exception ex)
        //    {


        //    }
        //}

        public static string GenerateFormFPdfs(string pid, string appid, string type, string DDID,string PNID)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + DDID.Trim() + "&ty=FormF");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID +"\\"+ "FormF"+"\\"+ "FormF" + "_" + type + "_" + DDID +"_"+ dt+ ".pdf";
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
                    url = "http://localhost/Views/FormFDoc.aspx?DDID=" + DDID + "&type=" + type+ "&PNID=" + PNID + "&appid=" + appid+ "&url="+ gen.ToString();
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

        protected void ddlfromc_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindGrid();
            }
            catch (Exception)
            {


            }
        }


        [WebMethod(EnableSession = true)]
        public static string GenerateDDs(List<string> lstagri, string pnid,  string Pid,string Userid, string Appid,string rdtype)
        {
            try
            {

                UsersBAL ub = new UsersBAL();
                DataTable adt = new DataTable();
                adt.Columns.Add("Agri_NonAgri_LAO_ChildID");
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
              
                int i = 0, j = 0;
                foreach (string item in lstagri)
                {
                    DataRow dr = adt.NewRow();
                    dr["Agri_NonAgri_LAO_ChildID"] = item;
                    adt.Rows.Add(dr);
                }

              
                DataTable res = ub.Save_FormF(Pid, Appid,pnid,adt,Userid, rdtype);
                if (res.Rows.Count > 0)
                {
                    if (res.Rows[0]["Msg"].ToString() == "Updated")
                    {
                        string Autoddid = res.Rows[0]["DDID"].ToString();
                        string type = rdtype;
                       //string path=   GenerateFormFPdfs(Pid, Appid, rdtype, Autoddid,pnid);
                       // if (path!="")
                       // {
                       //     ub.Update_FormF(Autoddid, Pid, Appid, path, Userid, pnid);
                            return "Saved$$" + Autoddid ;

                       //     //  return "Saved$$"+ Autoddid + "$$" + "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + path);

                       // }
                       // else
                       // {
                       //     return "Failed$$" + "Fail";
                       // }
                        // string path = GeneratePdfs(Pid, Did,pnid, idk, Autoddid);
                        //string Finalpath = GenerateFinalPdfs(Pid, Did, pnid, idk, Autoddid, Appid);

                        //string FinalpathTelugu = GenerateFinalPdfsTelugu(Pid, Did, pnid, idk, Autoddid, Appid);

                        //  ub.Save_FormF(Appid, Autoddid, pnid);
                        //if (Finalpath != "")
                        //{
                        //    return "Saved$$" + "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Finalpath);
                        //}
                        //else
                        //{
                        //    return "Failed$$" + "Fail";
                        //}
                    }
                }
            }
            catch (Exception)
            {

                return "Failed$$" + "Fail";
            }



            return "Failed$$" + "Fail";
        }
        private string QRCodeGeneration(string PNID, string url, string pid, string appid, string type)
        {
            string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\" + "FormFQR.jpeg";
            try
            {
                if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\"))
                {
                    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\");
                }

                DataSet dtData = new DataSet();
                dtData = objbal.Get_Form6A18ACT_Consent(appid);

                //string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + PNID.Trim() + "&ty=FormD");
                // Uri gen = new Uri(websiteurl);
                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);


                ObjQR = ObjMain.CreateQrCode("Form-C No :" + PNID.Trim() + "\n" + "District Name :" + dtData.Tables[0].Rows[0]["DistName"].ToString().ToUpper() + "\n" + "Click Below URL" + "\n" + url, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                using (MemoryStream stream = new MemoryStream())
                {
                    //  imgqr.
                    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                    // imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                    if (File.Exists(path))
                    {
                        File.Delete(path);
                    }

                    imgBit.Save(path);
                    stream.Close();
                    return path;
                }
                return path;


            }
            catch (Exception)
            {

                throw;
            }
        }
        public  string GenerateFormFPdfSSRS(string pid, string appid, string type, string DDID, string PNID)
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
                  string qrpath=  QRCodeGeneration(ddlfromc.SelectedValue.ToString(), gen.ToString(), ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString());
                    string strReportName = ""; strReportName = "FormF"; //strReportName = "test1"; 
                    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                    ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                    ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                    ReportParameter[] parms = new ReportParameter[5];

                    parms[0] = new ReportParameter("DDID", hdnddid.Value);
                    parms[1] = new ReportParameter("RegID", ddlRequisition.SelectedValue.ToString());
                    parms[2] = new ReportParameter("Form_C_ID", ddlfromc.SelectedValue.ToString());
                    parms[3] = new ReportParameter("type", rbtnlstAGNonAG.SelectedValue.ToString());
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
        protected void Button1_Click(object sender, EventArgs e)
        {
            UsersBAL ub = new UsersBAL();
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + hdnddid.Value.Trim() + "&ty=FormF");
            Uri gen = new Uri(websiteurl);
             string path = GenerateFormFPdfSSRS(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString(), hdnddid.Value, ddlfromc.SelectedValue.ToString());
            if (path != "")
            {
                ub.Update_FormF(hdnddid.Value.Trim(), ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), path, hfuserid.Value, ddlfromc.SelectedValue.ToString());


                //  return "Saved$$"+ Autoddid + "$$" + "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + path);

            }
            else
            {
             
            }
            BindGrid();
          
            h1Doc.Visible = true;
            h1Doc.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + path);
        }

        protected void btnnext_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }
    }
}