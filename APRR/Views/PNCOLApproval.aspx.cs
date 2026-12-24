using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
using Newtonsoft.Json;
using Org.BouncyCastle.Crypto;
using Org.BouncyCastle.Crypto.Parameters;
using Org.BouncyCastle.Security;
using QRCoder;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Http;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Image = iTextSharp.text.Image;

namespace APRR.Views
{
    public partial class PNCOLApproval : System.Web.UI.Page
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
                        string ProjectID = "", DistID = "", RegistrationID="";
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
            DataTable dt = sbal.ValidateSign(hfuserid.Value, "");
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
            Updatestatus(ddlappno.SelectedValue.ToString(), "3", txtremarks.Text, "1");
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
        protected string AddDataToNewPageReturn(string opath, string newpath, string QRpath)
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
                    PdfContentByte overContent = stamper.GetOverContent(1);


                    overContent.SaveState();
                    overContent.BeginText();
                    var image = Image.GetInstance(QRpath);
                    iTextSharp.text.Image iimage;

                    iimage = iTextSharp.text.Image.GetInstance(image);
                    iimage.ScaleAbsolute(60, 60);
                    iimage.SetAbsolutePosition(470, 770);
                    overContent.AddImage(iimage);
                    //Set the font and size
                    iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                    iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                    //ColumnText c = new ColumnText(overContent);
                    //ColumnText ct1 = new ColumnText(overContent);
                    //ColumnText ct2 = new ColumnText(overContent);
                    //iTextSharp.text.Font f = new iTextSharp.text.Font();
                    //c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 310, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    //ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 240, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    //ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 230, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);


                    //c.Go();
                    //ct1.Go();
                    //ct2.Go();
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
        public void Bindremarks(string regid,string PNID)
        {
            RequestsBAL rbal = new RequestsBAL();
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionSignPN(regid, DistId, PNID);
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
                DataSet ds1 = rbal.GetRequisionLAOtoCOPNDRAFTSign(regid, DistId, PNID);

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
            hfpnid.Value = "";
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

                dtDist = objbal.GetProjectIDPNCoLApprovel(did, portalUser.UserID);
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

                dtDist = objbal.Get_Requisiton_Requests_By_ProjectID_AssignLAO(ProjectID, portalUser.District_ID);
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
                    DataSet dt = objbal.GetPNCOLNew(ddlappno.SelectedValue.ToString());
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
                HiddenField hdnpathtelugu = (HiddenField)e.Row.FindControl("hdnpathtelugu");
                if (hdnpathtelugu.Value != "")
                {
                    HyperLink hypnlinktelugu = (HyperLink)e.Row.FindControl("hypnlinktelugu");
                    hypnlinktelugu.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnpathtelugu.Value);
                }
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
                    DataSet ds = bal.GetPNCOLNewByPN(pnid);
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
                                if (ds.Tables[0].Rows[0]["Is_COL_Draft_PN_Approved"].ToString()=="N")
                                {
                                
                                
                                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Showhidedraftbtn('show');", true);

                                }
                                else
                                {
                                    hdnfilepath.Value = ds.Tables[0].Rows[0]["COL_DRAFT_PN_FILEPATH_SIGNED"].ToString();
                                
                                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Showhidedraftbtn('hide');", true);

                                }
                                txtremarks.Visible = true;
                                lnkaddnotes.Visible = true;
                                txtremarks.Focus();
                                pnlsign.Visible = false;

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

