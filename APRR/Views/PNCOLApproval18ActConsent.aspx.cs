using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace APRR.Views
{
    public partial class PNCOLApproval18ActConsent : System.Web.UI.Page
    {
        Appendix1Bal objbal = new Appendix1Bal();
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
                        string ProjectID = "", DistID = "", RegistrationID = "";
                        if (portalUser != null)
                        {


                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID.ToString();


                            BindProjects(DistID);
                            Bindtoken();
                            #region Dropdownbinding
                            if (Request.QueryString["?enc"] != null)
                            {
                                string Createdbyid = "";
                                string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                                string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                                string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                                RegistrationID = QueryStringparameters[0].Split('=')[1];
                                ProjectID = QueryStringparameters[1].Split('=')[1];
                                ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                                BindRequesition(ddlProjectName.SelectedValue.Trim());
                                ddlappno.Items.FindByValue(RegistrationID).Selected = true;
                                BindGrid();
                            }
                            #endregion
                        }


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void Bindtoken()
        {
            SignBAL sbal = new SignBAL();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

            if (portalUser.Sign_Flag == "Y")
            {
                hfSignEnable.Value = "Y";
            }
            else
            {
                hfSignEnable.Value = "N";
            }
            //  hfSignEnable.Value = ConfigurationManager.AppSettings["SignEnable"].ToString();
            DataTable dt = sbal.ValidateSign_Consent(hfuserid.Value, "");
            if (dt.Rows.Count > 0)
            {
                hdntokentype.Value = dt.Rows[0]["TokenType"].ToString();
            }
            else
            {
                hdntokentype.Value = "";
            }
        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            Updatestatus_Consent(ddlappno.SelectedValue.ToString(), "3", txtremarks.Text, "1");
            //RequestsBAL rbal = new RequestsBAL();
            //try
            //{
            //    string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //    string newfile = "", jcpath = "";
            //    string user = hfuserid.Value;
            //    string path = "";
            //    newfile = ddlappno.SelectedValue.ToString() + "_" + hfpnid.Value + "_" + dt + "_LAO_TO_COL_PN_Draft_Approvel_Notes.pdf";
            //    path = hdnfilepath.Value;
            //    string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //    path = AddDataToNewPageForward(path, n);
            //    bool res = rbal.UpdateCOLTOLAODRAFTPNstatus(ddlappno.SelectedValue.ToString(), txtremarks.Text, hfuserid.Value, path, hfpnid.Value);
            //    if (res)
            //    {
            //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','PN Approved & Forwarded to LAO Successfully','success');", true);
            //        Clear();
            //    }
            //}
            //catch (Exception ex)
            //{


            //}
        }
        protected string AddDataToNewPageForward(string opath, string newpath)
        {
            String pathin = opath;
            String pathout = newpath;
            FileInfo fi = new FileInfo(pathin);

            using (PdfReader reader = new PdfReader(pathin))
            {


                using (PdfStamper stamper = new PdfStamper(reader, new FileStream(pathout, FileMode.OpenOrCreate)))
                {


                    PdfPCell cell = null;
                    PdfPTable table = null;




                    iTextSharp.text.Rectangle rectangle = reader.GetPageSize(1);
                    int HfPgNumber = 1;
                    int pagenumbers = reader.NumberOfPages;
                    // stamper.InsertPage(Convert.ToInt16(pagenumbers), rectangle);
                    BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    PdfContentByte overContent = stamper.GetOverContent(pagenumbers);

                    overContent.SaveState();
                    overContent.BeginText();
                    //Set the font and size
                    iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                    iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                    ColumnText ct = new ColumnText(overContent);
                    ColumnText ct1 = new ColumnText(overContent);
                    ColumnText ct2 = new ColumnText(overContent);
                    iTextSharp.text.Font f = new iTextSharp.text.Font();
                    ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 480, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 410, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 400, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                    ct.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }
        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindRequesition(ddlProjectName.SelectedValue.Trim());
                pnlgrid.Visible = false;
                pnlremarks.Visible = false;
            }

        }

        protected void ddlapp_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindGrid();
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnflow.Value == "F")
            {
                txtremarks.Visible = true;

                pnlsign.Visible = false;
                txtremarks.Focus();
                if (hdnstatus.Value == "1" || hdnstatus.Value == "2")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                }
            }
            if (hdnflow.Value == "R")
            {

                if (hdnstatus.Value == "4" || hdnstatus.Value == "14")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                    pnlsign.Visible = false;
                    if (hdnstatus.Value == "4")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);
                    }
                    else if (hdnstatus.Value == "14")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidelaobutton('show');", true);
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);
                }

            }
        }

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

        }
        public void Bindremarks(string regid, string PNID)
        {
            RequestsBAL rbal = new RequestsBAL();
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionSignPN18Act_Consent(regid, DistId, PNID);
            if (hdnstatus.Value == "14" || hdnstatus.Value == "16" || hdnstatus.Value == "4")
            {

                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                            "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                        "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                                "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                            "</div> </div> </div> </div> <hr />";

                    }

                }
            }
            else if (hdnstatus.Value == "2" || hdnstatus.Value == "1")
            {
                DataSet ds1 = rbal.GetRequisionLAOtoCOPNDRAFTSign18ACT_Consent(regid, DistId, PNID);

                foreach (DataRow dr in ds1.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString().ToLower() == "lao")
                        {
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                             "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                         "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                                 "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                             "</div> </div> </div> </div> <hr />";
                            break;
                        }


                    }

                }


            }

            else if (hdnstatus.Value == "3")
            {
                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString().ToLower() == "col")
                        {
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                          "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                              "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                          "</div> </div> </div> </div> <hr />";
                            break;
                        }


                    }
                }
            }
            liremarks.Text = dynamictag;

        }
        protected void lnkback_Click(object sender, EventArgs e)
        {
            Clear();
        }
        public void Clear()
        {
            txtremarks.Text = "";
            ddlappno.Items.Clear();
            ddlappno.ClearSelection();
            ddlProjectName.ClearSelection();
            hdnpdfsigndata.Value = "";
            hdnsignedData.Value = "";
            pnlgrid.Visible = false;
            pnlremarks.Visible = false;
        }
        protected void gvPNLAO_PreRender(object sender, EventArgs e)
        {
            if (gvPNLAO.Rows.Count > 0)
            {
                gvPNLAO.UseAccessibleHeader = true;
                gvPNLAO.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvPNLAO.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        public void BindProjects(string did)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                UsersBAL objbal = new UsersBAL();
                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectIDPNCoLApprovel18actConsent(did, portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindRequesition(string ProjectID)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlappno.Items.Clear();

                dtDist = objbal.Get_Requisiton_Requests_By_ProjectID_AssignLAO18Act_Consent(ProjectID, portalUser.District_ID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlappno.DataSource = dtDist;
                    ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                    ddlappno.DataValueField = "Registration_ID";
                    ddlappno.DataBind();
                }
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindGrid()
        {
            try
            {
                if (ddlappno.SelectedValue.ToString() != "00")
                {



                    txtremarks.Text = "";
                    DataSet dt = objbal.GetPNCOLNew18Act_Consent(ddlappno.SelectedValue.ToString());
                    if (dt.Tables[0].Rows.Count > 0)
                    {
                        //if (hfrole.Value=="SPLC")
                        //{
                        //    foreach (DataRow dr in dt.Tables[0].Rows)
                        //    {
                        //        if (dr["status_ID"].ToString()=="3")
                        //        {
                        //            dr["Status_Name"] = "Forwarded to LA Superintendent";
                        //        }
                        //        if (dr["status_ID"].ToString() == "4")
                        //        {
                        //            dr["Status_Name"] = "Returned from LA Superintendent";
                        //        }
                        //    }

                        //}

                        gvPNLAO.DataSource = dt.Tables[0];
                        gvPNLAO.DataBind();
                        pnlgrid.Visible = true;
                        pnlupload.Visible = false;
                    }
                    else
                    {
                        //DataSet edt = objbal.GetPNDetails(ddlappno.SelectedValue.ToString());

                        //gvPNLAO.DataSource = edt.Tables[0];
                        //gvPNLAO.DataBind();
                        //lnkaddnotes.Visible = false;

                        //ipdf.Visible = true;
                        //txtremarks.Visible = false;
                        //if (edt.Tables[1].Rows[0]["COL_PN_Draft_Path"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + edt.Tables[1].Rows[0]["COL_PN_Draft_Path"].ToString());
                        //}
                        //else if (edt.Tables[1].Rows[0]["LAO_PN_Draft_Path"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + edt.Tables[1].Rows[0]["LAO_PN_Draft_Path"].ToString());
                        //}
                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                        //return;
                        //pnlgrid.Visible = false;
                        //pnlremarks.Visible = false;
                        //gvPNLAO.DataSource = dt.Tables[0];
                        //gvPNLAO.DataBind();
                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','No Records Found','error');", true);

                    }
                    //if (dt.Tables[1].Rows.Count > 0)
                    //{
                    //    string flag = dt.Tables[1].Rows[0]["COL_PN_Draft_Flag"].ToString();
                    //    hdnstatus.Value = flag;
                    //    if (flag == "Y")
                    //    {
                    //        lnkaddnotes.Visible = false;
                    //        ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + dt.Tables[1].Rows[0]["COL_PN_Draft_Path"].ToString());
                    //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

                    //    }
                    //    else if (flag == "N")
                    //    {
                    //        hdnfilepath.Value = dt.Tables[1].Rows[0]["LAO_PN_Draft_Path"].ToString();
                    //        ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + dt.Tables[1].Rows[0]["LAO_PN_Draft_Path"].ToString());
                    //        lnkaddnotes.Visible = true;
                    //        ipdf.Visible = false;
                    //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                    //    }
                    //}
                }
            }
            catch (Exception ex)
            {

                throw;
            }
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
                HiddenField hdnflag = (HiddenField)e.Row.FindControl("hdnflag");
                if (hdnflag.Value == "1" || hdnflag.Value == "2")
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    lb.Text = "Proceed";
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "Opened";

                }
                else if (hdnflag.Value == "4")
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    lb.Text = "Proceed";
                }
                else
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");

                    lb.Text = "View Notes";
                }
            }
        }

        protected void gvPNLAO_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                Appendix1Bal bal = new Appendix1Bal();
                if (e.CommandName == "ViewPN")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string pnid = e.CommandArgument.ToString();
                    DataSet ds = bal.GetPNCOLNewByPN18Act_Consent(pnid);
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        hdnpdfsigndata.Value = "";
                        hdnsignedData.Value = "";
                        pnlremarks.Visible = true;
                        hfpnid.Value = pnid;
                        hdnregid.Value = pnid;

                        hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                        hdnflow.Value = ds.Tables[0].Rows[0]["PN_FLOW_Flag"].ToString();
                        if (ds.Tables[0].Rows[0]["LAO_Inspection"].ToString() != "")
                        {
                            hyLAO_Inspection.Visible = true;
                            hyLAO_Inspection.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["LAO_Inspection"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["Field_Verification"].ToString() != "")
                        {
                            hyField_Verification.Visible = true;
                            hyField_Verification.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Field_Verification"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["Surveyors_Field_Verification"].ToString() != "")
                        {
                            hySurveyors_Field_Verification.Visible = true;
                            hySurveyors_Field_Verification.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Surveyors_Field_Verification"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["Combined_Sketch"].ToString() != "")
                        {
                            hyCombined_Sketch.Visible = true;
                            hyCombined_Sketch.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Combined_Sketch"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["RSRFLR"].ToString() != "")
                        {
                            hyRSRFLR.Visible = true;
                            hyRSRFLR.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["RSRFLR"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["otherpath"].ToString() != "")
                        {

                            hyother.Visible = true;
                            hyother.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["otherpath"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["othername"].ToString() != "")
                        {
                            lblanyothername.Visible = true;
                            lblanyothername.Text = ds.Tables[0].Rows[0]["othername"].ToString();
                        }
                        else
                        {
                            lblanyothername.Visible = false;
                        }
                        pnlupload.Visible = true;
                        if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "14" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "16")
                        {
                            lblstatus.Visible = true;
                        }
                        else
                        {
                            lblstatus.Visible = false;
                        }
                        hdnfilepath.Value = ds.Tables[0].Rows[0]["PN_FilePath"].ToString();
                        //ipdf.Attributes["src"] = null;
                        //if (ds.Tables[0].Rows[0]["COL_PN_Approval_FilePath"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_PN_Approval_FilePath"].ToString());
                        //}
                        //else if (ds.Tables[0].Rows[0]["JC_PN_Return_FilePath"].ToString() != "")
                        //{

                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["JC_PN_Return_FilePath"].ToString());
                        //}
                        //else if (ds.Tables[0].Rows[0]["Col_PN_FilePath"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["Col_PN_FilePath"].ToString());
                        //}
                        //else if (ds.Tables[0].Rows[0]["LAO_PN_Draft_Path"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["LAO_PN_Draft_Path"].ToString());
                        //}
                        if (ds.Tables[0].Rows[0]["PN_FLOW_Flag"].ToString() == "F")
                        {
                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "1" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "2")
                            {
                                lnkaddnotes.Visible = true;
                                txtremarks.Visible = true;
                                pnlsign.Visible = false;
                                //ddlforwardto.Enabled = true;

                                // rbal.UpdateCOLApproverejectstatus("2", tid, "", "", "", "");

                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                            }
                            else
                            {
                                lnkaddnotes.Visible = false;
                                txtremarks.Visible = false;

                                pnlsign.Visible = true;
                                //hlviewnotes.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Col_FilePath"].ToString());


                                //ddlforwardto.SelectedValue= ds.Tables[0].Rows[0]["COL_Forwarded"].ToString();
                                //ddlforwardto.Enabled = false;


                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                            }
                        }

                        if (ds.Tables[0].Rows[0]["PN_FLOW_Flag"].ToString() == "R")
                        {



                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "4")
                            {
                                txtremarks.Visible = true;
                                lnkaddnotes.Visible = true;
                                txtremarks.Focus();
                                pnlsign.Visible = false;
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);


                            }
                            else
                            {
                                // ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_PN_Approval_FilePath"].ToString());
                                lnkaddnotes.Visible = false;
                                txtremarks.Visible = false;
                                pnlsign.Visible = true;


                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);
                            }

                        }
                        Bindremarks(ddlappno.SelectedValue.ToString(), pnid);
                    }

                }
            }
            catch (Exception)
            {


            }
        }

        public void Updatestatus_Consent(string regid, string status, string remarks, string fstatus)
        {
            Appendix1Bal ubal = new Appendix1Bal();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string newfile = "", jcpath = "", newpth = "";
            string user = hfuserid.Value;
            string path = "";
            if (hfSignEnable.Value == "Y")
            {
                if (status == "14")
                {

                    byte[] signed_pdf = System.Convert.FromBase64String(hdnpdfsigndata.Value.Trim());
                    string filepath = hdnfilepath.Value;
                    string filename = Path.GetFileNameWithoutExtension(filepath);
                    path = Path.GetDirectoryName(filepath) + "\\" + filename + "_" + dt + "_Signed.pdf";
                    File.WriteAllBytes(path, signed_pdf);
                    System.Threading.Thread.Sleep(5000);
                }
            }

            bool res = ubal.UpdateCOLApproverejectPNstatus18Act_Consent(status, regid, remarks, user, fstatus, path, hfpnid.Value, newpth);
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details_Consent(user, hfrole.Value, ddlProjectName.SelectedValue.ToString(), regid, hfpnid.Value, "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status == "3")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Form C Forwarded to JC Successfully','success');", true);

                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                    Clear();
                }
                if (status == "14")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Form C Approved Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                    Clear();
                }


            }
            //if (hdnflow.Value == "F")
            //{
            //    path = GenerateNotes();
            //}
            //if (hdnflow.Value == "R")
            //{
            //    newfile = regid + "_" + hfpnid.Value + "_" + dt + "_COLPNReturnNotes.pdf";
            //    path = hdnfilepath.Value;
            //    string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //    path = AddDataToNewPageReturn(path, n);
            //    newpth = regid + "_" + hfpnid.Value + "_" + dt + "_COL_TO_LAO_Final_Notes_Edit_New.pdf";
            //    n = Path.GetDirectoryName(path) + "\\" + newpth;
            //    newpth = GenerateNotesCOLtoLAO(n);
            //}



            //if (File.Exists(path))
            //{





            //}



        }
        protected string GenerateNotesCOLtoLAO(string newpath)
        {

            String pathout = newpath;

            BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            using (FileStream fs = new FileStream(newpath, FileMode.Create, FileAccess.Write, FileShare.None))
            {
                using (iTextSharp.text.Document doc = new iTextSharp.text.Document(PageSize.A4, 2, 2, 10, 10))
                {
                    PdfContentByte overContent;
                    using (PdfWriter writer = PdfWriter.GetInstance(doc, fs))
                    {
                        //Open document for writing
                        doc.Open();
                        //Insert page
                        doc.NewPage();
                        //Alias to DirectContent
                        overContent = writer.DirectContent;
                        overContent.SaveState();
                        overContent.BeginText();
                        //Set the font and size
                        iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                        iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                        ColumnText ct = new ColumnText(overContent);
                        ColumnText ct1 = new ColumnText(overContent);
                        ColumnText ct2 = new ColumnText(overContent);
                        iTextSharp.text.Font f = new iTextSharp.text.Font();
                        ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                        ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 750, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                        ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                        ct.Go();
                        ct1.Go();
                        ct2.Go();
                        //overContent.SaveState();
                        //overContent.BeginText();
                        //overContent.SetFontAndSize(font, 8);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 800, 0);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtremarks.Text, 40, 785, 0);

                        //overContent.SetFontAndSize(Boldfont, 8);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, hfname.Value, 500, 785, 0);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + hfdesignation.Value + ")", 500, 775, 0);

                        // overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
                        overContent.EndText();
                        overContent.RestoreState();

                        doc.Close();
                    }
                }
            }
            return newpath;
        }
        protected string AddDataToNewPageReturn(string opath, string newpath)
        {
            String pathin = opath;
            String pathout = newpath;
            FileInfo fi = new FileInfo(pathin);

            using (PdfReader reader = new PdfReader(pathin))
            {


                using (PdfStamper stamper = new PdfStamper(reader, new FileStream(pathout, FileMode.OpenOrCreate)))
                {


                    PdfPCell cell = null;
                    PdfPTable table = null;




                    iTextSharp.text.Rectangle rectangle = reader.GetPageSize(1);
                    int HfPgNumber = 1;
                    int pagenumbers = reader.NumberOfPages;

                    BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    PdfContentByte overContent = stamper.GetOverContent(pagenumbers);


                    overContent.SaveState();
                    overContent.BeginText();
                    //Set the font and size
                    iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                    iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                    ColumnText c = new ColumnText(overContent);
                    ColumnText ct1 = new ColumnText(overContent);
                    ColumnText ct2 = new ColumnText(overContent);
                    iTextSharp.text.Font f = new iTextSharp.text.Font();
                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 310, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 240, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 230, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);


                    c.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }
        public string GenerateNotes()
        {
            string id = ddlappno.SelectedValue.ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string createdby = ddlProjectName.SelectedValue.ToString();
            string folder = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createdby + "\\" + id;
            if (!Directory.Exists(folder))
            {
                Directory.CreateDirectory(folder);
            }
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createdby + "\\" + id + "\\" + id + "_" + hfpnid.Value + "_" + dt + "_COLPNNotes.pdf";

            BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            using (FileStream fs = new FileStream(fpath, FileMode.Create, FileAccess.Write, FileShare.None))
            {
                using (iTextSharp.text.Document doc = new iTextSharp.text.Document(PageSize.A4, 2, 2, 10, 10))
                {
                    PdfContentByte overContent;
                    using (PdfWriter writer = PdfWriter.GetInstance(doc, fs))
                    {
                        //Open document for writing
                        doc.Open();
                        //Insert page
                        doc.NewPage();
                        //Alias to DirectContent
                        overContent = writer.DirectContent;
                        overContent.SaveState();
                        overContent.BeginText();
                        //Set the font and size
                        iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                        iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                        ColumnText ct = new ColumnText(overContent);
                        ColumnText ct1 = new ColumnText(overContent);
                        ColumnText ct2 = new ColumnText(overContent);
                        iTextSharp.text.Font f = new iTextSharp.text.Font();
                        ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                        ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 750, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                        ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                        ct.Go();
                        ct1.Go();
                        ct2.Go();
                        //overContent.SaveState();
                        //overContent.BeginText();
                        //overContent.SetFontAndSize(font, 8);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 800, 0);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtremarks.Text, 40, 785, 0);

                        //overContent.SetFontAndSize(Boldfont, 8);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, hfname.Value, 500, 785, 0);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + hfdesignation.Value + ")", 500, 775, 0);

                        // overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
                        overContent.EndText();
                        overContent.RestoreState();

                        doc.Close();
                    }
                }
            }
            return fpath;
        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            if (hfSignEnable.Value == "Y")
            {
                if (hdnpdfsigndata.Value != "")
                {
                    Updatestatus_Consent(ddlappno.SelectedValue.ToString(), "14", txtremarks.Text, "");
                }
            }
            else
            {
                Updatestatus_Consent(ddlappno.SelectedValue.ToString(), "14", txtremarks.Text, "");
            }

        }
    }
}