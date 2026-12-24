using APRR.Utillities;
using BAL;
using DAL;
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
    public partial class FormGGeneration : System.Web.UI.Page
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
                    dtReq = objbal.Get_ProjectName_RegNo_FORMG(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), "");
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
                    ddlfromc.Items.Clear();
                    dtReq = objbal.Get_ProjectName_FormC_FORMG(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString());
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

        //public void BindFormF()
        //{
        //    try
        //    {
        //        DataTable dtReq = new DataTable();

        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //        if (portalUser != null)
        //        {
        //            ddlformF.Items.Clear();
        //               dtReq = objbal.Get_ProjectName_FormC_DD(ddlProject.SelectedValue, hfuserid.Value,ddlfromc.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString());
        //            if (dtReq.Rows.Count > 0)
        //            {
        //                ddlformF.DataSource = dtReq;
        //                ddlformF.DataTextField = "DDID"; // ProjectID	Project_Name
        //                ddlformF.DataValueField = "DDID";
        //                ddlformF.DataBind();
        //            }
        //        }
        //        ddlformF.Items.Insert(0, new ListItem("Select", "00"));


        //    }
        //    catch (Exception)
        //    {


        //    }
        //}

        public void BindGrid()
        {
            if (rbtnlstAGNonAG.SelectedValue.ToString() != "" && ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00")
            {
                //  DataTable dt = objbal.Get_Agri_NonAgri_FORM_G(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString(), ddlfromc.SelectedValue.ToString(),ddlformF.SelectedValue.ToString());
                DataTable dt = objbal.Get_Agri_NonAgri_FORM_G(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString(), ddlfromc.SelectedValue.ToString(), "");
                if (dt.Rows.Count > 0)
                {
                  
                    gvAGFinal.DataSource = dt;
                    gvAGFinal.DataBind();
                    pnlform.Visible = true;
                    //foreach (GridViewRow item in gvAGFinal.Rows)
                    //{
                    //    CheckBox chkMain = (CheckBox)item.FindControl("chkpn");
                    //    if (chkMain.Checked)
                    //    {
                    //        chkMain.Enabled = false;
                    //    }
                    //}
                }
                else
                {
                   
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
        protected void gvAGFinal_PreRender(object sender, EventArgs e)
        {
            if (gvAGFinal.Rows.Count > 0)
            {
                gvAGFinal.UseAccessibleHeader = true;
                gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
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



        protected void ddlfromc_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (rbtnlstAGNonAG.SelectedValue.ToString() != "" && ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00")
            {
                BindGrid();
            }

        }

        protected void ddlformF_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (rbtnlstAGNonAG.SelectedValue.ToString() != "" && ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00" )
                {
                    BindGrid();
                }
            }
            catch (Exception)
            {


            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            BindGrid();
            //h1Doc.Visible = true;
            //h1Doc.NavigateUrl = hdnurl.Value;
        }

        protected void btnnext_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }

        //[WebMethod(EnableSession = true)]
        //public static string GenerateDDs(List<string> lstagri, string pnid, string Pid, string Userid, string Appid, string rdtype,string DDID)
        //{
        //    try
        //    {

        //        UsersBAL ub = new UsersBAL();
        //        DataTable adt = new DataTable();
        //        adt.Columns.Add("Agri_NonAgri_LAO_ChildID");
        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

        //        int i = 0, j = 0;
        //        foreach (string item in lstagri)
        //        {
        //            DataRow dr = adt.NewRow();
        //            dr["Agri_NonAgri_LAO_ChildID"] = item;
        //            adt.Rows.Add(dr);
        //        }
        //        Random rd = new Random();
        //        string Formgid ="FG"+ rd.Next(00000, 99999).ToString("D8");

        //        DataTable res = ub.Save_FormG(Pid, Appid, pnid, adt, Userid, rdtype, DDID, Formgid);
        //        if (res.Rows.Count > 0)
        //        {
        //            if (res.Rows[0]["Msg"].ToString() == "Updated")
        //            {
        //                string Autoddid = res.Rows[0]["DDID"].ToString();
        //                string type = rdtype;
        //                string path = GenerateFormGPdfs(Pid, Appid, rdtype, pnid , Formgid);
        //                if (path != "")
        //                {
        //                    ub.Update_FormG(DDID, Formgid, path);
        //                    return "Saved$$" + "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + path);

        //                }
        //                else
        //                {
        //                    return "Failed$$" + "Fail";
        //                }
        //                // string path = GeneratePdfs(Pid, Did,pnid, idk, Autoddid);
        //                //string Finalpath = GenerateFinalPdfs(Pid, Did, pnid, idk, Autoddid, Appid);

        //                //string FinalpathTelugu = GenerateFinalPdfsTelugu(Pid, Did, pnid, idk, Autoddid, Appid);

        //                //  ub.Save_FormF(Appid, Autoddid, pnid);
        //                //if (Finalpath != "")
        //                //{
        //                //    return "Saved$$" + "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Finalpath);
        //                //}
        //                //else
        //                //{
        //                //    return "Failed$$" + "Fail";
        //                //}
        //            }
        //        }
        //    }
        //    catch (Exception)
        //    {

        //        return "Failed$$" + "Fail";
        //    }



        //    return "Failed$$" + "Fail";
        //}


        public  string GenerateFormGPdfs(string pid, string appid, string type, string PNID,string IDK)
        {
            string ddt = DateTime.Now.ToString("dd_MM_yyyy");
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + IDK.Trim() + "&ty=FormG");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormG1" + "\\" + "FormG1" + "_" + type + "_" + IDK+ "_" + ddt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormG1" + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormG1" + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormGDoc.aspx?PID="+pid+"&type=" + rbtnlstAGNonAG.SelectedValue.ToString() + "&PNID=" + PNID + "&appid=" + appid + "&IDK=" + IDK + "&url=" + gen.ToString();
                  


                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormG1" + "\\";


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


        public string GenerateFormGPdfsSSRS(string pid, string appid, string type, string PNID, string IDK)
        {
            string ddt = DateTime.Now.ToString("dd_MM_yyyy");
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + IDK.Trim() + "&ty=FormG");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormG1" + "\\" + "FormG1" + "_" + type + "_" + IDK + "_" + ddt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormG1" + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormG1" + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormGDoc.aspx?PID=" + pid + "&type=" + rbtnlstAGNonAG.SelectedValue.ToString() + "&PNID=" + PNID + "&appid=" + appid + "&IDK=" + IDK + "&url=" + gen.ToString();



                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + PNID + "\\" + "FormG1" + "\\";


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
        private string QRCodeGeneration(string PNID, string appid, string dist, string url)
        {
            string path = string.Empty;
            try
            {
                if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid))
                {
                    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid);
                }
                path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"].ToString() + "\\" + appid + "\\" + PNID + "FormGQR.jpeg";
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
        protected void gvAGFinal_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                UsersBAL bal = new UsersBAL();
                if (e.CommandName == "Downloadforme")
                {

                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);

                    string idk = e.CommandArgument.ToString();
                    string path = GenerateFormGPdfs(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedItem.Text,ddlfromc.SelectedValue.ToString(),idk);


                    if (path != string.Empty)
                    {
                        string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                        WebClient req = new WebClient();
                        HttpResponse response = HttpContext.Current.Response;
                        string filePath = path;
                        response.Clear();
                        response.ClearContent();
                        response.ClearHeaders();
                        response.Buffer = true;
                        response.AddHeader("Content-Disposition", "attachment;filename=FormGI_" + dt + ".pdf");
                        byte[] data = req.DownloadData(filePath);
                        response.BinaryWrite(data);
                        response.End();
                    }
                }
                // if (e.CommandName == "acceptence")
                //{

                //    Page.ClientScript.RegisterStartupScript( this.GetType(), "callFun", "confirmAccept()", true);
                //    if (hfConfirm.Value == "true")
                //    {
                //        string fileName;
                //        GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                //        string idk = e.CommandArgument.ToString();
                //        // FileUpload file = (FileUpload)gvAGFinal.FindControl("fpAcceptance");
                //        FileUpload file = row.FindControl("fpAcceptance") as FileUpload;
                //        if (file.HasFile)
                //        {

                //            string ext = Path.GetExtension(file.PostedFile.FileName);
                //            if (ext.ToUpper() == ".PDF")
                //            {
                //                decimal size = Math.Round(((decimal)file.PostedFile.ContentLength / (decimal)1024), 2);
                //                if (size < 1024)
                //                {

                //                    if (file.FileName != "")
                //                    {

                //                        string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedItem.Text + "//" + ddlRequisition.SelectedItem.Text + "//" + ddlfromc.SelectedItem.Text + "//" + idk;


                //                        if (!Directory.Exists(Filepath))
                //                        {
                //                            Directory.CreateDirectory(Filepath);
                //                        }

                //                        fileName = Path.Combine(Filepath, file.FileName);
                //                        file.SaveAs(fileName);
                //                        DataTable res = bal.UpdateAcceptence(idk, rbtnlstAGNonAG.SelectedValue.ToString(), fileName);
                //                        if (res.Rows[0][0].ToString() == "1")
                //                        {
                //                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Acceptance Submitted Successfully!','success');", true);
                //                            BindGrid();
                //                        }
                //                        else
                //                        {
                //                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Failed to Submit!','success');", true);
                //                            BindGrid();
                //                        }
                //                    }
                //                }
                //                else
                //                {
                //                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Please Upload Document  Size Should be With in 1MB!');", true);
                //                    return;
                //                }

                //            }
                //            else
                //            {
                //                ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Please Upload Document in PDF format only.');", true);
                //                return;
                //            }

                //        }
                //        else
                //        {
                //            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Please Upload Acceptance Document.');", true);
                //            return;

                //        }




                //    }

                //}
            }
            catch (Exception ex)
            {


            }
        }
    }
}