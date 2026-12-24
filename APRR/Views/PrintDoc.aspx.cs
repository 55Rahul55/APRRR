using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.pdf.parser;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace APRR.Views
{
    public partial class PrintDoc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnupload_Click(object sender, EventArgs e)
        {

            try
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
                    if (fupload.FileName != "" && Path.GetExtension(fupload.FileName) == ".pdf")
                    {
                        filename = filename.Substring(0, 1).ToUpper() + filename.Substring(1).ToLower();
                        string[] filepaths = Directory.GetFiles(@"E:\UploadFiles\");

                        // ReadPDFfile(fixpath);
                        iTextSharp.text.Document doc = new iTextSharp.text.Document();
                        GenerateNotes("2");
                        //PdfWriter.GetInstance(doc, new FileStream(fixpath, FileMode.OpenOrCreate));
                        ////PdfWriter.GetInstance(doc , new FileStream(@"E:\UploadFiles\", FileMode.OpenOrCreate,FileAccess.Write));
                        //doc.Open();
                        //doc.Add(new Phrase(txtsign.Text.Trim()));
                        //doc.Close();
                        if (File.Exists(fixpath))
                        {
                            iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + fixpath);
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('File upload PDF file');", true);
                    }

                }










            }

            catch (Exception ex)
            {
                ex.Message.ToString();
            }

        }


        public string GenerateNotes(string id)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string createdby = "New File Added";
            string folder = ConfigurationManager.AppSettings["APRRDOCS"] + "\\" + createdby + "\\" + id;
            if (!Directory.Exists(folder))
            {
                Directory.CreateDirectory(folder);
            }
          
            string fpath = ConfigurationManager.AppSettings["APRRDOCS"] + "\\" + createdby + "\\" + id + "\\" + id  + "SignedDocument.pdf";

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
                        ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtsign.Text, chunkfont)), 30, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                        //ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 750, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                        //ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                        ct.Go();
                        ct1.Go();
                        ct2.Go();
                       
                        overContent.EndText();
                        overContent.RestoreState();

                        doc.Close();
                    }
                }
            }
            return fpath;
        }


    }
}