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
    public partial class LaoReqRpt1 : System.Web.UI.Page
    {

        RequestsBAL rbal = new RequestsBAL();
        string DistId = string.Empty;
        private readonly object Element;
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
                        BindColRequestReport("");

                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void BindColRequestReport(string DistId)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                 DistId = portalUser.District_ID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetLaoRequestReportLAO(DistId);
                //if (ds.Tables[0].Rows.Count > 0)
                //{
                //    grdstatus.DataSource = ds.Tables[0];
                //    grdstatus.DataBind();
                //    // lbltotal.Text = ds.Tables[0].Rows[0]["Total_Requests"].ToString();
                //    // lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                //    //// lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                //    // lblapproved.Text = ds.Tables[0].Rows[0]["Forwarded_TO_JC"].ToString();

                //}

                //comment

                //if (ds.Tables[1].Rows.Count > 0)
                //{
                //    grdReqReport.DataSource = ds.Tables[1];
                //    grdReqReport.DataBind();

                //}
                //else
                //{
                //    grdReqReport.DataSource = ds.Tables[1];
                //    grdReqReport.DataBind();
                //}
                grdReqReport.DataSource = ds;
                grdReqReport.DataBind();
                //GridLAO.DataSource = ds;
                //GridLAO.DataBind();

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
            BindColRequestReport("");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            BindColRequestReport("1");
        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            BindColRequestReport("2");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            BindColRequestReport("3");
        }

        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    DataSet ds = rbal.GetRequestsByCOLid(tid);

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        hdnregid.Value = tid;
                        lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                        lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                        lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                        lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                        lblcost.Text = ds.Tables[0].Rows[0]["EstimatedCostOfProject"].ToString();
                        lbldate.Text = ds.Tables[0].Rows[0]["Date"].ToString();
                       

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
                        //txtremarks.ReadOnly = true;
                        //txtremarks.Text = "";
                        hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                        if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "1" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "2")
                        {


                            //ddlforwardto.Enabled = true;

                            rbal.UpdateCOLApproverejectstatus("2", tid, "", "", "", "");

                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                        }
                        else
                        {
                            //txtremarks.Visible = false;
                            //ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["Col_FilePath"].ToString());

                            //hlviewnotes.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Col_FilePath"].ToString());


                            //ddlforwardto.SelectedValue= ds.Tables[0].Rows[0]["COL_Forwarded"].ToString();
                            //ddlforwardto.Enabled = false;


                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                        }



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
            }
            catch (Exception)
            {

                throw;
            }
        }

        //protected void grvMergeHeader_RowCreated(object sender, GridViewRowEventArgs e)
        //{
        //    if (e.Row.RowType == DataControlRowType.Header)
        //    {
        //        GridView HeaderGrid = (GridView)sender;
        //        GridViewRow HeaderGridRow = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
        //        TableCell HeaderCell = new TableCell();
        //        HeaderCell.Text = "Department";
        //        HeaderCell.ColumnSpan = 2;
        //        HeaderGridRow.Cells.Add(HeaderCell);

        //        HeaderCell = new TableCell();
        //        HeaderCell.Text = "Employee";
        //        HeaderCell.ColumnSpan = 2;
        //        HeaderGridRow.Cells.Add(HeaderCell);

        //        grdReqReport.Controls[0].Controls.AddAt(0, HeaderGridRow);

        //    }
        //}

        //protected void btnaccept_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        Updatestatus(hdnregid.Value, "3", txtremarks.Text, "1");
        //        //string forward = ddlforwardto.SelectedValue.ToString();
        //        //if (forward=="1")
        //        //{
        //        //    Updatestatus(hdnregid.Value, "3", txtremarks.Text, "1");
        //        //}
        //        //else if (forward == "2")
        //        //{
        //        //    Updatestatus(hdnregid.Value, "4", txtremarks.Text, "2");
        //        //}
        //        //else if (forward == "3")
        //        //{
        //        //    Updatestatus(hdnregid.Value, "5", txtremarks.Text, "3");

        //        //}

        //    }
        //    catch (Exception ex)
        //    {

        //    }
        //}

        //public void Updatestatus(string regid, string status, string remarks, string fstatus)
        //{

        //    string user = hfuserid.Value;
        //    string path = GenerateNotes(regid);
        //    //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
        //    //string filename = Path.GetFileNameWithoutExtension(path);
        //    //string newfile = filename+"_"+dt + "_COL.pdf";
        //    //string n=Path.GetDirectoryName(path)+"\\"+ newfile;
        //    //string npath = path.Replace(filename, newfile);
        //    if (File.Exists(path))
        //    {

        //        //string oldFile = path;
        //        //string newFile = npath;
        //        //string colpath=  AddDataToNewPage(oldFile, n);
        //        bool res = rbal.UpdateCOLApproverejectstatus(status, regid, remarks, user, fstatus, path);
        //        if (res)
        //        {

        //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to JC Successfully','success');", true);
        //            //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
        //            BindColRequestReport("");
        //            pnlgrid.Visible = true;
        //            pnlform.Visible = false;


        //        }
        //        //using (var reader = new PdfReader(oldFile))
        //        //{
        //        //    using (var fileStream = new FileStream(newFile, FileMode.OpenOrCreate, FileAccess.Write))
        //        //    {
        //        //        var document = new iTextSharp.text.Document(reader.GetPageSizeWithRotation(1));
        //        //        var writer = PdfWriter.GetInstance(document, fileStream);

        //        //        document.Open();
        //        //        document.NewPage();
        //        //        Paragraph p2 = new Paragraph("This is Second Page");
        //        //        document.Add(p2);
        //        //        //Add the paragarh to the document  
        //        //                         //int pageno = reader.NumberOfPages;
        //        //                         //for (var i = 1; i <= reader.NumberOfPages; i++)
        //        //                         //{


        //        //        //    var baseFont = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        //        //        //    var importedPage = writer.GetImportedPage(reader, i);

        //        //        //    var contentByte = writer.DirectContent;
        //        //        //    contentByte.BeginText();
        //        //        //    contentByte.SetFontAndSize(baseFont, 8);
        //        //        //    if (i == pageno)
        //        //        //    {

        //        //        //        contentByte.ShowTextAligned(PdfContentByte.ALIGN_LEFT, txtremarks.Text, 50, 750, 0);
        //        //        //        //var multiLineString = "Hello,\r\nWorld!".Split('\n');

        //        //        //        //foreach (var line in multiLineString)
        //        //        //        //{
        //        //        //        //    contentByte.ShowTextAligned(PdfContentByte.ALIGN_LEFT, line, 200, 200, 0);
        //        //        //        //}

        //        //        //    }

        //        //        //    contentByte.EndText();
        //        //        //    contentByte.AddTemplate(importedPage, 0, 0);
        //        //        //}

        //        //        document.Close();
        //        //        writer.Close();
        //        //    }
        //        //}

        //    }



        //}

        //public string GenerateNotes(string id)
        //{
        //    string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
        //    string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + id + "\\" + id + dt + "_COLNotes.pdf";

        //    BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        //    BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        //    using (FileStream fs = new FileStream(fpath, FileMode.Create, FileAccess.Write, FileShare.None))
        //    {
        //        using (iTextSharp.text.Document doc = new iTextSharp.text.Document(PageSize.A4, 2, 2, 10, 10))
        //        {
        //            PdfContentByte overContent;
        //            using (PdfWriter writer = PdfWriter.GetInstance(doc, fs))
        //            {
        //                //Open document for writing
        //                doc.Open();
        //                //Insert page
        //                doc.NewPage();
        //                //Alias to DirectContent
        //                overContent = writer.DirectContent;
        //                overContent.SaveState();
        //                overContent.BeginText();
        //                //Set the font and size
        //                iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
        //                iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
        //                ColumnText ct = new ColumnText(overContent);
        //                ColumnText ct1 = new ColumnText(overContent);
        //                ColumnText ct2 = new ColumnText(overContent);
        //                iTextSharp.text.Font f = new iTextSharp.text.Font();
        //                ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
        //                ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 750, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
        //                ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

        //                ct.Go();
        //                ct1.Go();
        //                ct2.Go();
        //                //overContent.SaveState();
        //                //overContent.BeginText();
        //                //overContent.SetFontAndSize(font, 8);
        //                //overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 800, 0);
        //                //overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtremarks.Text, 40, 785, 0);

        //                //overContent.SetFontAndSize(Boldfont, 8);
        //                //overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, hfname.Value, 500, 785, 0);
        //                //overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + hfdesignation.Value + ")", 500, 775, 0);

        //                // overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
        //                overContent.EndText();
        //                overContent.RestoreState();

        //                doc.Close();
        //            }
        //        }
        //    }
        //    return fpath;
        //}

        //public void Updatestatus(string regid, string status, string remarks, string fstatus)
        //{

        //    string user = hfuserid.Value;
        //    //string path = GenerateNotes(regid);
        //    //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
        //    //string filename = Path.GetFileNameWithoutExtension(path);
        //    //string newfile = filename+"_"+dt + "_COL.pdf";
        //    //string n=Path.GetDirectoryName(path)+"\\"+ newfile;
        //    //string npath = path.Replace(filename, newfile);
        //    if (File.Exists(path))
        //    {

        //        //string oldFile = path;
        //        //string newFile = npath;
        //        //string colpath=  AddDataToNewPage(oldFile, n);
        //        bool res = rbal.UpdateCOLApproverejectstatus(status, regid, remarks, user, fstatus, path);
        //        if (res)
        //        {

        //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to JC Successfully','success');", true);
        //            //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
        //            BindColRequestReport("");
        //            pnlgrid.Visible = true;
        //            pnlform.Visible = false;


        //        }
        //        //using (var reader = new PdfReader(oldFile))
        //        //{
        //        //    using (var fileStream = new FileStream(newFile, FileMode.OpenOrCreate, FileAccess.Write))
        //        //    {
        //        //        var document = new iTextSharp.text.Document(reader.GetPageSizeWithRotation(1));
        //        //        var writer = PdfWriter.GetInstance(document, fileStream);

        //        //        document.Open();
        //        //        document.NewPage();
        //        //        Paragraph p2 = new Paragraph("This is Second Page");
        //        //        document.Add(p2);
        //        //        //Add the paragarh to the document  
        //        //                         //int pageno = reader.NumberOfPages;
        //        //                         //for (var i = 1; i <= reader.NumberOfPages; i++)
        //        //                         //{


        //        //        //    var baseFont = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        //        //        //    var importedPage = writer.GetImportedPage(reader, i);

        //        //        //    var contentByte = writer.DirectContent;
        //        //        //    contentByte.BeginText();
        //        //        //    contentByte.SetFontAndSize(baseFont, 8);
        //        //        //    if (i == pageno)
        //        //        //    {

        //        //        //        contentByte.ShowTextAligned(PdfContentByte.ALIGN_LEFT, txtremarks.Text, 50, 750, 0);
        //        //        //        //var multiLineString = "Hello,\r\nWorld!".Split('\n');

        //        //        //        //foreach (var line in multiLineString)
        //        //        //        //{
        //        //        //        //    contentByte.ShowTextAligned(PdfContentByte.ALIGN_LEFT, line, 200, 200, 0);
        //        //        //        //}

        //        //        //    }

        //        //        //    contentByte.EndText();
        //        //        //    contentByte.AddTemplate(importedPage, 0, 0);
        //        //        //}

        //        //        document.Close();
        //        //        writer.Close();
        //        //    }
        //        //}

        //    }



        //}

        public string GeneratePdfs(string id)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + id + "\\" + id + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"].ToString() + "\\" + id))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"].ToString() + "\\" + id);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/Form1.aspx?t=" + id;


                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"];


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path + "\\" + id;
                    var wkhtml = pathEXE + "Amaravathiack.exe";

                    //   var wkhtmlDir = @"D:\Pdf\ICG\";
                    //   var wkhtml = @"D:\PDFEXE\IncomeGen.exe";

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
                        p.StartInfo.Arguments = switches + " " + url + " " + id + ".pdf";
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
                    result = false;
                }


            }

            return fpath;
        }

        //protected string AddDataToNewPage(string opath, string newpath)
        //{
        //    String pathin = opath;
        //    String pathout = newpath;
        //    FileInfo fi = new FileInfo(pathin);

        //    using (PdfReader reader = new PdfReader(pathin))
        //    {


        //        using (PdfStamper stamper = new PdfStamper(reader, new FileStream(pathout, FileMode.OpenOrCreate)))
        //        {


        //            PdfPCell cell = null;
        //            PdfPTable table = null;

        //            ColumnText ct = new ColumnText(stamper.GetOverContent(1));

        //            iTextSharp.text.Rectangle rect = new iTextSharp.text.Rectangle(46, 190, 530, 36);
        //            ct.SetSimpleColumn(36, 36, PageSize.A4.Width - 36, PageSize.A4.Height - 175);
        //            ct.Go();
        //            iTextSharp.text.Rectangle rectangle = reader.GetPageSize(1);
        //            int HfPgNumber = 1;
        //            int pagenumbers = reader.NumberOfPages;
        //            stamper.InsertPage(Convert.ToInt16(1), rectangle);
        //            BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        //            BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        //            PdfContentByte overContent = stamper.GetOverContent(pagenumbers + 1);

        //            overContent.SaveState();
        //            overContent.BeginText();
        //            overContent.SetFontAndSize(font, 8);
        //            overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtremarks.Text, 40, 770, 0);
        //            overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 755, 0);
        //            overContent.SetFontAndSize(Boldfont, 8);
        //            overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, hfname.Value, 500, 755, 0);
        //            overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + hfdesignation.Value + ")", 500, 745, 0);

        //            // overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
        //            overContent.EndText();
        //            overContent.RestoreState();
        //            stamper.Close();
        //            reader.Close();
        //        }
        //    }
        //    return newpath;
        //}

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
            BindColRequestReport("");
        }

        //protected void GridLAO_PreRender(object sender, EventArgs e)
        //{
        //    if (GridLAO.Rows.Count > 0)
        //    {
        //        GridLAO.UseAccessibleHeader = true;
        //        GridLAO.HeaderRow.TableSection = TableRowSection.TableHeader;
        //        GridLAO.FooterRow.TableSection = TableRowSection.TableFooter;
        //    }
        //}

        //protected void grdstatus_PreRender(object sender, EventArgs e)
        //{
        //    if (grdstatus.Rows.Count > 0)
        //    {
        //        grdstatus.UseAccessibleHeader = true;
        //        grdstatus.HeaderRow.TableSection = TableRowSection.TableHeader;
        //        grdstatus.FooterRow.TableSection = TableRowSection.TableFooter;
        //    }
        //}

        //protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)
        //{
        //    try
        //    {
        //        if (e.CommandName == "Total")
        //        {
        //            BindColRequestReport("");
        //        }
        //        else if (e.CommandName == "NotViewed")
        //        {
        //            BindColRequestReport("1");
        //        }
        //        else if (e.CommandName == "Opened")
        //        {
        //            BindColRequestReport("2");
        //        }
        //        else if (e.CommandName == "ForwardedtoJC")
        //        {
        //            BindColRequestReport("3");
        //        }
        //        else if (e.CommandName == "ReturnedfromJC")
        //        {
        //            BindColRequestReport("4");
        //        }

        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        //protected void lnkaddnotes_Click(object sender, EventArgs e)
        //{
        //    txtremarks.Visible = true;
        //    txtremarks.ReadOnly = false;
        //    ipdf.Visible = false;
        //    txtremarks.Focus();
        //    if (hdnstatus.Value == "1" || hdnstatus.Value == "2")
        //    {
        //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
        //    }
        //    else
        //    {
        //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
        //    }
        //}

        //protected void lnkviewpdf_Click(object sender, EventArgs e)
        //{
        //    txtremarks.Visible = false;
        //    ipdf.Visible = true;
        //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

        //}
    }
}