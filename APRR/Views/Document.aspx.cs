using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Document : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        protected void Page_Load(object sender, EventArgs e)

        {
            if (!IsPostBack)
            {
                try
                {
                    if (Session["PortalUser"] == null)
                    {
                        Response.Redirect("/APRR/Views/Login.aspx");
                    }
                    else
                    {
                        if (Session["ProjectID"] != null)
                        {
                          
                            string tid = Session["ProjectID"].ToString();// "122775808HID1292463";
                                                                               //string benid = "122775808HID1292463";
                            byte[] bytes = null;

                            DataSet ds = rbal.GetRequestsfilebyid(tid);
                            if (ds.Tables[0].Rows.Count > 0)
                            {

                                //  bytes = (byte[])dtBenDetails.Rows[0]["PDFDOC"];
                                bytes = FileToByteArray(ds.Tables[0].Rows[0]["File_Path"].ToString());
                            }

                            Response.ContentType = "application/pdf";
                            Response.AddHeader("Content-disposition", "inline");
                            Response.BinaryWrite(bytes.ToArray());
                            //Response.WriteFile("Document.pdf");
                        }

                    }

                }
                catch (Exception)
                {

                    throw;
                }
            }
        }
        public byte[] FileToByteArray(string fileName)
        {
            byte[] fileContent = null;
            System.IO.FileStream fs = new System.IO.FileStream(fileName, System.IO.FileMode.Open, System.IO.FileAccess.Read);
            System.IO.BinaryReader binaryReader = new System.IO.BinaryReader(fs);
            long byteLength = new System.IO.FileInfo(fileName).Length;
            fileContent = binaryReader.ReadBytes((Int32)byteLength);
            fs.Close();
            fs.Dispose();
            binaryReader.Close();
            return fileContent;
            //string[] stringParts = fileName.Split(new char[] { '.' });
            //string strType = stringParts[1];
            //Response.Clear();
            //Response.ClearContent();
            //Response.ClearHeaders();
            //Response.AddHeader("content-disposition", "attachment; filename=test.pdf");
            ////Set the content type as file extension type  
            //Response.ContentType = strType;
            ////Write the file content  
            //this.Response.BinaryWrite(fileContent);
            //this.Response.End();

            //string base64String = Convert.ToBase64String(fileContent, 0, fileContent.Length);
            //var pdfUrl = "data:application/pdf;base64," + base64String;
            //if1.Attributes.Add("src", pdfUrl);

        }
    }
}