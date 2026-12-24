//using iTextSharp.text;
//using iTextSharp.text.pdf;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Text;
using iTextSharp.text.pdf.parser;

namespace APRR.Views
{
    public partial class SignDocument : System.Web.UI.Page
    {


        protected void Page_Load(object sender, EventArgs e)
        {

        }
        ////public void Generate(string file)
        ////{

        ////    string oldFile = "~/files/UploadFiles";
        ////   // string oldFile = "~/SignedDocument.pdf";
        ////    string newFile = @"E:\Dev_Applications\APRR\APRR\Files\SignedDocument.pdf";
        ////    //  string newFile = Server.MapPath(@"E:/SignedDocument.pdf");
        ////    RandomAccessFileOrArray RA = new RandomAccessFileOrArray(Request.MapPath(oldFile));
        ////    // E:\Dev_Applications\APRR\APRR\Files\SignedDocument.pdf
        ////    // open the reader
        ////    PdfReader reader = new PdfReader(RA.ToString());
        ////    // PdfReader reader = new PdfReader(oldFile);
        ////    Rectangle size = reader.GetPageSizeWithRotation(1);
        ////    iTextSharp.text.Document document = new iTextSharp.text.Document(size);

        ////    //    // open the writer
        ////    FileStream fs = new FileStream(newFile, FileMode.Create, FileAccess.Write);
        ////    PdfWriter writer = PdfWriter.GetInstance(document, fs);
        ////    document.Open();

        ////    //    // the pdf content
        ////    PdfContentByte cb = writer.DirectContent;

        ////    //    // select the font properties
        ////    BaseFont bf = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
        ////    cb.SetColorFill(BaseColor.DARK_GRAY);
        ////    cb.SetFontAndSize(bf, 8);

        ////    //    // write the text in the pdf content
        ////    cb.BeginText();
        ////    //    //string text = "Some random blablablabla...";
        ////    string text = txtinput.Text.Trim();
        ////    ////    put the alignment and coordinates here
        ////    cb.ShowTextAligned(1, text, 520, 640, 0);
        ////    cb.EndText();
        ////    cb.BeginText();
        ////    text = "Other random blabla...";
        ////    ////    put the alignment and coordinates here
        ////    cb.ShowTextAligned(2, text, 100, 200, 0);
        ////    cb.EndText();

        ////    ////    create the new page and add it to the pdf
        ////    PdfImportedPage page = writer.GetImportedPage(reader, 1);
        ////    cb.AddTemplate(page, 0, 0);

        ////    ////    close the streams and voilá the file should be changed :)
        ////    document.Close();
        ////    fs.Close();
        ////    writer.Close();
        ////    reader.Close();
        ////}

        ////protected void btnupload_Click(object sender, EventArgs e)
        ////{
        ////    Generate(txtinput.Text);




            //        public void new()
            //        {
            //         //GeneratePDF();
            //        //byte[] bytes = File.ReadAllBytes(Server.MapPath("~/SignedDocument.pdf"));
            //        //Response.Clear();
            //        //Response.Buffer = true;
            //        //Response.Charset = "";
            //        //Response.Cache.SetCacheability(HttpCacheability.NoCache);
            //        //Response.ContentType = "application/pdf";
            //        //Response.AppendHeader("Content-Disposition", "attachment; filename=SignedDocument.pdf");
            //        //Response.BinaryWrite(bytes);
            //        //Response.Flush();
            //        //Response.End();
            //        iTextSharp.text.Document document = new iTextSharp.text.Document(PageSize.A4, 10f, 10f, 10f, 0f);
            //    //string path = Server.MapPath("SignedDocument.pdf");
            //    //string path = Server.MapPath("E:\\Dev_Applications\\APRR\\APRR\\Files\\SignedDocument.pdf");
            //    string path = ConfigurationManager.AppSettings["SignDoc"] + ".pdf";



