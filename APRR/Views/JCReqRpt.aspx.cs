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
    public partial class JCReqRpt : System.Web.UI.Page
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
                        BindJCRequestReport("");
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
        protected void BindJCRequestReport(string status)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetJCRequestReport(DistId, status);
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
            //        lnkupdate.NavigateUrl = "~/Views/AppendixDocuments.aspx?t=" + Encrypted.EncyptIt(hdnregid.Value);
            //    }
            //}
        }

        protected void lnktotal_Click(object sender, EventArgs e)
        {
            BindJCRequestReport("");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            BindJCRequestReport("1");
        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            BindJCRequestReport("2");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            BindJCRequestReport("4");
        }

        public void BindForm(string tid)
        {
            DataSet ds = rbal.GetRequestsByJCid(tid);

            if (ds.Tables[0].Rows.Count > 0)
            {
                hdnsignedData.Value = "";
                hdnregid.Value = tid;
                lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                lblcost.Text = ds.Tables[0].Rows[0]["EstimatedCostOfProject"].ToString();
                lbldate.Text = ds.Tables[0].Rows[0]["Date"].ToString();
                Session["ProjectID"] = tid;
                hfcreatedby.Value = ds.Tables[0].Rows[0]["Created_By"].ToString();
                hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("CRR=" + tid);
                if (ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString() != "")
                {
                    hlagricombined.Visible = true;
                    hlagricombined.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString());
                }
                else
                {
                    hlagricombined.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString() != "")
                {
                    hlagridpr.Visible = true;
                    hlagridpr.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString());
                }
                else
                {
                    hlagridpr.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString() != "")
                {
                    hlnonagricombined.Visible = true;
                    hlnonagricombined.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString());
                }
                else
                {
                    hlnonagricombined.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString() != "")
                {
                    hlnonagridpr.Visible = true;
                    hlnonagridpr.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString());
                }
                else
                {
                    hlnonagridpr.Visible = false;
                }

                pnlgrid.Visible = false;
                pnlform.Visible = true;

                txtremarks.Text = "";
                hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                hdnflow.Value = ds.Tables[0].Rows[0]["Flow"].ToString();
                // ipdf.Attributes["src"] = null;
                //if (ds.Tables[0].Rows[0]["DRO_Return_FilePath"].ToString()!="")
                //{
                //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["DRO_Return_FilePath"].ToString());
                //}
                //else if (ds.Tables[0].Rows[0]["JC_FilePath"].ToString() != "")
                //{
                //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["JC_FilePath"].ToString());
                //}
                //else if (ds.Tables[0].Rows[0]["COL_FilePath"].ToString() != "")
                //{
                //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_FilePath"].ToString());
                //}


                if (ds.Tables[0].Rows[0]["Flow"].ToString() == "F")
                {
                    //hdnfilepath.Value = ds.Tables[0].Rows[0]["Col_FilePath"].ToString();


                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "2" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "1")
                    {
                        txtremarks.Visible = false;
                        pnlsign.Visible = true;

                        rbal.UpdateJCApproverejectstatus("2", tid, "", "", "", "");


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
                    hdnfilepath.Value = ds.Tables[0].Rows[0]["DRO_Return_FilePath"].ToString();


                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "7")
                    {

                        txtremarks.Visible = false;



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

        public void Bindremarks(string regid)
        {
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionSign(regid, DistId);
            if (hdnstatus.Value == "7" || hdnstatus.Value == "6")
            {
                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString().ToLower() == "jc-return")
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
            else if (hdnstatus.Value == "2" || hdnstatus.Value == "5" || hdnstatus.Value == "1")
            {
                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString().ToLower() == "jc")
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
        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnflow.Value=="F")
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
                if (hdnstatus.Value == "7")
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

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;
        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
              
                Updatestatus(hdnregid.Value,"5", txtremarks.Text, "");
              
            }
            catch (Exception ex)
            {

            }
        }
        public void Updatestatus(string regid, string status, string remarks,string fstatus)
        {
            string newfile = "", jcpath="";
            string user = hfuserid.Value;
            string path = hdnfilepath.Value;
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
           // string filename = Path.GetFileNameWithoutExtension(path);
            bool res = rbal.UpdateJCApproverejectstatus(status, regid, remarks, user, fstatus, jcpath);
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status == "5")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to DRO Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    BindJCRequestReport("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
                if (status == "6")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to Collector Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    BindJCRequestReport("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }



            }
            //if (hdnflow.Value=="F")
            //{
            //    newfile = regid + "_" + dt + "_JCNotes.pdf";
            //}
            //else
            //{
            //    newfile = regid + "_" + dt + "_JCReturnNotes.pdf";
            //}
            //string n = Path.GetDirectoryName(path) + "\\" + newfile;

            //if (File.Exists(path))
            //{
            //    string oldFile = path;

            //    if (hdnflow.Value == "F")
            //    {
            //        jcpath = AddDataToNewPage(oldFile, n);
            //    }
            //    else
            //    {
            //        jcpath = AddDataToNewPageReturn(oldFile, n);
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
                    ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 650, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 580, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 570, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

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
                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 480, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 410, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 400, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);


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
            BindJCRequestReport("");
        }

        protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Total")
                {
                    BindJCRequestReport("");
                }
                else if (e.CommandName == "NotViewed")
                {
                    BindJCRequestReport("1");
                }
                else if (e.CommandName == "Opened")
                {
                    BindJCRequestReport("2");
                }
                else if (e.CommandName == "Forwardedtodro")
                {
                    BindJCRequestReport("5");
                }
                else if (e.CommandName == "ReturnedTOCollector")
                {
                    BindJCRequestReport("6");
                }
                else if (e.CommandName == "ReturnedFromDRO")
                {
                    BindJCRequestReport("7");
                }
              
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            Updatestatus(hdnregid.Value, "6", txtremarks.Text, "");
        }

       

    }
}