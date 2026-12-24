using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using iTextSharp.text;
using iTextSharp.text.pdf;

namespace APRR.Views
{
    public partial class AOReqRpt18ACT : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        string DistId = string.Empty;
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

                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            DistId = portalUser.District_ID.ToString();
                        }
                        BindAORequestReport("");
                        #region Dropdownbinding
                        if (Request.QueryString["?enc"] != null)
                        {
                            string RegistrationID = "";
                            string Createdbyid = "";
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                            string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                            RegistrationID = QueryStringparameters[0].Split('=')[1];

                            BindForm(RegistrationID);
                        }

                        #endregion
                        Bindtoken();
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        //public void Bindtoken()
        //{
        //    SignBAL sbal = new SignBAL();
        //    hfSignEnable.Value = ConfigurationManager.AppSettings["SignEnable"].ToString();
        //    DataTable dt = sbal.ValidateSign(hfuserid.Value, "");
        //    if (dt.Rows.Count > 0)
        //    {
        //        hdntokentype.Value = dt.Rows[0]["TokenType"].ToString();
        //    }
        //    else
        //    {
        //        hdntokentype.Value = "";
        //    }
        //}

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
        protected void BindAORequestReport(string status)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetAORequestReport18ACT(DistId, status);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdstatus.DataSource = ds.Tables[0];
                    grdstatus.DataBind();
                    //lbltotal.Text = ds.Tables[0].Rows[0]["Total_Requests"].ToString();
                    //lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                    //lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                    //lblapproved.Text = ds.Tables[0].Rows[0]["Forwarded_TO_LAO"].ToString();

                }
                if (ds.Tables[1].Rows.Count > 0)
                {
                    grdReqReport.DataSource = ds.Tables[1];
                    grdReqReport.DataBind();

                }
                else
                {
                    grdReqReport.DataSource = ds.Tables[1];
                    grdReqReport.DataBind();
                    grdReqReport.UseAccessibleHeader = true;
                    grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                    //grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception ex)
            {
            }


        }

        protected void grdReqReport_PreRender(object sender, EventArgs e)
        {
            if (grdReqReport.Rows.Count > 0)
            {
                grdReqReport.UseAccessibleHeader = true;
                grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void grdReqReport_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            //if (e.Row.RowType == DataControlRowType.DataRow)
            //{
            //    HiddenField hdnregid = (HiddenField)e.Row.FindControl("hdnregid");
            //    if (hdnregid.Value != "")
            //    {
            //        HyperLink lnkupdate = (HyperLink)e.Row.FindControl("hlDocumentView");
            //        lnkupdate.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?t=" + Encrypted.EncyptIt(hdnregid.Value);
            //    }
            //}
        }

        public void BindForm(string tid)
        {
            DataSet ds = rbal.GetRequestsByAOid18ACT(tid);

            if (ds.Tables[0].Rows.Count > 0)
            {
                hdnregid.Value = tid;
                hdnsignedData.Value = "";
                lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                lblcost.Text = ds.Tables[0].Rows[0]["EstimatedCostOfProject"].ToString();
                lbldate.Text = ds.Tables[0].Rows[0]["Date"].ToString();
                Session["ProjectID"] = tid;
                hfcreatedby.Value = ds.Tables[0].Rows[0]["Created_By"].ToString();
                hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("CRR=" + tid);
                if (ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString() != "")
                {
                    hlagricombined.Visible = true;
                    hlagricombined.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString());
                }
                else
                {
                    hlagricombined.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString() != "")
                {
                    hlagridpr.Visible = true;
                    hlagridpr.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString());
                }
                else
                {
                    hlagridpr.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString() != "")
                {
                    hlnonagricombined.Visible = true;
                    hlnonagricombined.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString());
                }
                else
                {
                    hlnonagricombined.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString() != "")
                {
                    hlnonagridpr.Visible = true;
                    hlnonagridpr.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString());
                }
                else
                {
                    hlnonagridpr.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["FormA1_Filepath"].ToString() != "")
                {
                    hyforma1.Visible = true;
                    hyforma1.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["FormA1_Filepath"].ToString());
                }
                else
                {
                    hyforma1.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["FormA2_Filepath"].ToString() != "")
                {
                    hyforma2.Visible = true;
                    hyforma2.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["FormA2_Filepath"].ToString());
                }
                else
                {
                    hyforma2.Visible = false;
                }
                pnlgrid.Visible = false;
                pnlform.Visible = true;

                txtremarks.Text = "";
                hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                hdnflow.Value = ds.Tables[0].Rows[0]["Flow"].ToString();

                // if (ds.Tables[0].Rows[0]["SA_FilePath"].ToString()!="")
                // {
                //     ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["SA_FilePath"].ToString());
                // }
                //else if (ds.Tables[0].Rows[0]["AO_FilePath"].ToString() != "")
                // {
                //     ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["AO_FilePath"].ToString());
                // }
                // else
                // {
                //     ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["DRO_FilePath"].ToString());
                // }
                if (ds.Tables[0].Rows[0]["Flow"].ToString() == "F")
                {
                    hdnpath.Value = ds.Tables[0].Rows[0]["DRO_FilePath"].ToString();


                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "2" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "1")
                    {
                        txtremarks.Visible = false;
                        pnlsign.Visible = true;
                        rbal.UpdateAOApproverejectstatus18ACT("2", tid, "", "", "", "");



                    }
                    else
                    {
                        txtremarks.Visible = false;
                        pnlsign.Visible = true;


                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                    }
                }
                if (ds.Tables[0].Rows[0]["Flow"].ToString() == "R")
                {
                    hdnpath.Value = ds.Tables[0].Rows[0]["SA_FilePath"].ToString();


                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "13")
                    {

                        txtremarks.Visible = false;
                        pnlsign.Visible = true;


                    }
                    else
                    {
                        txtremarks.Visible = false;
                        pnlsign.Visible = true;


                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);
                    }
                }


                Bindremarks(tid);

                //txtremarks.Text = "";
                //if (ds.Tables[0].Rows[0]["Status_ID"].ToString() == "6")
                //{
                //    pnljdremarks.Visible = true;
                //    lbljdremarks.Text = ds.Tables[0].Rows[0]["JD_Remarks"].ToString();
                //}
                //else
                //{
                //    pnljdremarks.Visible = false;
                //    rbal.UpdateApproverejectstatusSUP("2", tid, "", "");
                //}

            }
        }
        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                  
                    BindForm(tid);
               

                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnflow.Value == "F")
            {
                if (hdnstatus.Value == "2" || hdnstatus.Value == "1")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                    pnlsign.Visible = false;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('show');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                }
            }
            if (hdnflow.Value == "R")
            {
                if (hdnstatus.Value == "13")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                    pnlsign.Visible = false;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);
                }
            }


        }
        public void Bindremarks(string regid)
        {
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionSign18ACT(regid, DistId);
            if (hdnstatus.Value == "13" || hdnstatus.Value == "12")
            {
                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString().ToLower() == "ao-return")
                        {
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                        "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                    "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                            "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                        "</div> </div> </div> </div> <hr />";
                            break;
                        }
                        else
                        {
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                                                        "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                                                    "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                                                            "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                                                        "</div> </div> </div> </div> <hr />";
                        }
                    }

                }
            }
            else if (hdnstatus.Value == "2" || hdnstatus.Value == "11" || hdnstatus.Value == "1")
            {
                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString().ToLower() == "ao")
                        {
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                        "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                    "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                            "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                        "</div> </div> </div> </div> <hr />";
                            break;
                        }
                        else
                        {
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                         "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                             "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                         "</div> </div> </div> </div> <hr />";
                        }
                    }

                }
            }
            liremarks.Text = dynamictag;
        }
        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;

        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {

                Updatestatus(hdnregid.Value, "11", txtremarks.Text, "");

            }
            catch (Exception ex)
            {

            }
        }

        public void Updatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "";
            string user = hfuserid.Value;
            string path = hdnpath.Value;

            bool res = rbal.UpdateAOApproverejectstatus18ACT(status, regid, remarks, user, fstatus, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status == "11")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Section Asst. Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    BindAORequestReport("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }

                if (status == "12")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to DRO Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    BindAORequestReport("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }

            }
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
            //if (hdnflow.Value=="F")
            //{
            //    newfile = regid + "_" + dt + "_AONotes.pdf";
            //}
            //else
            //{
            //    newfile = regid + "_" + dt + "_AOReturnNotes.pdf";
            //}
            //string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //if (File.Exists(path))
            //{
            //    string aopath = "";
            //    string oldFile = path;
            //    if (hdnflow.Value == "F")
            //    {
            //        aopath = AddDataToNewPage(oldFile, n);
            //    }
            //    else
            //    {
            //        aopath = AddDataToNewPageReturn(oldFile, n);
            //    }

            //}

        }

        protected string AddDataToNewPage(string opath, string newpath)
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
                    ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 310, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 240, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 230, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                    ct.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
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

                    ColumnText ct = new ColumnText(stamper.GetOverContent(1));

                    iTextSharp.text.Rectangle rect = new iTextSharp.text.Rectangle(46, 190, 530, 36);
                    ct.SetSimpleColumn(36, 36, PageSize.A4.Width - 36, PageSize.A4.Height - 175);
                    ct.Go();
                    iTextSharp.text.Rectangle rectangle = reader.GetPageSize(1);
                    int HfPgNumber = 1;
                    int pagenumbers = reader.NumberOfPages;
                    stamper.InsertPage(Convert.ToInt16(pagenumbers + 1), rectangle);
                    BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    PdfContentByte overContent = stamper.GetOverContent(pagenumbers + 1);


                    overContent.SaveState();
                    overContent.BeginText();
                    //Set the font and size
                    iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                    iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                    ColumnText c = new ColumnText(overContent);
                    ColumnText ct1 = new ColumnText(overContent);
                    ColumnText ct2 = new ColumnText(overContent);
                    iTextSharp.text.Font f = new iTextSharp.text.Font();
                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 750, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                    c.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }

        private static PdfPCell PhraseCell(Phrase phrase, int align)
        {
            PdfPCell cell = new PdfPCell(phrase);
            cell.BorderColor = iTextSharp.text.BaseColor.WHITE;
            cell.VerticalAlignment = PdfPCell.ALIGN_TOP;
            cell.HorizontalAlignment = align;
            cell.PaddingBottom = 2f;
            cell.PaddingTop = 0f;
            return cell;
        }
        protected void lnkback_Click(object sender, EventArgs e)
        {
            pnlgrid.Visible = true;
            pnlform.Visible = false;
            BindAORequestReport("");
        }

        protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Total")
                {
                    BindAORequestReport("");
                }
                else if (e.CommandName == "NotViewed")
                {
                    BindAORequestReport("1");
                }
                else if (e.CommandName == "Opened")
                {
                    BindAORequestReport("2");
                }
                else if (e.CommandName == "ReturnedTODRO")
                {
                    BindAORequestReport("12");
                }
                else if (e.CommandName == "ForwardedtoSA")
                {
                    BindAORequestReport("11");
                }
                else if (e.CommandName == "ReturnedFromSA")
                {
                    BindAORequestReport("13");
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            Updatestatus(hdnregid.Value, "12", txtremarks.Text, "");
        }

    }
}