            //    PdfWriter.GetInstance(document, new FileStream(path, FileMode.Create));
            //        document.Open();
            //        document.Add(new Phrase(this.txtinput.Text.Trim()));
            //        document.Close();
            //        byte[] bytes = File.ReadAllBytes(Server.MapPath(path));

            //    Response.Clear();
            //        Response.Buffer = true;
            //        Response.Charset = "";
            //        Response.Cache.SetCacheability(HttpCacheability.NoCache);
            //        Response.ContentType = "application/pdf";
            //        Response.AppendHeader("Content-Disposition", "attachment; filename=SignedDocument.pdf");
            //        Response.BinaryWrite(bytes);
            //        Response.Flush();
            //        Response.End();
            //        //string file = Server.MapPath("~/files/doc1.pdf");

            //        // load the pdf document
            //        PdfDocument doc = new PdfDocument();
            //    //iTextSharp.text.Document document = new iTextSharp.text.Document(PageSize.A4, 2, 2, 10, 10);

            //    // add a new page to the document
            //    //document.Add(new Phrase(this.txtinput.Text.Trim()));

            //    //// create a new pdf font (component standard font)
            //    ////PdfFont font = doc.AddFont(PdfStandardFont.Helvetica);
            //    ////font.Size = 20;

            //    //// create text element and add it to the new page
            //    //PdfTextElement text = new PdfTextElement(100, 100,
            //    //    "Sample text added to an existing pdf document.", font);
            //    //document.Add(text);

            //    //// save pdf document
            //    //doc.Save(Response, false, "Sample.pdf");

            //    //// close pdf document
            //    //document.Close();
            //    //GetFile();
            //}

            //  protected void btnupload_Click(object sender, EventArgs e)

            //{
            //    //// the initial file
            //    //string file = Server.MapPath("~/files/doc1.pdf");

            //    //// load the pdf document
            //    //iPdfDocument doc = new PdfDocument(file);

            //    //// add a new page to the document
            //    //PdfPage page = doc.AddPage();

            //    //// create a new pdf font (component standard font)
            //    //PdfFont font = doc.AddFont(PdfStandardFont.Helvetica);
            //    //font.Size = 20;

            //    //// create text element and add it to the new page
            //    //PdfTextElement text = new PdfTextElement(100, 100,
            //    //    "Sample text added to an existing pdf document.", font);
            //    //page.Add(text);

            //    //// save pdf document
            //    //doc.Save(Response, false, "Sample.pdf");

            //    //// close pdf document
            //    //doc.Close();

            //}


            //protected void OnDownload(object sender, EventArgs e)
            //{
            //    GeneratePDF();
            //    byte[] bytes = File.ReadAllBytes(Server.MapPath("SignedDocument.pdf"));
            //    Response.Clear();
            //    Response.Buffer = true;
            //    Response.Charset = "";
            //    Response.Cache.SetCacheability(HttpCacheability.NoCache);
            //    Response.ContentType = "application/pdf";
            //    Response.AppendHeader("Content-Disposition", "attachment; filename=SignedDocument.pdf");
            //    Response.BinaryWrite(bytes);
            //    Response.Flush();
            //    Response.End();
            //}

            //private void GeneratePDF()
            //{
            //    string html = "<table cellpadding='5' cellspacing='0' style='border: 1px solid #ccc;font-size: 15pt'>";
            //    html += "<tr><td>Name :</td><td style='width:120px;border: 1px solid #ccc'>" + txtinput.Text.Trim() + "</td></tr>";
            //    html += "<tr><td>Age  :</td><td style='width:120px;border: 1px solid #ccc'>" + txtinput.Text.Trim() + "</td></tr>";
            //    html += "</table>";

            //    //using (System.IO.FileStream stream = new System.IO.FileStream(Server.MapPath("~/SignedDocument.pdf"), FileMode.OpenOrCreate))
            //    //{
            //    string path = Server.MapPath("~/SignedDocument.pdf");
            //    iTextSharp.text.Document document = new iTextSharp.text.Document(PageSize.A4, 2, 2, 10, 10);


