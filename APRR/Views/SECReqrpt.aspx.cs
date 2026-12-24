using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class SECReqrpt : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        string DistId = string.Empty;
        private readonly object Element;

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

                //SendSMSService sm = new SendSMSService();
                //sm.Sendmessage();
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
                        string RegistrationID = "";
                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            DistId = portalUser.District_ID.ToString();
                        }
                        BindSECRequestReport("");
                        //#region Dropdownbinding
                        //if (Request.QueryString["?enc"] != null)
                        //{
                        //    string Createdbyid = "";
                        //    string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        //    string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                        //    string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                        //    RegistrationID = QueryStringparameters[0].Split('=')[1];

                        //    BindForm(RegistrationID);
                        //}
                        //#endregion
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void BindSECRequestReport(string status)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string UserID = portalUser.UserID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetSECRequestReport(UserID, status);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdstatus.DataSource = ds.Tables[0];
                    grdstatus.DataBind();
                    // lbltotal.Text = ds.Tables[0].Rows[0]["Total_Requests"].ToString();
                    // lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                    //// lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                    // lblapproved.Text = ds.Tables[0].Rows[0]["Forwarded_TO_JC"].ToString();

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
                    grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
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

            //GridViewRow gvRow = e.Row;
            //if (gvRow.RowType == DataControlRowType.Header)
            //{
            //    if (gvRow.Cells[5].Text == "Agriculture Land (In Acrs.)")
            //    {
            //        gvRow.Cells.Remove(gvRow.Cells[5]);
            //        GridViewRow gvHeader = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //        TableCell headerCell0 = new TableCell()
            //        {
            //            Text = "Total Land area Required",
            //            HorizontalAlign = HorizontalAlign.Center,
            //            RowSpan = 2
            //        };

            //        gvHeader.Cells.Add(headerCell0);

            //        grdReqReport.Controls[0].Controls.AddAt(5, gvHeader);
            //    }
            //}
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
            BindSECRequestReport("");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            BindSECRequestReport("1");
        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            BindSECRequestReport("2");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            BindSECRequestReport("3");
        }

        public void BindForm(string tid)
        {
            DataSet ds = rbal.GetRequestsBySECid(tid);

            if (ds.Tables[0].Rows.Count > 0)
            {
                hdnregid.Value = tid;
                hfcreatedby.Value = ds.Tables[0].Rows[0]["Create_By"].ToString();
                lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();

                lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                lblcost.Text = ds.Tables[0].Rows[0]["EstimatedCostOfProject"].ToString();
                 lbldate.Text= ds.Tables[0].Rows[0]["Date"].ToString();
                Session["ProjectID"] = tid;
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

                //  ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["File_Path"].ToString());
                // bytes = FileToByteArray(ds.Tables[0].Rows[0]["File_Path"].ToString());
                //if (ds.Tables[0].Rows[0]["Status_Name"].ToString() == "Approved" || ds.Tables[0].Rows[0]["Status_Name"].ToString() == "Clarification Needed")
                //{
                //    btnaccept.Visible = false;
                //    btnreject.Visible = false;
                //}
                //else
                //{
                //    btnaccept.Visible = true;
                //    btnreject.Visible = true;
                //}

                pnlgrid.Visible = false;
                pnlform.Visible = true;

                txtremarks.Text = "";
                if (ds.Tables[0].Rows[0]["Sec_Flag"].ToString()=="F")
                {
                    lnkaddnotes.Visible = false;
                    lnkviewpdf.Visible = true;
                    txtremarks.Visible = false;
                    pnlsign.Visible = true;
                    string dynamictag = string.Empty;
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + ds.Tables[0].Rows[0]["Sec_Remarks"].ToString() + "</p>" +
                                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["Sec_Update_Date"].ToString() + "</p>" +
                                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + hfuserid.Value + "</p>" +
                                                              "<p class='m-0'>(" + hfdesignation.Value + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                          "</div> </div> </div> </div> <hr />";
                    liremarks.Text = dynamictag;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                }
                else if (ds.Tables[0].Rows[0]["Sec_Flag"].ToString() == "N")
                {
                    lnkaddnotes.Visible = true;
                    lnkviewpdf.Visible = false;
                    txtremarks.Visible = true;
                    pnlsign.Visible = false;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                }

                hdnstatus.Value = ds.Tables[0].Rows[0]["Sec_Flag"].ToString();
             
             

            }

        }
        public void Bindremarks(string regid)
        {
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionSign(regid, DistId);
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
            else if (hdnstatus.Value == "3" || hdnstatus.Value == "2" || hdnstatus.Value == "1")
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

        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                Updatestatus(hdnregid.Value, "3", txtremarks.Text, "1");
                //string forward = ddlforwardto.SelectedValue.ToString();
                //if (forward=="1")
                //{
                //    Updatestatus(hdnregid.Value, "3", txtremarks.Text, "1");
                //}
                //else if (forward == "2")
                //{
                //    Updatestatus(hdnregid.Value, "4", txtremarks.Text, "2");
                //}
                //else if (forward == "3")
                //{
                //    Updatestatus(hdnregid.Value, "5", txtremarks.Text, "3");

                //}

            }
            catch (Exception ex)
            {

            }
        }
        public void Updatestatus(string regid, string status, string remarks, string fstatus)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string newfile = "", jcpath = "";
            string user = hfuserid.Value;
            string path = "";
            bool res = rbal.UpdateSECApproverejectstatus(regid, remarks, user);
            if (res)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Collector Successfully','success');", true);
                //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                BindSECRequestReport("");
                pnlgrid.Visible = true;
                pnlform.Visible = false;


            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Request Failed to forward','error');", true);
                //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                BindSECRequestReport("");
                pnlgrid.Visible = true;
                pnlform.Visible = false;
            }


        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            Updatestatus(hdnregid.Value, "14", txtremarks.Text, "");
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

                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 140, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 70, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 60, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                    c.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }
        protected string AddDataToNewPageReturnCOLtoLAO(string opath, string newpath)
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
            BindSECRequestReport("");
        }

        protected void grdstatus_PreRender(object sender, EventArgs e)
        {
            if (grdstatus.Rows.Count > 0)
            {
                grdstatus.UseAccessibleHeader = true;
                grdstatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdstatus.FooterRow.TableSection = TableRowSection.TableFooter;

            }
        }

        protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Total")
                {
                    BindSECRequestReport("");
                }
                else if (e.CommandName == "NotViewed")
                {
                    BindSECRequestReport("1");
                }
                else if (e.CommandName == "Opened")
                {
                    BindSECRequestReport("2");
                }
                else if (e.CommandName == "ForwardedtoJC")
                {
                    BindSECRequestReport("3");
                }
                else if (e.CommandName == "ReturnedfromJC")
                {
                    BindSECRequestReport("4");
                }
                else if (e.CommandName == "Approved")
                {
                    BindSECRequestReport("14");
                }
                else if (e.CommandName == "LAO")
                {
                    BindSECRequestReport("16");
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
                txtremarks.Visible = true;
                pnlsign.Visible = false;
                //ipdf.Visible = false;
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
                    //ipdf.Visible = false;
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
            //  ipdf.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

        }

        protected void grdReqReport_DataBound(object sender, EventArgs e)
        {

        }

        protected void grdReqReport_DataBound1(object sender, EventArgs e)
        {
            if (grdReqReport.Rows.Count > 0)
            {
                grdReqReport.UseAccessibleHeader = true;
                grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
            }
            GridViewRow row = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);
            TableHeaderCell cell = new TableHeaderCell();
            cell.Text = "Customers";
            cell.ColumnSpan = 2;
            row.Controls.Add(cell);

            cell = new TableHeaderCell();
            cell.ColumnSpan = 2;
            cell.Text = "Employees";
            row.Controls.Add(cell);

            row.BackColor = ColorTranslator.FromHtml("#3AC0F2");
            grdReqReport.HeaderRow.Parent.Controls.AddAt(0, row);
        }

        protected void grdReqReport_RowCreated(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                GridView HeaderGrid = (GridView)sender;
                GridViewRow HeaderGridRow = new GridViewRow(0, 4, DataControlRowType.Header,
                                                            DataControlRowState.Insert);  //creating new Header Type 
                TableCell HeaderCell = new TableCell(); //creating HeaderCell
                HeaderCell.Text = "Department";
                HeaderCell.ColumnSpan = 2;
                HeaderGridRow.Cells.Add(HeaderCell);//Adding HeaderCell to header.



                grdReqReport.Controls[0].Controls.AddAt(0, HeaderGridRow);
            }
        }

        protected void btnfowardLAO_Click(object sender, EventArgs e)
        {
            try
            {
                DataSet ds = rbal.GetRequestsByCOLid(hdnregid.Value);
                if (ds.Tables[0].Rows[0]["Exemption_Flag"].ToString() == "Y" || ds.Tables[0].Rows[0]["NonExemption_Flag"].ToString() == "Y")
                {
                    string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    string regid = hdnregid.Value;
                    //DataSet dspath = rbal.GetRequestsByCOLid(regid);
                    //string apppath = ds.Tables[0].Rows[0]["COL_Approval_FilePath"].ToString();
                    //string   newfile = regid + "_" + dt + "_COLForwardNotes.pdf";
                    //string n = Path.GetDirectoryName(apppath) + "\\" + newfile;
                    // string Forwardnewpath = AddDataToNewPageForward(apppath, n);


                    string user = hfuserid.Value;
                    string path = "";
                    //   path = GenerateNotesCOLtoLAO(regid);

                    bool res = rbal.UpdateCOLTOLAOApproverejectstatus("16", hdnregid.Value, txtremarks.Text, hfuserid.Value, "", "", "");
                    if (res)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        DataSet cds = rbal.GetAppointmentscount(hdnregid.Value, portalUser.District_ID, "LAO");
                        if (cds.Tables[0].Rows.Count > 0)
                        {
                            if (cds.Tables[0].Rows[0][0].ToString() == "0")
                            {
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                title: 'Updated!',
                text: 'Request Forwarded Successfully, Please Assign LAO to the Project',
                icon: 'success'
            
            }).then((value) => {
                window.location ='AppointmentofLAO.aspx';
            });", true);
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to LAO Successfully','success');", true);
                                BindSECRequestReport("");
                                pnlgrid.Visible = true;
                                pnlform.Visible = false;
                            }
                        }

                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to LAO Successfully','success');", true);
                        //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                        //BindColRequestReport("");
                        //pnlgrid.Visible = true;
                        //pnlform.Visible = false;

                        //Response.Redirect("AppointmentofLAO.aspx");

                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidelaobuttonforwardclick('show');", true);

                    return;
                }
            }
            catch (Exception)
            {

                throw;
            }


        }
        public string savefile(FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRSIALetter"] + hfcreatedby.Value + "\\" + hdnregid.Value + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                string ext = Path.GetFileNameWithoutExtension(file.FileName);
                string ty = Path.GetExtension(file.FileName);
                String ret = Regex.Replace(ext.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret + dt + ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }

        public string GetIP()
        {
            string ipaddress = string.Empty; ;
            ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            if (ipaddress == "" || ipaddress == null)
                ipaddress = Request.ServerVariables["REMOTE_ADDR"];

            return ipaddress;
        }

     
      

      
    }
}