using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.pdf.parser;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class AddDocument : System.Web.UI.Page
    {
        string path = "";


        protected void Page_Load(object sender, EventArgs e)
        {
            string filepath1 = null;
            // string filepath1 = ConfigurationManager.AppSettings["SignDoc1"] ;
            hdnNewfilepath.Value = filepath1;
        }
        protected void btnupload_Click(object sender, EventArgs e)
        {
            try
            {
                if (fupload.HasFile)

                {
                    string str = Path.GetExtension(fupload.PostedFile.FileName);
                    HttpPostedFile file = fupload.PostedFile;
                    string filename = fupload.PostedFile.FileName;

                    var Foldertimestamp = DateTime.Now.ToString("yyyymmddhhmmss");
                    var DestFolderPath = @"E:\UploadFiles\" + Foldertimestamp;
                    if (!Directory.Exists(DestFolderPath))
                    {
                        Directory.CreateDirectory(DestFolderPath);
                    }
                    foreach (HttpPostedFile uploadedFile in fupload.PostedFiles)
                    {
                        //path = ConfigurationManager.AppSettings["SignDoc"] + ".pdf";
                        string fixpath = Path.Combine(DestFolderPath, uploadedFile.FileName);

                        uploadedFile.SaveAs(fixpath);
                        hdnfilepath.Value = fixpath;

                        if (fupload.FileName != "" && Path.GetExtension(fupload.FileName) == ".pdf")
                        {
                            filename = filename.Substring(0, 1).ToUpper() + filename.Substring(1).ToLower();
                            //string[] filepaths = Directory.GetFiles(@"E:\UploadFiles\");

                            // ReadPDFfile(fixpath);
                            iTextSharp.text.Document doc = new iTextSharp.text.Document();
                            PdfWriter.GetInstance(doc, new FileStream(fixpath, FileMode.OpenOrCreate));
                            //PdfWriter.GetInstance(doc , new FileStream(@"E:\UploadFiles\", FileMode.OpenOrCreate,FileAccess.Write));
                            doc.Open();
                            doc.Add(new Phrase(txtinput.Text.Trim()));
                            doc.Close();
                            if (File.Exists(fixpath))
                            {
                                iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + fixpath);
                            }
                        }
                        // byte[] bytes = memoryStraem.ToArray();
                        // Response.ContentType = "application/pdf";
                        // Response.AppendHeader("Content-Disposition", "attachment; filename='" + fupload.FileName + ".pdf");
                        // Response.ContentType = "application/pdf";
                        // Response.Buffer = true;
                        // Response.Cache.SetCacheability(HttpCacheability.NoCache);
                        // Response.BinaryWrite(bytes);
                        // Response.End();
                        // Response.Close();
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('File upload PDF file');", true);
                        }

                    }

                }
                //ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('File Uploaded successfully');", true);




                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please upload PDF file');", true);
                }


            }

            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        public string ReadPDFfile(string filename)
        {
            try
            {
                string path = Server.MapPath(@"E:\Dev_Applications\APRRDocs\SignDocument\SignedDocument.pdf");


                HttpFileCollection filecol = Request.Files;
                // HttpPostedFile file = filecol[0];
                StringBuilder sb = new StringBuilder();

                //  if (!File.Exists(Filename))
                string Filepath = fupload.PostedFile.FileName;
                Filepath = fupload.PostedFile.FileName;

                using (PdfReader pdfReader = new PdfReader(Filepath))
                {
                    for (int page = 1; page <= pdfReader.NumberOfPages; page++)
                    {


                        ITextExtractionStrategy stratergy = new SimpleTextExtractionStrategy();


                        string currentext = PdfTextExtractor.GetTextFromPage(pdfReader, page, stratergy);
                        string newtext = txtinput.Text.Trim();
                        currentext = Encoding.UTF8.GetString(Encoding.Convert(Encoding.Default, Encoding.UTF8, Encoding.UTF8.GetBytes(currentext)));
                        newtext = Encoding.UTF8.GetString(ASCIIEncoding.Convert(Encoding.Default, Encoding.UTF8, Encoding.Default.GetBytes(currentext)));
                        sb.Append(currentext);
                        sb.Append(txtinput.Text.Trim());
                        pdfReader.Close();
                        //Label1.Text = currentext;
                        var pdfcontent = currentext;
                        var pdfcontent1 = newtext;
                        //Label1.Visible = false;
                        // Label1.Text = pdfcontent;
                        if ((pdfcontent == null) || (pdfcontent.Length <= 0) || (pdfcontent == ""))
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Do not Upload Empty PDF File');", true);
                            // ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please Uploaded File is Empty & Check Reupload file');", true);
                        }
                    }
                    txtinput.Text = sb.ToString();
                }
                return sb.ToString();
            }

            catch (Exception ex)
            {
                return ex.ToString();
            }

        }


        //protected string AddDataToNewPageForward(string path)
        //{


        //    String pathin = path;
        //    // String pathout = newpath;


        //    //  FileInfo fi = new FileInfo(pathin);
        //    using (PdfReader reader = new PdfReader(pathin))
        //    {
        //        using (PdfStamper stamper = new PdfStamper(reader, new FileStream(pathin, FileMode.Create)))
        //        {
        //            // string currentext = PdfTextExtractor.GetTextFromPage(pdfReader, page, stratergy);
        //            //var document = new iTextSharp.text.Document(reader.GetPageSizeWithRotation(1));
        //            //var writer = PdfWriter.GetInstance(document, fileStream);



        //            PdfPCell cell = null;
        //            PdfPTable table = null;


        //            iTextSharp.text.Rectangle rectangle = reader.GetPageSize(1);
        //            int HfPgNumber = 1;
        //            int pagenumbers = reader.NumberOfPages;
        //            stamper.InsertPage(Convert.ToInt16(pagenumbers), rectangle);
        //            BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        //            // BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        //            PdfContentByte overContent = stamper.GetOverContent(pagenumbers);
        //            overContent.SaveState();
        //            overContent.BeginText();
        //            // Set the font and size
        //            iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
        //            iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
        //            ColumnText ct = new ColumnText(overContent);
        //            ColumnText ct1 = new ColumnText(overContent);
        //            ColumnText ct2 = new ColumnText(overContent);
        //            iTextSharp.text.Font f = new iTextSharp.text.Font();
        //            ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtinput.Text, chunkfont)), 30, 480, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
        //            //ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 410, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
        //            //ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 400, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

        //            ct.Go();
        //            ct1.Go();
        //            ct2.Go();
        //            stamper.Close();
        //            reader.Close();


        //        }
        //    }
        //    return path;
        //}


        public string GenerateNotes()
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string file = string.Empty;
            string createdby = hfcreatedby.Value;
            string folder = ConfigurationManager.AppSettings["SignDoc"] + "\\" + createdby + "\\";
            if (!Directory.Exists(folder))
            {
                Directory.CreateDirectory(folder);
            }
            string fpath = ConfigurationManager.AppSettings["SignDoc"] + "\\" + createdby + "\\" + dt + "SignedDocument.pdf";
            
            string fixpath = ConfigurationManager.AppSettings["SignDoc"] + ".pdf";
            string fpath1 = Path.Combine(fixpath, createdby);
            //string n = Path.GetDirectoryName(path);
            //file = Path.GetFileName(fpath1);
            //string[] filepaths = Directory.GetFiles(@"E:\SignDoc\SignedDocument.pdf");
            //PdfReader pdfReader = new PdfReader(fpath);

            BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);

            using (FileStream fs = new FileStream(fpath1, FileMode.OpenOrCreate, FileAccess.Write, FileShare.None))
            {
                using (iTextSharp.text.Document doc = new iTextSharp.text.Document(PageSize.A4, 2, 2, 10, 10))
                {

                    PdfContentByte overContent;
                    using (PdfWriter writer = PdfWriter.GetInstance(doc,fs))
                    {
                        //Open document for writing
                        doc.Open();
                        //Insert page
                        //doc.NewPage();
                        //Alias to DirectContent
                        overContent = writer.DirectContent;
                        overContent.BeginText();
                        overContent.SaveState();

                        //Set the font and size
                        iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                        iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                        ColumnText ct = new ColumnText(overContent);
                        ColumnText ct1 = new ColumnText(overContent);
                        ColumnText ct2 = new ColumnText(overContent);
                        iTextSharp.text.Font f = new iTextSharp.text.Font();
                        ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtinput.Text, chunkfont)), 50, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                        //ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 750, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                        //ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                        ct.Go();
                        ct1.Go();
                        ct2.Go();
                        // overContent.SaveState();
                        // overContent.BeginText();
                        // overContent.SetFontAndSize(font, 8);
                        // overContent.ShowTextAligned(PdfContentByte.ALIGN_CENTER, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 800, 0);
                        // overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtinput.Text, 40, 785, 0);
                        // overContent.SetFontAndSize(Boldfont, 8);
                        // overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, hfname.Value, 500, 785, 0);
                        // overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + hfdesignation.Value + ")", 500, 775, 0);
                        // overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
                        overContent.EndText();
                        overContent.RestoreState();
                        doc.Close();
                    }
                }
            }
            if (File.Exists(fpath1))
            {
                iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + fpath1);
            }
            //ReadPDFfile(fpath);
            return fpath1;
        }


      

        protected void btnAddNotes_Click(object sender, EventArgs e)
        {
            GenerateNotes();
             //AddDataToNewPageForward(hdnfilepath.Value);
            // AddDataToNewPageForward(txtinput.Text);
        }

    }
}