            //    //iTextSharp.text.Document document = new iTextSharp.text.Document(PageSize.A4, 10f, 10f, 10f, 0f);

            //    //PdfWriter writer = PdfWriter.GetInstance(document, path);
            //    PdfWriter.GetInstance(document, new FileStream(path, FileMode.Create));
            //    document.Open();
            //    System.IO.StringReader sr = new StringReader(html);

            //    //XMLWorkerHelper.GetInstance().ParseXHtml(writer, document, sr);
            //    //XMLWorkerHelper.GetInstance().ParseXHtml(writer, document, sr);
            //    document.Close();
            //    //stream.Close();
            //    ////}
            //}
















            ////public void GetPDF()
            ////{


            ////    string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createdby + "\\" + id + "\\" + id + dt + "_COLNotes.pdf";

            ////    BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            ////    BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            ////    string fpath = Server.MapPath("~/SignedDocument.pdf");
            ////    using (FileStream fs = new FileStream(fpath, FileMode.Create, FileAccess.Write, FileShare.None))
            ////    {
            ////        using (iTextSharp.text.Document doc = new iTextSharp.text.Document(PageSize.A4, 2, 2, 10, 10))
            ////        {
            ////            PdfContentByte overContent;
            ////            using (PdfWriter writer = PdfWriter.GetInstance(doc, fs))
            ////            {
            ////                Open document for writing
            ////                doc.Open();
            ////                Insert page
            ////                doc.NewPage();
            ////                Alias to DirectContent
            ////                overContent = writer.DirectContent;
            ////                overContent.SaveState();
            ////                overContent.BeginText();
            ////                Set the font and size
            ////                iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
            ////                iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
            ////                ColumnText ct = new ColumnText(overContent);
            ////                ColumnText ct1 = new ColumnText(overContent);
            ////                ColumnText ct2 = new ColumnText(overContent);
            ////                iTextSharp.text.Font f = new iTextSharp.text.Font();
            ////                ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtinput.Text, chunkfont)), 30, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);


            ////                ct.Go();
            ////                ct1.Go();
            ////                ct2.Go();
            ////                overContent.SaveState();
            ////                overContent.BeginText();
            ////                overContent.SetFontAndSize(font, 8);
            ////                overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 800, 0);
            ////                overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtremarks.Text, 40, 785, 0);

            ////                overContent.SetFontAndSize(Boldfont, 8);
            ////                overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, hfname.Value, 500, 785, 0);
            ////                overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + hfdesignation.Value + ")", 500, 775, 0);

            ////                overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
            ////                overContent.EndText();
            ////                overContent.RestoreState();

            ////                doc.Close();
            ////            }
            ////        }
            ////    }
            ////}

            //public void GetFile()
            //{

            //    string path = Server.MapPath("~/SignedDocument.pdf");
            //    FileInfo fi = new FileInfo(path);

            //    using (PdfReader reader = new PdfReader(path))
            //    {


            //        using (PdfStamper stamper = new PdfStamper(reader, new FileStream(path, FileMode.OpenOrCreate)))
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
            //            overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtinput.Text, 40, 770, 0);
            //            overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 755, 0);
            //            overContent.SetFontAndSize(Boldfont, 8);
            //            overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, txtinput.Text, 500, 755, 0);
            //            overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + txtinput.Text + ")", 500, 745, 0);

            //            // overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
            //            overContent.EndText();
            //            overContent.RestoreState();
            //            stamper.Close();
            //            reader.Close();
            //        }
            //    }

            //}
            ////public void Generate()
            ////{
            ////    string oldFile = Server.MapPath("~/SignedDocument.pdf");

            ////    string newFile = Server.MapPath("~/SignedDocument.pdf");

            ////    //    // open the reader
            ////    PdfReader reader = new PdfReader(oldFile);
            ////    Rectangle size = reader.GetPageSizeWithRotation(1);
            ////    iTextSharp.text.Document document = new iTextSharp.text.Document(size);

