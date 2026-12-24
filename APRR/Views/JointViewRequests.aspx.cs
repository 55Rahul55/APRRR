using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class JointViewRequests : System.Web.UI.Page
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
            ds = rbal.GetRequestsJoint(status,hfuserid.Value);
            if (ds.Tables[0].Rows.Count > 0)
            {
                lbltotal.Text = ds.Tables[0].Rows[0]["Total_Registrations"].ToString();
                lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                lblapproved.Text = ds.Tables[0].Rows[0]["Approved"].ToString();
                lblrejected.Text = ds.Tables[0].Rows[0]["Rejected"].ToString();
                lblcomm.Text= ds.Tables[0].Rows[0]["ReturnedFromCommissioner"].ToString();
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
                    DataSet ds = rbal.GetRequestsByid(tid, "JD");

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        DataTable dtremarks = new DataTable();
                        dtremarks.Columns.Add("Remarks");
                        hdnregid.Value = tid;
                        hdnsignedData.Value = "";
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
                        hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["File_Path"].ToString());

                        //  lblremarks.Text= ds.Tables[0].Rows[0]["Sup_Remarks"].ToString();
                        Session["ProjectID"] = tid;
                        //  ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["File_Path"].ToString());
                        // bytes = FileToByteArray(ds.Tables[0].Rows[0]["File_Path"].ToString());
                        //if (ds.Tables[0].Rows[0]["Status_Name"].ToString() == "Approved" || ds.Tables[0].Rows[0]["Status_Name"].ToString() == "Clarification Needed")
                        //{
                        //    btnaccept.Visible = false;
                        //    //btnreject.Visible = false;
                        //}
                        //else
                        //{
                        //    btnaccept.Visible = true;
                        //    //btnreject.Visible = true;
                        //}
                       
                        pnlgrid.Visible = false;
                        pnlform.Visible = true;
                        txtremarks.Text = "";
                        hdnjdstatus.Value = ds.Tables[0].Rows[0]["Status_ID"].ToString();
                        Bindremarks(tid);
                        if (ds.Tables[0].Rows[0]["Status_ID"].ToString()=="8" || ds.Tables[0].Rows[0]["Status_ID"].ToString() == "10")
                        {
                            //ipdf.Visible = true;
                            lnkaddnotes.Visible = false;
                            txtremarks.Visible = false;
                            pnlsign.Visible = true;
                            // btnaccept.Visible = false;
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                            // ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["Comm_FilePath"].ToString());
                            //  pnlcommremarks.Visible = true;
                            //lblcommremarks.Text = ds.Tables[0].Rows[0]["CRR_Remarks"].ToString();

                        }
                        else
                        {
                            lnkaddnotes.Visible = true;
                            txtremarks.Text = "";
                            txtremarks.Visible = true;
                            pnlsign.Visible = false;
                            rbal.UpdateApproverejectstatusJoint("2", tid, "", "", "");
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('show');", true);

                            // //if (ds.Tables[0].Rows[0]["Sup_FilePath"].ToString() != "")
                            // //{
                            // //    hdnfilepath.Value = ds.Tables[0].Rows[0]["Sup_FilePath"].ToString();

                            // //    // ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["Sup_FilePath"].ToString());
                            // //}
                            // pnlsign.Visible = false;
                            // liremarks.Visible = false;
                            //// ipdf.Visible = false;
                            // txtremarks.Visible = true;
                            // // pnlcommremarks.Visible = false;
                            // rbal.UpdateApproverejectstatusJoint("2", tid, "", "","");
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
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + ds.Tables[0].Rows[0]["Return_Remarks"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["Return_Date"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[1].Rows[0]["Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[1].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                if (ds.Tables[0].Rows[0]["Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + ds.Tables[0].Rows[0]["Remarks"].ToString() + "</p>" +
                                         "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["Updated_Date"].ToString() + "</p>" +
                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[1].Rows[0]["Name"].ToString() + "</p>" +
                                             "<p class='m-0'>(" + ds.Tables[1].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                         "</div> </div> </div> </div> <hr />";
                }
                if (ds.Tables[0].Rows[1]["Return_Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + ds.Tables[0].Rows[1]["Return_Remarks"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[1]["Return_Date"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[2].Rows[0]["Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[2].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                 if (ds.Tables[0].Rows[1]["Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + ds.Tables[0].Rows[1]["Remarks"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[1]["Updated_Date"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[2].Rows[0]["Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[2].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                if (ds.Tables[0].Rows[2]["Return_Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + ds.Tables[0].Rows[2]["Return_Remarks"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[2]["Return_Date"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[3].Rows[0]["Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[3].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                 if (ds.Tables[0].Rows[2]["Remarks"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + ds.Tables[0].Rows[2]["Remarks"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[2]["Updated_Date"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[3].Rows[0]["Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[3].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }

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
                Updatestatus(hdnregid.Value, "10", txtremarks.Text);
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
                Updatestatus(hdnregid.Value, "8", txtremarks.Text);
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
            Bindgrid("8");
        }

        protected void lnkrejected_Click(object sender, EventArgs e)
        {
            Bindgrid("10");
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
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 570, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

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
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                    c.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }
        public void Updatestatus(string regid, string status, string remarks)
        {
            string newfile = "", jcpath = "";
            Sendmail sm = new Sendmail();
            string user = hfuserid.Value;
            //string path = hdnfilepath.Value;
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
       
            //if (status=="8")
            //{
            //    if (File.Exists(path))
            //    {
            //        newfile = regid + "_" + dt + "_JDNotes.pdf";
            //        string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //        string oldFile = path;
            //        jcpath = AddDataToNewPage(oldFile, n);
            //    }
            //}
            //if (status == "10")
            //{
               
            //        newfile = regid + "_" + dt + "_JDReturnNotes.pdf";
            //        string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //        string oldFile = hdnfilepath.Value;
            //        jcpath = AddDataToNewPageReturn(oldFile, n);
             
            //}
           
                bool res = rbal.UpdateApproverejectstatusJoint(status, regid, remarks, user, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, regid, "", "", "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status == "8")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Commissioner, R&R  Successfully','success');", true);
                  //  sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to Commissioner, R&R", "Dear Team,  </br> Your Request is forwarded to Commissioner, R&R Successfully. </br> Thanks & Regards</br>Joint Director, R&R", "");
                    // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
                    Bindgrid("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
                if (status == "10")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Returned to Superintendent, R&R Successfully','success');", true);
                  //  sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Returned to Superintendent", "Dear Team, </br>" + remarks + "</br> Thanks & Regards</br>Joint Director, R&R", "");
                    // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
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
                //if (Recivedstatus.Value == "8" || Recivedstatus.Value == "10")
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

        protected void btnreturnsup_Click(object sender, EventArgs e)
        {
            Updatestatus(hdnregid.Value, "10", txtremarks.Text);
        }

        protected void lnkcomm_Click(object sender, EventArgs e)
        {
            Bindgrid("5");
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
          
                if (hdnjdstatus.Value == "2" || hdnjdstatus.Value == "1" || hdnjdstatus.Value == "5")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                //ipdf.Visible = false;
                pnlsign.Visible = false;
               
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('show');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                }
            
        


        }

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            //ipdf.Visible = true;
            liremarks.Visible = true;
            pnlsign.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
        }
    }
}