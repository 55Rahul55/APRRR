using APRR.Utillities;
using BAL;
using DAL;
using Microsoft.Reporting.WebForms;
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
    public partial class FormE1Generation : System.Web.UI.Page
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
                DataTable dt = objbal.Get_Agri_NonAgri_FORME(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString(), ddlfromc.SelectedValue.ToString());
                //DataTable dt = objbal.Get_Agri_NonAgri_FORME("CRR00299", "2023510", "1", "PN2023510001");
                if (dt.Rows.Count > 0)
                {
                    gvAGFinal.DataSource = dt;
                    gvAGFinal.DataBind();
                    pnlform.Visible = true;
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
            //BindGrid();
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

        protected void gvAGFinal_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                UsersBAL bal = new UsersBAL();
                if (e.CommandName == "Downloadforme")
                {

                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);

                    string idk = e.CommandArgument.ToString();
                    string path = GenerateFormDPdfs(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedItem.Text, idk);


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
                        response.AddHeader("Content-Disposition", "attachment;filename=FormE1_" + dt + ".pdf");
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

        public string GenerateFormDPdfs(string pid, string appid, string type, string idk)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pid.Trim() + "&ty=FormD");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + "FormE" + "_" + type + "_" + idk+ dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormEDoc.aspx?IDK=" + idk + "&type=" + rbtnlstAGNonAG.SelectedValue.ToString() + "&name=" + portalUser.UserName + "&appid=" + appid;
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



                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\";


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvert10mmborder.ConvertHtmlToPdf(url, fpath);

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

        public string GenerateFormESSRS(string pid, string appid, string type, string idk)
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
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\" + "FormE" + "_" + type + "_" + idk + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + pid + "\\" + appid + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    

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

        protected void gvAGFinal_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HiddenField hdnpathtelugu = (HiddenField)e.Row.FindControl("hdnIS_Accepted");
                if (hdnpathtelugu.Value == "Y")
                {
                    LinkButton hypnlinktelugu = (LinkButton)e.Row.FindControl("lnkacceptence");
                    TextBox txtremarks = (TextBox)e.Row.FindControl("txtremarks");
                    hypnlinktelugu.Text = "Accepted";
                    hypnlinktelugu.Enabled = false;
                    txtremarks.Enabled = false;
                }
                else
                {
                    LinkButton hypnlinktelugu = (LinkButton)e.Row.FindControl("lnkacceptence");
                    TextBox txtremarks = (TextBox)e.Row.FindControl("txtremarks");
                    txtremarks.Enabled = true;
                    hypnlinktelugu.Enabled = true;
                }
            }
        }


        [WebMethod]
        public static string UpdateRequests()
        {
            string Result = string.Empty;
            try
            {
                UsersBAL bal = new UsersBAL();
                DataTable dt = new DataTable();
                try
                {
                    string tdt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    string project = HttpContext.Current.Request.Form["project"];
                    string formcid = HttpContext.Current.Request.Form["formcid"];
                    string reqno = HttpContext.Current.Request.Form["reqno"];
                    string IDK = HttpContext.Current.Request.Form["IDK"];
                    string rbtnlstAGNonAG = HttpContext.Current.Request.Form["rbtnlstAGNonAG"];
                    string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + project + "//" + reqno + "//" + formcid + "//FormE//" + IDK;


                    if (!Directory.Exists(Filepath))
                    {
                        Directory.CreateDirectory(Filepath);
                    }
                    string filename = Filepath + "/" + "AcceptenceDocument_" +tdt+"_" + IDK+".pdf";
                    HttpPostedFile psfile = HttpContext.Current.Request.Files[0];
                    psfile.SaveAs(filename);


                    dt = bal.UpdateAcceptence(IDK, rbtnlstAGNonAG, filename,"");
                    Result = dt.Rows[0]["ID"].ToString();
                    //Result = result.Rows[0].ItemArray[0].ToString();
                }
                catch (Exception ex)
                {
                    ex.Message.ToString();
                }

            }

            catch (Exception ex)
            {
                ex.Message.ToString();
            }
            return Result;
        }

        //[WebMethod]
        //public static List<CLDashboardColumns> GetRequisitionsDashboard(string DistID)
        //{
        //    List<CLDashboardColumns> lst = new List<CLDashboardColumns>();
        //    //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
        //    string jsonResult = "";
        //    try
        //    {
        //        MenuBAL obj = new MenuBAL();
        //        DataSet dsBoard = new DataSet();
        //        dsBoard = obj.GetLAODashboardRequests(DistID);

        //        if (dsBoard.Tables[2].Rows.Count > 0)
        //        {

        //            foreach (DataRow row in dsBoard.Tables[2].Rows)
        //            {
        //                CLDashboardColumns lstparams = new CLDashboardColumns();

        //                //SNo Project_Name Agent_Dept_Name  DepartmentName EstimatedCostOfProject  Area_Agri_Land Area_NonAgri_Land     Date Status
        //                lstparams.SNO = row["SNo"].ToString();
        //                lstparams.ProjectName = row["Project_Name"].ToString();
        //                lstparams.SNO = row["SNo"].ToString();
        //                lstparams.ProjectName = row["Project_Name"].ToString();
        //                lstparams.SNO = row["SNo"].ToString();
        //                lstparams.ProjectName = row["Project_Name"].ToString();
        //                lstparams.SNO = row["SNo"].ToString();
        //                lstparams.ProjectName = row["Project_Name"].ToString();
        //                lst.Add(lstparams);
        //            }
        //        }

        //    }

        //    catch (Exception ex)
        //    {

        //        throw ex;
        //    }
        //    return lst;


        //}

        //public class CLDashboardColumns
        //{
        //    public string SNO { get; set; }
        //    public string PNID { get; set; }
        //    public string DDID { get; set; }
        //    public string ProjectName { get; set; }

        //    public string DistrictName { get; set; }

        //    public string MandalName { get; set; }
        //}



        //private string SaveFile(FileUpload file)
        //{
        //    string fileName;
        //    if (file.HasFile)
        //    {

        //        string ext = Path.GetExtension(file.PostedFile.FileName);
        //        if (ext.ToUpper() == ".PDF")
        //        {
        //            decimal size = Math.Round(((decimal)file.PostedFile.ContentLength / (decimal)1024), 2);
        //            if (size < 2048)
        //            {

        //                if (file.FileName != "")
        //                {

        //                    string cvpath = ConfigurationManager.AppSettings["Endorsement"] + "\\" ;


        //                    if (!Directory.Exists(cvpath))
        //                    {
        //                        Directory.CreateDirectory(cvpath);
        //                    }

        //                    //create the path to save the file to

        //                    fileName = Path.Combine(cvpath, file.FileName);
        //                    //save the file to our local path
        //                    file.SaveAs(fileName);
        //                }
        //            }
        //            else
        //            {
        //                ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Upload Document  Size Should be With in 2MB!');", true);
        //                return;
        //            }

        //        }
        //        else
        //        {
        //            ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Upload Document in PDF format only.');", true);
        //            return;
        //        }

        //    }
        //    else
        //    {
        //        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please Upload Document.');", true);
        //        return;

        //    }
        //}


    }
}