            ////    //    // open the writer
            ////    FileStream fs = new FileStream(newFile, FileMode.Create, FileAccess.Write);
            ////    PdfWriter writer = PdfWriter.GetInstance(document, fs);
            ////    document.Open();

            ////    //    // the pdf content
            ////    PdfContentByte cb = writer.DirectContent;

            ////    //    // select the font properties
            ////    BaseFont bf = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            ////    cb.SetColorFill(BaseColor.DARK_GRAY);
            ////    cb.SetFontAndSize(bf, 8);

            ////    //    // write the text in the pdf content
            ////    cb.BeginText();

            ////    string text = txtinput.Text.Trim();
            ////    //    // put the alignment and coordinates here
            ////    cb.ShowTextAligned(1, text, 520, 640, 0);
            ////    cb.EndText();

            ////    //    // create the new page and add it to the pdf
            ////    PdfImportedPage page = writer.GetImportedPage(reader, 1);
            ////    //    cb.AddTemplate(page, 0, 0);

            ////    // close the streams and voilá the file should be changed :)
            ////    document.Close();
            ////    fs.Close();
            ////    writer.Close();
            ////    reader.Close();
            ////}

            //protected void btnupload_Click1(object sender, EventArgs e)
            //{

            //    try
            //    {
            //        if (fupload.HasFile)

            //        {
            //            //HttpPostedFile file = uploadfile.PostedFile;

            //            string str = Path.GetExtension(fupload.PostedFile.FileName);

            //            HttpPostedFile file = fupload.PostedFile;

            //            string filename = fupload.PostedFile.FileName;

            //            var Foldertimestamp = DateTime.Now.ToString("yyyymmddhhmmss");
            //            var DestFolderPath = @"E:\UploadFiles\" + Foldertimestamp;
            //            if (!Directory.Exists(DestFolderPath))
            //            {
            //                Directory.CreateDirectory(DestFolderPath);
            //            }
            //            foreach (HttpPostedFile uploadedFile in fupload.PostedFiles)
            //            {
            //                var path = ConfigurationManager.AppSettings["SignDoc"] + ".pdf";
            //                string fixpath = Path.Combine(DestFolderPath, uploadedFile.FileName);


            //                uploadedFile.SaveAs(fixpath);
            //               // hdnfilepath.Value = fixpath;

            //                if (fupload.FileName != "" && Path.GetExtension(fupload.FileName) == ".pdf")
            //                {
            //                    filename = filename.Substring(0, 1).ToUpper() + filename.Substring(1).ToLower();
            //                    string[] filepaths = Directory.GetFiles(@"E:\UploadFiles\");

            //                    ReadPDFfile(fixpath);
            //                    iTextSharp.text.Document doc = new iTextSharp.text.Document();

            //                    PdfWriter.GetInstance(doc, new FileStream(fixpath, FileMode.OpenOrCreate));

            //                    // PdfWriter writer = PdfWriter.GetInstance(doc , new FileStream(@"E:\UploadFiles\", FileMode.Create,FileAccess.Write));

            //                    doc.Open();
            //                    doc.Add(new Phrase(txtinput.Text.Trim()));

            //                    doc.Close();
            //                    if (File.Exists(fixpath))
            //                    {

            //                        iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + fixpath);
            //                    }
            //                    //  byte[] bytes = File.ReadAllBytes(Server.MapPath(fixpath));
            //                    //Response.Clear();
            //                    //Response.Buffer = true;
            //                    //Response.Charset = "";
            //                    //Response.Cache.SetCacheability(HttpCacheability.NoCache);
            //                    //Response.ContentType = "application/pdf";
            //                    //Response.AppendHeader("Content-Disposition", "attachment; filename='"+fupload.FileName+"'.pdf");
            //                    //Response.BinaryWrite(bytes);
            //                    //Response.Flush();
            //                    //Response.End();
            //                }

