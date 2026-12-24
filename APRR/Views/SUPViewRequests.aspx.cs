using APRR.Utillities;
using BAL;
using DAL;

using iTextSharp.text;
using iTextSharp.text.pdf;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class SUPViewRequests : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        protected void Page_Load(object sender, EventArgs e)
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
                }
                else
                {
                    // Response.Redirect("~/VIEWS/Loginform.aspx");
                }
                Bindgrid("");
                Bindtoken();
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
        public void Bindgrid(string status)
        {
            DataSet ds = new DataSet();
            ds = rbal.GetRequestsSUP(status);
            if (ds.Tables[0].Rows.Count > 0)
            {
                lbltotal.Text = ds.Tables[0].Rows[0]["Total_Registrations"].ToString();
                lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                lblapproved.Text = ds.Tables[0].Rows[0]["Approved"].ToString();
                lblrejected.Text = ds.Tables[0].Rows[0]["Rejected"].ToString();
                lbljd.Text = ds.Tables[0].Rows[0]["Returned_from_JD"].ToString();
            }
            if (ds.Tables[1].Rows.Count > 0)
            {
                grd1.DataSource = ds.Tables[1];
                grd1.DataBind();
            }
            else
            {
                grd1.DataSource = ds.Tables[1];
                grd1.DataBind();
                grd1.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

        protected void grd1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    DataSet ds = rbal.GetRequestsByid(tid, "Sup");

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        hdnsignedData.Value = "";
                        hdnregid.Value = tid;
                        lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                        lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                        lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                        lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                        lblName.Text = ds.Tables[0].Rows[0]["Authorized_Person_Name"].ToString();
                        lblemail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
                        lblDesig.Text = ds.Tables[0].Rows[0]["Designation"].ToString();
                        lblstreet.Text = ds.Tables[0].Rows[0]["DNo_Street"].ToString();
                        lblmobile.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();
                        lblvillage.Text = ds.Tables[0].Rows[0]["Village"].ToString();
                        lblmandal.Text = ds.Tables[0].Rows[0]["Mandal"].ToString();
                        lblstate.Text = ds.Tables[0].Rows[0]["State"].ToString();
                        lbldistrict.Text = ds.Tables[0].Rows[0]["District"].ToString();
                        lblpincode.Text = ds.Tables[0].Rows[0]["PinCode"].ToString();
                        Session["ProjectID"] = tid;
                        hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["File_Path"].ToString());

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
                        hdnstatus.Value = ds.Tables[0].Rows[0]["Status_ID"].ToString();
                        Bindremarks(tid);
                        if (ds.Tables[0].Rows[0]["Status_ID"].ToString() == "7" || ds.Tables[0].Rows[0]["Status_ID"].ToString() == "9")
                        {
                            lnkaddnotes.Visible = false;
                            txtremarks.Visible = false;
                            pnlsign.Visible = true;
                            // btnaccept.Visible = false;
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

                            //ipdf.Visible = true;
                            //txtremarks.Visible = false;
                            //hdnfilepath.Value= ds.Tables[0].Rows[0]["JD_FilePath"].ToString();
                            //ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["JD_FilePath"].ToString());
                            //// pnljdremarks.Visible = true;
                            //  lbljdremarks.Text = ds.Tables[0].Rows[0]["JD_Remarks"].ToString();
                        }

                        else
                        {
                            lnkaddnotes.Visible = true;
                            txtremarks.Text = "";
                            txtremarks.Visible = true;
                            pnlsign.Visible = false;
                            rbal.UpdateApproverejectstatusSUP("2", tid, "", "", "");
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);

                            //ipdf.Visible = false;
                            //txtremarks.Visible = true;
                            //// pnljdremarks.Visible = false;
                            //rbal.UpdateApproverejectstatusSUP("2", tid, "", "","");
                        }

                    }

                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void Bindremarks(string regid)
        {
            DataSet ds = rbal.GetRequestsByidSign(regid);
            if (ds.Tables[0].Rows.Count > 0)
            {
                string dynamictag = string.Empty;
                if (ds.Tables[0].Rows[0]["Return_Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div  class='col-md-12'> <p class='m-0 green' style='text-align:justify'>" + ds.Tables[0].Rows[0]["Return_Remarks"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["Return_Date"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[1].Rows[0]["Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[1].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                 if (ds.Tables[0].Rows[0]["Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green' style='text-align:justify'>" + ds.Tables[0].Rows[0]["Remarks"].ToString() + "</p>" +
                                         "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["Updated_Date"].ToString() + "</p>" +
                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[1].Rows[0]["Name"].ToString() + "</p>" +
                                             "<p class='m-0'>(" + ds.Tables[1].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                         "</div> </div> </div> </div> <hr />";
                }
                if (ds.Tables[0].Rows[1]["Return_Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green' style='text-align:justify'>" + ds.Tables[0].Rows[1]["Return_Remarks"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[1]["Return_Date"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[2].Rows[0]["Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[2].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                 if (ds.Tables[0].Rows[1]["Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green' style='text-align:justify'>" + ds.Tables[0].Rows[1]["Remarks"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[1]["Updated_Date"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[2].Rows[0]["Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[2].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                //if (ds.Tables[0].Rows[2]["Return_Remarks"].ToString() != "")
                //{
                //    dynamictag = dynamictag + "<div> <div class='row m-0'> <div class='col-md-8'> <p class='m-0 green'>" + ds.Tables[0].Rows[2]["Return_Remarks"].ToString() + "</p>" +
                //                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[2]["Return_Date"].ToString() + "</p>" +
                //                      "</div> <div class='col-md-4'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[3].Rows[0]["Name"].ToString() + "</p>" +
                //                              "<p class='m-0'>(" + ds.Tables[3].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                //                          "</div> </div> </div> </div> <hr />";
                //}
                //else if (ds.Tables[0].Rows[2]["Remarks"].ToString() != "")
                //{
                //    dynamictag = dynamictag + "<div> <div class='row m-0'> <div class='col-md-8'> <p class='m-0 green'>" + ds.Tables[0].Rows[2]["Remarks"].ToString() + "</p>" +
                //                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[2]["Updated_Date"].ToString() + "</p>" +
                //                      "</div> <div class='col-md-4'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[3].Rows[0]["Name"].ToString() + "</p>" +
                //                              "<p class='m-0'>(" + ds.Tables[3].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                //                          "</div> </div> </div> </div> <hr />";
                //}

                liremarks.Text = dynamictag;
            }
        }
        protected void grd1_PreRender(object sender, EventArgs e)
        {
            if (grd1.Rows.Count > 0)
            {
                grd1.UseAccessibleHeader = true;
                grd1.HeaderRow.TableSection = TableRowSection.TableHeader;
                grd1.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }




        protected void Button1_Click(object sender, EventArgs e)
        {
            pnlgrid.Visible = true;
            pnlform.Visible = false;
            Bindgrid("");
        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            try
            {
                Updatestatus(hdnregid.Value, "9", txtremarks.Text);
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                Updatestatus(hdnregid.Value, "7", txtremarks.Text);
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        protected void lnktotal_Click(object sender, EventArgs e)
        {
            try
            {
                Bindgrid("");
            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            Bindgrid("2");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            Bindgrid("1");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            Bindgrid("7");
        }

        protected void lnkrejected_Click(object sender, EventArgs e)
        {
            Bindgrid("9");
        }

        public void Updatestatus(string regid, string status, string remarks)
        {
            string newfile = "", jcpath = "";
            string filepath = string.Empty;
             Sendmail sm = new Sendmail();
            string user = hfuserid.Value;
            //if (status=="7")
            //{
            //    filepath= GenerateNotes(regid);
            //}
            //if (status=="9")
            //{
            //    string path = hdnfilepath.Value;
            //    if (path!="")
            //    {
            //        string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //        newfile = regid + "_" + dt + "_SUPTReturnNotes.pdf";
            //        string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //        string oldFile = path;

            //        filepath = AddDataToNewPageReturn(oldFile, n);
            //    }
            //    else
            //    {
            //        filepath = GenerateNotes(regid);
            //    }
            //}
            bool res = rbal.UpdateApproverejectstatusSUP(status, regid, remarks, user,"");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, regid, "", "", "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status == "7")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to JD, R&R Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    Bindgrid("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
                if (status == "9")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Updated Successfully','success');", true);
                    sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + ","+ "Clarification Required from Registration Body", "Dear Team, </br>"+remarks+ "</br> Thanks & Regards</br>Superintendent, R&R", "");
                    Bindgrid("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
            }
        }

        protected void grd1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                //HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnstatus");
                //if (Recivedstatus.Value == "7" || Recivedstatus.Value == "9" )
                //{
                //    LinkButton lnkupdate = (LinkButton)e.Row.FindControl("lnkupdate");
                //    lnkupdate.Enabled = false;
                //}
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


        }

        protected void lnkretjd_Click(object sender, EventArgs e)
        {
            Bindgrid("6");
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = true;
            pnlsign.Visible = false;
            //  ipdf.Visible = false;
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

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;
            // ipdf.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
        }

        public string GenerateNotes(string id)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + id))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + id);
            }
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + id + "\\" + id + dt + "_SUPTRRNotes.pdf";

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
                        ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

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
                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 650, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 580, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 570, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);


                    c.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string GetData(string token, string certificate, string dataType, string dataSign, string encryptedText, string decryptedText)
        {
            string returnResult = string.Empty;

            //// need to implement database saving logic                                                                                                                                                                             

            return returnResult;
        }

        //[WebMethod]

        //public static string Encrypt(AjaxRetquest jsonData)
        //{
        //    emBridge.emBridgeLib bridge = new emBridge.emBridgeLib(ConfigurationSettings.AppSettings.Get("licPath"), ConfigurationSettings.AppSettings.Get("logPath"));
        //    try
        //    {
        //        //JObject jObject = JObject.Parse(jsonData);
        //        //var jData = jObject["datatosend"];
        //        var jsonReq = "";
        //        switch (jsonData.Type)
        //        {
        //            case "ListToken":
        //                ListTokenRequest listTokenRequest = JsonConvert.DeserializeObject<ListTokenRequest>(jsonData.Data);
        //                Request requestToken = bridge.encListToken(listTokenRequest);
        //                jsonReq = JsonConvert.SerializeObject(requestToken);
        //                break;
        //            case "ListCertificate":
        //                ListCertificateRequest listCertificateRequest = JsonConvert.DeserializeObject<ListCertificateRequest>(jsonData.Data);
        //                Request requestCert = bridge.encListCertificate(listCertificateRequest);
        //                jsonReq = JsonConvert.SerializeObject(requestCert);
        //                break;
        //            case "PKCSSign":
        //                PKCSSignRequest pKCSSignRequest = JsonConvert.DeserializeObject<PKCSSignRequest>(jsonData.Data);
        //                Request requestSign = bridge.encPKCSSign(pKCSSignRequest);
        //                jsonReq = JsonConvert.SerializeObject(requestSign);
        //                break;
        //            case "PKCSBulkSign":
        //                string path = ConfigurationSettings.AppSettings.Get("PdfInputPath");
        //                PKCSBulkPdfHashSignRequest pKCSBulkPdfHashSignRequest = JsonConvert.DeserializeObject<PKCSBulkPdfHashSignRequest>(jsonData.Data);
        //                pKCSBulkPdfHashSignRequest.TempFolder = ConfigurationSettings.AppSettings.Get("tempDirectory");
        //                List<emBridgeSignerInput> bulkInput = new List<emBridgeSignerInput>();
        //                if (Directory.Exists(path))
        //                {
        //                    string[] filePaths = Directory.GetFiles(path, "*.pdf");
        //                    foreach (string filePath in filePaths)
        //                    {
        //                        string docID = Path.GetFileName(filePath);
        //                        byte[] fileBytes = System.IO.File.ReadAllBytes(filePath);
        //                        string fileBas64 = Convert.ToBase64String(fileBytes);
        //                        emBridgeSignerInput input = new emBridgeSignerInput(fileBas64, docID, "Bengaluru", "Testing", "eMudhra Limited", true, emBridge.Enum.PageTobeSigned.First, emBridge.Enum.Coordinates.BottomRight);
        //                        bulkInput.Add(input);
        //                    }
        //                }
        //                pKCSBulkPdfHashSignRequest.BulkInput = bulkInput;
        //                Request requestPkcsBulkSign = bridge.encPKCSBulkSign(pKCSBulkPdfHashSignRequest);
        //                jsonReq = JsonConvert.SerializeObject(requestPkcsBulkSign);
        //                break;
        //        }

        //        return jsonReq;
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        //[WebMethod]
        //public static string Decrypt(AjaxRetquest jsonData)
        //{
        //    emBridge.emBridgeLib bridge = new emBridge.emBridgeLib(ConfigurationSettings.AppSettings.Get("licPath"), ConfigurationSettings.AppSettings.Get("logPath"));
        //    try
        //    {
        //        var jsonReq = "";
        //        switch (jsonData.Type)
        //        {
        //            case "ListToken":
        //                ResponseDataListProviderToken requestToken = bridge.decListToken(jsonData.Data);
        //                jsonReq = JsonConvert.SerializeObject(requestToken);
        //                break;
        //            case "ListCertificate":
        //                CertificateFilter filter = new CertificateFilter();
        //                filter.isNotExpired = true;
        //                ResponseDataListPKCSCertificate requestCert = bridge.decListCertificate(jsonData.Data, filter);
        //                jsonReq = JsonConvert.SerializeObject(requestCert);
        //                break;
        //            case "PKCSSign":
        //                ResponseDataPKCSSign requestSign = bridge.decPKCSSign(jsonData.Data);
        //                jsonReq = JsonConvert.SerializeObject(requestSign);
        //                break;
        //            case "PKCSBulkSign":
        //                ResponseDataPKCSBulkSign requestBulkSign = bridge.decPKCSBulkSign(jsonData.Data, jsonData.TempFilePath);
        //                System.IO.File.Delete(jsonData.TempFilePath);
        //                jsonReq = JsonConvert.SerializeObject(requestBulkSign);
        //                break;
        //        }
        //        return jsonReq;
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
    }
}