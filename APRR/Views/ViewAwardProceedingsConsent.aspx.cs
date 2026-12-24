using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class ViewAwardProceedingsConsent : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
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
                        panelAward.Visible = false;
                        BindProject();
                    }
                }
            }
            catch (Exception)
            {

            }
        }
        #region DropDowns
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
                    dtReq = objbal.Get_ProjectName_PN_FORME_AwardConsent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString());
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
        #endregion
        #region ChangedEvents
        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00")
                {
                    BindReq();
                    ddlfromc.Items.Clear();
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
                }
                else
                {
                    ddlfromc.Items.Clear();
                }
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
        }
        protected void ddlSurveyNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00" && ddlSurveyNo.SelectedValue.ToString() != "00")
            {
                panelAward.Visible = true;
                Get_AwardGenerationDetailsConsent(rbtnlstAGNonAG.SelectedValue.Trim(), ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), ddlfromc.SelectedValue.Trim());
            }
            else
            {
                panelAward.Visible = false;
            }
        }

        protected void ddlfromc_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00")
            {
                BindSurveyNos();
                //  panelAward.Visible = true;
                //  Get_AwardGenerationDetails(rbtnlstAGNonAG.SelectedValue.Trim(), ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), ddlfromc.SelectedValue.Trim());
            }
            else
            {
                panelAward.Visible = false;
            }

        }
        #endregion
        public void BindSurveyNos()
        {
            try
            {
                DataTable dt = objbal.Get_Agri_NonAgri_FORM_G3_ViewAwardConsent(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString(), ddlfromc.SelectedValue.ToString());
                if (dt.Rows.Count > 0)
                {
                    //dt.Columns.Add("SuveryNowithextent", typeof(string), "[RSR_SurveyNo]+'|'+[AreaUnderRequisition]");

                    ddlSurveyNo.DataSource = dt;
                    ddlSurveyNo.DataTextField = "RSR_SurveyNo"; // ProjectID	Project_Name RSR_SurveyNo AreaUnderRequisition
                    ddlSurveyNo.DataValueField = "IDK";
                    ddlSurveyNo.DataBind();
                    //for (int i = 0; i < dt.Rows.Count; i++)
                    //{
                    //    ddlSurveyNo.Items.Add(dt.Rows[i]["COLUNA1"].ToString() + dt.Rows[i]["COLUNA2"].ToString() + dt.Rows[i]["COLUNA3"].ToString());
                    //    ddlSurveyNo.DataValueField = dt.Rows[i]["COLUNA1"].ToString();

                    //}
                }
                ddlSurveyNo.Items.Insert(0, new ListItem("Select", "00"));
            }
            catch (Exception)
            {
            }
        }
        protected void Get_AwardGenerationDetailsConsent(string LandType, string ProjectID, string ReqNo, string PNID)
        {
            try
            {
                DataSet dtDLNC = new DataSet();
                UsersBAL objBal = new UsersBAL();
                dtDLNC = objBal.Get_AwardGenerationDetailsConsent(LandType, ProjectID, ReqNo, PNID, ddlSurveyNo.SelectedValue.ToString());
                if (dtDLNC.Tables[0].Rows.Count > 0)
                {
                    panelAward.Visible = true;
                    GridView1.DataSource = dtDLNC.Tables[0];
                    GridView1.DataBind();
                    GridView1.UseAccessibleHeader = true;
                    GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
                    GridView1.FooterRow.TableSection = TableRowSection.TableFooter;
                }
                else
                {
                    panelAward.Visible = true;
                    GridView1.DataSource = dtDLNC.Tables[0];
                    GridView1.DataBind();
                    GridView1.UseAccessibleHeader = true;
                    GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
                    GridView1.FooterRow.TableSection = TableRowSection.TableFooter;
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                UsersBAL bal = new UsersBAL();
                if (e.CommandName == "DownloadAward")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    // string idk = e.CommandArgument.ToString();
                    //string path = GenerateawardFormDPdfs(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedItem.Text, idk);
                    string path = GenerateawardFormDPdfs();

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
                        response.AddHeader("Content-Disposition", "attachment;filename=Award Proceedings_" + dt + ".pdf");
                        byte[] data = req.DownloadData(filePath);
                        response.BinaryWrite(data);
                        response.End();
                    }
                }
            }
            catch (Exception ex)
            {

            }

        }

        public string GenerateawardFormDPdfs()
        {
            string pattern = "[^a-zA-Z0-9]";
            RequestsBAL rbal = new RequestsBAL();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\" + ddlProject.SelectedValue.Trim() + "_" + ddlRequisition.SelectedValue.Trim() + "_" + ddlfromc.SelectedValue.Trim() + "_" + Regex.Replace(ddlSurveyNo.SelectedItem.Text.ToString(), pattern, "") + "Proceedings_Consent_" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\";
            if (!Directory.Exists(Filepath))
            {
                Directory.CreateDirectory(Filepath);
            }
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/AwargenerationDocConsent.aspx?type=" + rbtnlstAGNonAG.SelectedValue.ToString() + "&PID=" + ddlProject.SelectedValue.ToString() + "&Appid=" + ddlRequisition.SelectedValue.ToString() + "&PNID=" + ddlfromc.SelectedValue.ToString() + "&surveyno=" + ddlSurveyNo.SelectedValue.ToString();
                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\";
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

        protected void GridView1_PreRender(object sender, EventArgs e)
        {
            if (GridView1.Rows.Count > 0)
            {
                GridView1.UseAccessibleHeader = true;
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
                GridView1.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

       
    }
}