            //                else
            //                {
            //                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please Upload Proper  File');", true);
            //                }
            //                //ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('File Uploaded successfully');", true);

            //            }
            //        }

            //        else
            //        {
            //            ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please upload PDF file');", true);
            //        }


            //    }
            //    catch (Exception ex)
            //    {
            //        ex.Message.ToString();
            //    }
            //}




            ////public string ReadPDFfile(string filename)
            ////{
            ////    try
            ////    {
            ////        HttpFileCollection filecol = Request.Files;
            ////        HttpPostedFile file = filecol[0];
            ////        StringBuilder sb = new StringBuilder();
            ////        //Filename = Path.GetFileName(uploadfile.PostedFile.FileName);
            ////        //if (!File.Exists(Filename))
            ////        //{
            ////        using (PdfReader pdfReader = new PdfReader(filename))
            ////        {
            ////            for (int page = 1; page <= pdfReader.NumberOfPages; page++)
            ////            {
            ////                ITextExtractionStrategy stratergy = new SimpleTextExtractionStrategy();

            ////                Document doc = new Document();
            ////                string currentext = PdfTextExtractor.GetTextFromPage(pdfReader, page, stratergy);
            ////                string newtext = txtinput.Text.Trim();
            ////                currentext = Encoding.UTF8.GetString(Encoding.Convert(Encoding.Default, Encoding.UTF8, Encoding.UTF8.GetBytes(currentext)));

            ////                newtext = Encoding.UTF8.GetString(ASCIIEncoding.Convert(Encoding.Default, Encoding.UTF8, Encoding.Default.GetBytes(currentext)));
            ////                sb.Append(currentext);

            ////                sb.Append(txtinput.Text.Trim());
            ////                pdfReader.Close();
            ////                //Label1.Text = currentext;
            ////                var pdfcontent = currentext;
            ////                // var pdfcontent1 = newtext;

            ////                //Label1.Visible = false;
            ////                //Label1.Text = pdfcontent;
            ////                //if ((pdfcontent == null) || (pdfcontent.Length <= 0) || (pdfcontent == ""))
            ////                //{
            ////                //    //ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Do not Upload Empty PDF File');", true);
            ////                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please Uploaded File is Empty & Check Reupload file');", true);
            ////                //}
            ////            }
            ////        }
            ////        return sb.ToString();
            ////    }
            ////    catch (Exception ex)
            ////    {
            ////        return ex.ToString();
            ////    }
            ////}
            //protected string AddDataToNewPageForward(string path)
            //{
            /// String pathin = path;
            //String pathout = newpath;
            //// FileInfo fi = new FileInfo(pathin);

            ///  using (PdfReader reader = new PdfReader(pathin))
            //{


            //    using (PdfStamper stamper = new PdfStamper(reader, new FileStream(pathin, FileMode.OpenOrCreate)))

            //    {


            //        PdfPCell cell = null;
            //        PdfPTable table = null;




            //        iTextSharp.text.Rectangle rectangle = reader.GetPageSize(1);
            //        int HfPgNumber = 1;
            //        int pagenumbers = reader.NumberOfPages;
            //        stamper.InsertPage(Convert.ToInt16(pagenumbers), rectangle);
            //        BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            //        BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            //        PdfContentByte overContent = stamper.GetOverContent(pagenumbers);

            //        overContent.SaveState();
            //        overContent.BeginText();
            //        //  Set the font and size
            //        iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
            //        iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
            //        ColumnText ct = new ColumnText(overContent);
            //        // ColumnText ct1 = new ColumnText(overContent);
            //        //ColumnText ct2 = new ColumnText(overContent);
            //        iTextSharp.text.Font f = new iTextSharp.text.Font();
            //        ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtinput.Text, chunkfont)), 30, 480, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
            //        // ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 410, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
            //        //ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 400, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

            //        ct.Go();
            //        //ct1.Go();
            //        //ct2.Go();
            //        stamper.Close();
            //        reader.Close();
            //    }
            //}
            //return path;

        }

    }



    


            
    




