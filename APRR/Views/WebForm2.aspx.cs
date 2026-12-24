using iTextSharp.text;
using iTextSharp.text.pdf;
using System.Text.RegularExpressions;
using iTextSharp.text.pdf.parser;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnupload_Click(object sender, EventArgs e)
        {

        }
    }
}




        
    


        
    

          //  try
           // {
              //  if (fupload.HasFile)

              //  {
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
        //                string path = ConfigurationManager.AppSettings["SignDoc"] + ".pdf";
        //                string fixpath = Path.Combine(DestFolderPath, uploadedFile.FileName);
        //                uploadedFile.SaveAs(fixpath);

        //                string filenames = string.Empty;

        //                //if (mime == "application/pdf")
        //                //{
        //                //string result = filename.Substring(0, filename.Length - str.Length);
        //                //if (mime == "application/pdf")
        //                //{
        //                //filename = filename.Replace(".", "");
        //                //string fixpath = string.Empty;

        //                if (fupload.FileName != "" && Path.GetExtension(fupload.FileName) == ".pdf")
        //                {
        //                    //filename = filename.Substring(0, 1).ToUpper() + filename.Substring(1).ToLower();
        //                    //string[] filepaths = Directory.GetFiles(@"E:\UploadFiles\");
        //                    ReadPDFfile(fixpath);
        //                    iTextSharp.text.Document doc = new iTextSharp.text.Document();
        //                    PdfWriter.GetInstance(doc, new FileStream(fixpath, FileMode.Append));
        //                    doc.Open();
        //                    doc.Add(new Phrase(txtinput.Text.Trim()));
        //                    doc.Close();
        //                    if (File.Exists(fixpath))
        //                    {

        //                        iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + fixpath);
        //                    }
        //                    //byte[] bytes = File.ReadAllBytes(Server.MapPath(fixpath));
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
        //public string ReadPDFfile(string filename)
        //{
        //    try
        //    {
        //        HttpFileCollection filecol = Request.Files;
        //        HttpPostedFile file = filecol[0];
        //        StringBuilder sb = new StringBuilder();
        //        //Filename = Path.GetFileName(uploadfile.PostedFile.FileName);
        //        //if (!File.Exists(Filename))
        //        //{
        //        using (PdfReader pdfReader = new PdfReader(filename))
        //        {
        //            for (int page = 1; page <= pdfReader.NumberOfPages; page++)
        //            {
        //                ITextExtractionStrategy stratergy = new SimpleTextExtractionStrategy();
        //                string currentext = PdfTextExtractor.GetTextFromPage(pdfReader, page, stratergy);
        //                string newtext = txtinput.Text.Trim();
        //                //// currentext = Encoding.UTF8.GetString(Encoding.Convert(Encoding.Default, Encoding.UTF8, Encoding.UTF8.GetBytes(currentext)));
        //                currentext = Encoding.UTF8.GetString(ASCIIEncoding.Convert(Encoding.Default, Encoding.UTF8, Encoding.Default.GetBytes(currentext)));
        //                newtext = Encoding.UTF8.GetString(ASCIIEncoding.Convert(Encoding.Default, Encoding.UTF8, Encoding.Default.GetBytes(currentext)));
        //                sb.Append(currentext);
        //                sb.Append(txtinput.Text.Trim());
        //                pdfReader.Close();
        //                //Label1.Text = currentext;
        //                var pdfcontent = currentext;
        //                var pdfcontent1 = newtext;

        //                //Label1.Visible = false;
        //                //Label1.Text = pdfcontent;
        //                //if ((pdfcontent == null) || (pdfcontent.Length <= 0) || (pdfcontent == ""))
        //                //{
        //                //    //ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Do not Upload Empty PDF File');", true);
        //                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please Uploaded File is Empty & Check Reupload file');", true);
        //                //}
        //            }
        //        }
        //        return sb.ToString();
        //    }
        //    catch (Exception ex)
        //    {
        //        return ex.ToString();
        //    }
       // }
   // }
        
    