        public void Updatestatus(string regid, string status, string remarks, string fstatus)
        {
            Appendix1Bal ubal = new Appendix1Bal();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string newfile = "", jcpath = "", newpth="";
            string user = hfuserid.Value;
            string path = "";
            if (hfSignEnable.Value=="Y")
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
          
            bool res = ubal.UpdateCOLApproverejectPNstatus(status, regid, remarks, user, fstatus, path, hfpnid.Value, newpth);
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, ddlProjectName.SelectedValue.ToString(), regid, hfpnid.Value, "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status == "3")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','PN Forwarded to JC Successfully','success');", true);
                 
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                    Clear();
                }
                if (status == "14")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','PN Approved Successfully','success');", true);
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
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createdby + "\\" + id + "\\" + id+"_"+hfpnid.Value+"_" + dt + "_COLPNNotes.pdf";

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
            if (hfSignEnable.Value=="Y")
            {
                if (hdnpdfsigndata.Value != "")
                {
                    Updatestatus(ddlappno.SelectedValue.ToString(), "14", txtremarks.Text, "");
                }
            }
            else
            {
                Updatestatus(ddlappno.SelectedValue.ToString(), "14", txtremarks.Text, "");
            }
        
        }

        protected async void btndraft_Click(object sender, EventArgs e)
        {
            Appendix1Bal abal = new Appendix1Bal();
            string PNID = hfpnid.Value;
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string newfile = "", jcpath = "", newpth = "";
            string user = hfuserid.Value;
            string path = string.Empty;
            try
            {
                if (hfSignEnable.Value=="Y")
                {
                    if (hdnpdfsigndata.Value != "")
                    {
                        byte[] signed_pdf = System.Convert.FromBase64String(hdnpdfsigndata.Value.Trim());
                        string filepath = hdnfilepath.Value;
                        string filename = Path.GetFileNameWithoutExtension(filepath);
                        path = Path.GetDirectoryName(filepath) + "\\" + filename + "_" + dt + "_DraftSigned.pdf";
                        File.WriteAllBytes(path, signed_pdf);
                        System.Threading.Thread.Sleep(5000);
                        string QRpath = Path.GetDirectoryName(path);
                        string hash = await generateHashKeyBlockChian(path, hfpnid.Value);
                        var jsn = JsonConvert.DeserializeObject<JsonResp>(hash);
                        if (jsn != null)
                        {
                            string refno = jsn.validlist[0].txnrefno;
                            string qrpathgen = QRCodeGeneration(hfpnid.Value, refno, QRpath);
                            //  string QRPDF=  Path.GetDirectoryName(qrpath) + "\\QR_" + DateTime.Now.ToString("yyyyy_MM_dd_hh_mm_ss_ffff") + ".pdf"; ;
                            //  string QRPDFPath=  GenerateHASHQRPDF(QRPDF, qrpath);
                            //List<string> stpaths = new List<string>();
                            //stpaths.Add(path);
                            // stpaths.Add(QRPDFPath);
                            newpth = Path.GetDirectoryName(path) + "\\" + PNID + "_" + DateTime.Now.ToString("yyyyy_MM_dd_hh_mm_ss_ffff") + "Signed_Hash_File_Final.pdf";
                            newpth = AddDataToNewPageReturn(path, newpth, qrpathgen);
                            bool res = abal.UpdateCOLDRAFTApproverejectPNstatus(ddlappno.SelectedValue.ToString(), "", user, newpth, PNID, qrpathgen, hash);
                            SignBAL signBAL = new SignBAL();
                            signBAL.Insert_Sign_Details(user, hfrole.Value, ddlProjectName.SelectedValue.ToString(), ddlappno.SelectedValue.ToString(), hfpnid.Value, "", "", hdnsignedData.Value, user);
                            if (res)
                            {
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Draft PN Approved Successfully','success');", true);
                                //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                                Clear();
                            }

                        }

                    }
                }
                else
                {
                    bool res = abal.UpdateCOLDRAFTApproverejectPNstatus(ddlappno.SelectedValue.ToString(), "", user, newpth, PNID, "", "");
                    SignBAL signBAL = new SignBAL();
                    signBAL.Insert_Sign_Details(user, hfrole.Value, ddlProjectName.SelectedValue.ToString(), ddlappno.SelectedValue.ToString(), hfpnid.Value, "", "", hdnsignedData.Value, user);
                    if (res)
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Draft PN Approved Successfully','success');", true);
                        //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                        Clear();
                    }
                }
               

            }
            catch (Exception)
            {

                throw;
            }
        }

        #region Hash Generation
        static async Task<string> generateHashKeyBlockChian(string signfilepath, string PNID)
        {
            try
            {
                //AES Key Genarator
                byte[] appKey = GenerateSecureKey();

                //string username = "elarrm";// Pre prod
                //string password = "eLARRM@123";// Pre prod
                string username = "eLARRMBC"; // Live
                string password = "eLARRMBC@123";
                //Converting Password to SHA512
                byte[] PasswordBytes = Encoding.UTF8.GetBytes(password);
                SHA512 sha512 = SHA512.Create();
                byte[] hashBytes = sha512.ComputeHash(PasswordBytes);
                string hashedPassword = BitConverter.ToString(hashBytes).Replace("-", "").ToLower();

                //  string loginUrl = "http://docchain.bcpreprod.nic.in/v2.0/user/login"; // Pre Prod
                string loginUrl = "http://docbcapi1.certificatechain.nic.in/v2.0/user/login"; // Live

                string loginresponseAfterDecrpt = await loginAPIAuth(loginUrl, username, hashedPassword, appKey);


                Loginaccesskeys loginresponsedecrptjson = JsonConvert.DeserializeObject<Loginaccesskeys>(loginresponseAfterDecrpt);
                string accessToken = loginresponsedecrptjson.access;

                string secureSecertKey = loginresponsedecrptjson.securesecretkey;


                // string hashapiUrl = "http://docchain.bcpreprod.nic.in/v2.0/certificate/createhash";// Pre prod
                string hashapiUrl = "http://docbcapi1.certificatechain.nic/v2.0/certificate/createhash";// Live






                string stateCode = "AP";
                string departmentID = "WDM";
                string certificatetype = "PN";
                string issueddate = DateTime.Now.ToString("yyyyMMdd");
                //string issueddate = "20231012";
                //  string unquiefilename = "PNID000004"; //genarate through unquie key
                //string unquiefilename = PNID.Substring(PNID.Length - 6);
                Random rd = new Random();
               // string unquiefilename = rd.Next(000000, 999999).ToString("D6");
                   string unquiefilename = PNID.Substring(PNID.Length - 6);
                string certid = stateCode + "-" + departmentID + "-" + certificatetype + "-" + issueddate + "-" + unquiefilename;
                string signerkey = "";
                string signature = "";
                string filePath = signfilepath;
                // string filePath = @"E:/APRR_PAPOLAVARAM_Sol_Backup/02092023_1243/APRR_PAPOLAVARAM/APRR_PAPOLAVARAM/Files/SignedDocument.pdf";
                byte[] fileContent = File.ReadAllBytes(filePath);
                byte[] filehashBytes = sha512.ComputeHash(fileContent);
                string FilehashValue = BitConverter.ToString(filehashBytes).Replace("-", "").ToLower();



                var preqdataformation = new
                {
                    statecode = stateCode,
                    dept = departmentID,
                    certificatetype = certificatetype,
                    issueddate = issueddate,
                    certificates = new[]
                    {
                        new{
                        //certid = "AP-RandR-POLAVARAM_PN-20231010-PNID000001",
                        certid = certid,
                        certdata = FilehashValue,
                        signerkey = signerkey,
                        signature = signature
                        }
                    }
                };
                string preqdataformationJson = JsonConvert.SerializeObject(preqdataformation);

                //string convertappKey = Encoding.UTF8.GetString(appKey);

                string encryptedpreqdataformation = EncryptAes256ecb(preqdataformationJson, secureSecertKey);

                var HashFilePayload = new
                {
                    preqheader = new
                    {
                        username = username,
                        authtoken = accessToken,
                        operation = "create_hash"
                    },
                    preqdata = encryptedpreqdataformation

                };


                string responsedatetime = "";
                string dataExtract = "";
                using (var httpClient = new HttpClient())
                {

                    try
                    {
                        string jsonRequestContent = JsonConvert.SerializeObject(HashFilePayload);

                        var request = new HttpRequestMessage(HttpMethod.Post, hashapiUrl);
                        request.Content = new StringContent(jsonRequestContent, Encoding.ASCII, "application/json");
                        request.Headers.Authorization = new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", accessToken);
                        HttpResponseMessage response = await httpClient.SendAsync(request);
                        if (response.IsSuccessStatusCode)
                        {
                            string apiResponse = await response.Content.ReadAsStringAsync();

                            Hashfiledatetime decrptjson = JsonConvert.DeserializeObject<Hashfiledatetime>(apiResponse);

                            responsedatetime = decrptjson.datetime;
                            dataExtract = decrptjson.data;


                        }
                        else
                        {
                            string apiResponse = await response.Content.ReadAsStringAsync();

                        }
                    }
                    catch (HttpRequestException ex)
                    {
                        // Console.WriteLine(ex);
                        throw new HttpRequestException("Hash Api Error:" + ex);



                    }

                }

                byte[] secureSecertKeystringToByte = Convert.FromBase64String(secureSecertKey);
                string decrptfinaldata = DecryptWithKey(dataExtract, secureSecertKeystringToByte);
                string returnstring = decrptfinaldata.ToString();


                Blockchainobject Deserializationdecrptfinaldata = JsonConvert.DeserializeObject<Blockchainobject>(decrptfinaldata);


                string Blockchain_Status = "";
                string finalcertid = "";
                string finaltxtrefno = "";

                if (Deserializationdecrptfinaldata.validlist.Count > 0)
                {
                    foreach (var validlistitem in Deserializationdecrptfinaldata.validlist)
                    {
                        Blockchain_Status = "Success";
                        finalcertid = validlistitem.certid;
                        finaltxtrefno = validlistitem.txnrefno;
                    }
                }
                else
                {
                    //Console.WriteLine("validlist is empty");
                }
                if (Deserializationdecrptfinaldata.inValidlist.Count > 0)
                {
                    foreach (var INvalidlistitem in Deserializationdecrptfinaldata.inValidlist)
                    {
                        Blockchain_Status = INvalidlistitem.error_msg;
                        finalcertid = INvalidlistitem.certid;
                        finaltxtrefno = "";
                    }
                }
                else
                {
                    //Console.WriteLine("Invalidlist is empty");
                }

                //      DataTable dt = InsertHashDataDb(username, accessToken, secureSecertKey, certid, filePath, stateCode, departmentID,
                //certificatetype, issueddate, unquiefilename, certid, FilehashValue, signerkey, signature, encryptedpreqdataformation, Blockchain_Status, responsedatetime,
                //decrptfinaldata, finalcertid, finaltxtrefno);
                //      if (dt.Rows.Count > 0)
                //      {
                //          string id = dt.Rows[0]["ID"].ToString();
                //          string MESSAGE = dt.Rows[0]["MSG"].ToString();
                //          Console.WriteLine("id: " + id + "MESSAGE:  " + MESSAGE);
                //      }
                //      else
                //      {
                //          string id = dt.Rows[0]["ID"].ToString();
                //          string MESSAGE = dt.Rows[0]["MSG"].ToString();
                //          Console.WriteLine("id: " + id + "MESSAGE:  " + MESSAGE);
                //      }
                return returnstring;
            }

            catch (Exception ex)
            {
                throw ex;

            }

        }

        static async Task<string> loginAPIAuth(string loginUrl, string username, string hashedPassword, Byte[] appKey)
        {
            var loginPayload = new
            {
                username = username,
                password = hashedPassword,
                appkey = appKey
            };
            string jsonPayload = JsonConvert.SerializeObject(loginPayload);
            // Replace with your public key
            //  string publicKey = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAl9T2tj5R4yrLVyoWba/Tb4h26Xo4nnE4LWsufiffdBspo4JvuVzY02cM4GuR0G4qyXu3XLTpgIvDsOHyABl5qjW0DpYMJnfgdQlLbelmDXu8SV7vN4mdXFASAvaojBim33sRZQVb+xHEUTsgiusza2W/2LJHWiQEpPvB89IJnyKU4Tu/A3wkEpErPUCtOUP1OsNw4MH5X/j4YEiPrDfbjL91CrJmacKEEu8ZYZDl0zM3u1Tazs8QgPDWPYDxt39xcVcLiDh3/0ch9Mf0J/moEuqXCLgm6AMkW/cwf+4MVBLkT84Tq1wLUW2C2oXjDMIt3x2ZFI/6fmKsjz9CCZPkvwIDAQAB"; //Pre Prod

            string publicKey = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAlw1D2thsNjk4EdSkIsyF nyKM6vAffuyLBq2FftzePoIl55g141i0hpdoVJ4Y2lQZdW7yucnvIWq8UPM1zJQH maakWEFBnEuSkg1VL7N+VBbvubAl1JCgrlRBW1R7V2jBopHJDAd00YwMLBHBH8Fz 2jv66L1pBAPAgk1IHMPTgoAOgPf88r+YTbZiByu2nlqLLN7ZuVFezC+/ss7rajbn GLodWI5k72dKYHddyYTG8KJGBLKiw8E8WFKi1TZT9zvxJQs+xb7yqRmYUwYPTPNg 4yUacmJ9Hd7Y9K+FzktZ8JuJsyp8DbcHklgSR6ALQtprtYapiVSmSdz+E/rdJXLPYQIDAQAB"; //Live


            string encryptedJsonPayload = EncryptWithKey(jsonPayload, publicKey);
            using (var httpClient = new HttpClient())
            {
                var requestContent = new
                {
                    data = encryptedJsonPayload
                };

                string jsonRequestContent = JsonConvert.SerializeObject(requestContent);
                var request = new HttpRequestMessage(HttpMethod.Post, loginUrl);
                request.Content = new StringContent(jsonRequestContent, Encoding.ASCII, "application/json");
                HttpResponseMessage response = await httpClient.SendAsync(request);
                if (response.IsSuccessStatusCode)
                {
                    string apiResponse = await response.Content.ReadAsStringAsync();
                    //Console.WriteLine(apiResponse);
                    LoginModal DeserializationResponse = JsonConvert.DeserializeObject<LoginModal>(apiResponse);
                    string encryptedData = DeserializationResponse.data.encyptedaccessssk;
                    string Decrypt = DecryptWithKey(encryptedData, appKey);
                    //Console.WriteLine(Decrypt);
                    return Decrypt;


                }
                else
                {
                    throw new HttpRequestException("Login Api Error:" + response.StatusCode);
                }
            }
        }
        static byte[] GenerateSecureKey()
        {
            using (Aes KEYGEN = Aes.Create())
            {
                KEYGEN.GenerateKey();
                byte[] appKey = KEYGEN.Key;
                return appKey;
            }
        }
        static string EncryptWithKey(string data, string Key)
        {
            try
            {
                byte[] keyBytes = Convert.FromBase64String(Key);

                AsymmetricKeyParameter asymmetricKeyParameter = PublicKeyFactory.CreateKey(keyBytes);
                RsaKeyParameters rsaKeyParameters = (RsaKeyParameters)asymmetricKeyParameter;
                RSAParameters rsaParameters = new RSAParameters
                {
                    Modulus = rsaKeyParameters.Modulus.ToByteArrayUnsigned(),
                    Exponent = rsaKeyParameters.Exponent.ToByteArrayUnsigned()
                };

                using (RSACryptoServiceProvider rsa = new RSACryptoServiceProvider())
                {
                    rsa.ImportParameters(rsaParameters);
                    byte[] plaintext = Encoding.UTF8.GetBytes(data);
                    byte[] ciphertext = rsa.Encrypt(plaintext, false);
                    string cipherResult = Convert.ToBase64String(ciphertext);
                    return cipherResult;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error: " + ex.Message);
                return null;
            }

        }
        static string EncryptAes256ecb(string data, string securekey)
        {
            try
            {
                byte[] keyBytes = Convert.FromBase64String(securekey);
                using (AesCryptoServiceProvider aesCrypto = new AesCryptoServiceProvider())
                {
                    aesCrypto.Mode = CipherMode.ECB;
                    aesCrypto.Padding = PaddingMode.PKCS7;
                    aesCrypto.KeySize = 256;
                    aesCrypto.Key = keyBytes;
                    using (MemoryStream msEncrypt = new MemoryStream())
                    {
                        using (ICryptoTransform encryptor = aesCrypto.CreateEncryptor())
                        {
                            using (CryptoStream csEncrypt = new CryptoStream(msEncrypt, encryptor, CryptoStreamMode.Write))
                            {
                                byte[] dataBytes = Encoding.UTF8.GetBytes(data);
                                csEncrypt.Write(dataBytes, 0, dataBytes.Length);
                            }
                        }
                        byte[] encrytedBytes = msEncrypt.ToArray();
                        string encrytedData = Convert.ToBase64String(encrytedBytes);
                        return encrytedData;
                    }
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error: " + ex.Message);
                return null;
            }


        }
        static string DecryptWithKey(string encryptedData, byte[] appKey)
        {
            try
            {
                byte[] dataToDecrypt = Convert.FromBase64String(encryptedData);
                using (AesManaged tdes = new AesManaged())
                {
                    tdes.KeySize = 256;
                    tdes.BlockSize = 128;
                    tdes.Key = appKey;
                    tdes.Mode = CipherMode.ECB;
                    tdes.Padding = PaddingMode.PKCS7;

                    ICryptoTransform decryptor = tdes.CreateDecryptor();
                    byte[] decryptedBytes = decryptor.TransformFinalBlock(dataToDecrypt, 0, dataToDecrypt.Length);

                    string decryptedData = Encoding.UTF8.GetString(decryptedBytes);
                    return decryptedData;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        private string QRCodeGeneration(string PNID, string HASH, string qrpath)
        {
            string path = string.Empty;
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataSet dt = objbal.GET_Form6A(ddlappno.SelectedValue.ToString());
                string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/BlockchainCertificate.aspx?" + QStringEncDecrypt.Encrypt("PNID=" + PNID.Trim() + "&ty=PN");
                Uri gen = new Uri(websiteurl);
                string fpath = qrpath + "\\" + PNID + DateTime.Now.ToString("yyyyy_MM_dd_hh_mm_ss_ffff") + "_HashQR.jpeg";
                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);
                ObjQR = ObjMain.CreateQrCode("PN ID :" + PNID.Trim() + "\n" + "District Name :" + dt.Tables[0].Rows[0]["DistName"].ToString().ToUpper() + "\n" + "Click Below URL" + "\n" + gen.ToString() + "\n" + "Blockchain Hashcode :" + HASH, QRCoder.QRCodeGenerator.ECCLevel.Q, true);


                //    ObjQR = ObjMain.CreateQrCode("PN ID :" + PNID.Trim() + "\n" + "HASH :" + HASH , QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                using (MemoryStream stream = new MemoryStream())
                {
                    //  imgqr.
                    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                    imgBit.Save(fpath);
                    //  imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                    //if (File.Exists(path))
                    //{
                    //    File.Delete(path);
                    //}

                    //imgBit.Save(path);
                    stream.Close();
                }
                return fpath;


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected string GenerateHASHQRPDF(string newpath, string QRPAth)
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
                        var image = Image.GetInstance(QRPAth);
                        iTextSharp.text.Image iimage;

                        iimage = iTextSharp.text.Image.GetInstance(image);
                        iimage.ScaleToFit(80f, 80f);
                        iimage.SetAbsolutePosition(250, 720);
                        //ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                        //ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 750, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                        //ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                        doc.Add(iimage);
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
        private static string appendToDocument(List<string> sourcePDFList, string outputPdfPath)
        {
            //Output document name and creation
            FileStream destinationDocumentStream = new FileStream(outputPdfPath, FileMode.Create);
            //Object to concat source pdf's to output pdf
            PdfConcatenate pdfConcat = new PdfConcatenate(destinationDocumentStream);

            //For each source pdf in list...
            foreach (string sourcePdfPath in sourcePDFList)
            {
                //If file exists...
                if (File.Exists(sourcePdfPath))
                {
                    //Open the document
                    FileStream sourceDocumentStream = new FileStream(sourcePdfPath, FileMode.Open);
                    //Read the document
                    PdfReader pdfReader = new PdfReader(sourceDocumentStream);

                    //Create an int list
                    List<int> pages = new List<int>();
                    //for each page in pdfReader
                    for (int i = 1; i < pdfReader.NumberOfPages + 1; i++)
                    {
                        //Add that page to the list
                        pages.Add(i);
                    }

                    //Add that page to the pages to add to ouput document
                    pdfReader.SelectPages(pages);
                    //Add pages to output page
                    pdfConcat.AddPages(pdfReader);

                    //Close reader
                    pdfReader.Close();
                }
            }

            //Close pdfconcat
            pdfConcat.Close();
            return outputPdfPath;
        }
        #endregion
    }
    public class validlist
    {
        public string certid { get; set; }
        public string txnrefno { get; set; }
    }
    public class inValidlist
    {
        public string certid { get; set; }
        public string error_msg { get; set; }
        public string error_code { get; set; }
    }

    public class Blockchainobject
    {
        public List<validlist> validlist { get; set; }
        public List<inValidlist> inValidlist { get; set; }
    }
    public class Hashfiledatetime
    {
        public string datetime { get; set; }
        public string data { get; set; }

    }
    public class LoginHash
    {
        public string data { get; set; }
    }
    public class Hashddata
    {
        public string encyptedaccessssk { get; set; }

    }


    public class Loginaccesskeys
    {
        public string access { get; set; }
        public string securesecretkey { get; set; }
    }
    public class LoginModal
    {

        public Hashddata data { get; set; }

    }

    public class JsonResp
    {
        public List<Validlist> validlist { get; set; }
        public List<object> inValidlist { get; set; }
    }

    public class Validlist
    {
        public string certid { get; set; }
        public string txnrefno { get; set; }
    }
}