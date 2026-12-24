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
using System.Text;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class ViewRequests : System.Web.UI.Page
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
                    Response.Redirect("~/VIEWS/Loginform.aspx");
                }
               // btnreject.Visible = false;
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
            ds = rbal.GetRequests(status);
            if (ds.Tables[0].Rows.Count>0)
            {
                lbltotal.Text = ds.Tables[0].Rows[0]["Total_Registrations"].ToString();
                lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                lblapproved.Text = ds.Tables[0].Rows[0]["Approved"].ToString();
                lblrejected.Text = ds.Tables[0].Rows[0]["Rejected"].ToString();
            }
            if (ds.Tables[1].Rows.Count>0)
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
                    DataSet ds= rbal.GetRequestsByid(tid, "CRR");

                    if (ds.Tables[0].Rows.Count>0)
                    {
                        hdnregid.Value = tid;
                        hdnsignedData.Value = "";
                        lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                        lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                        lbldepttype.Text= ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                        lbldeptcatg.Text= ds.Tables[0].Rows[0]["CategoryName"].ToString();
                        lblName.Text= ds.Tables[0].Rows[0]["Authorized_Person_Name"].ToString();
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

                        // lblsupremarks.Text = ds.Tables[0].Rows[0]["Sup_Remarks"].ToString();
                        // lbljoint.Text = ds.Tables[0].Rows[0]["JD_Remarks"].ToString();
                        Session["ProjectID"] = tid;
                        hdnjdstatus.Value = ds.Tables[0].Rows[0]["Status_ID"].ToString();
                        Bindremarks(tid);
                        if (ds.Tables[0].Rows[0]["JD_FilePath"].ToString() != "")
                        {
                            hdnfilepath.Value = ds.Tables[0].Rows[0]["JD_FilePath"].ToString();

                           // ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["JD_FilePath"].ToString());
                        }
                        //  ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["File_Path"].ToString());
                        // bytes = FileToByteArray(ds.Tables[0].Rows[0]["File_Path"].ToString());
                        if (ds.Tables[0].Rows[0]["Status_Name"].ToString()== "Approved" || ds.Tables[0].Rows[0]["Status_Name"].ToString() == "Clarification Needed")
                        {
                            lnkaddnotes.Visible = false;
                            txtremarks.Visible = false;
                            pnlsign.Visible = true;
                            // btnaccept.Visible = false;
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                            //btnreject.Visible = false;
                        }
                        else
                        {
                            lnkaddnotes.Visible = true;
                            txtremarks.Text = "";
                            txtremarks.Visible = true;
                            pnlsign.Visible = false;

                            //string Browndata_Sub_Flag = "";

                            rbal.UpdateApproverejectstatus("2", tid, "", "", "","N");

                            rbal.UpdateBrownDataFlag(tid, hfuserid.Value.Trim(), "N","");
                            


                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('show');", true);
                          //  btnaccept.Visible = true;
                            //btnreject.Visible = true;
                        }
                        if (ds.Tables[1].Rows.Count>0)
                        {
                            //grdstatus.DataSource = ds.Tables[1];
                            //grdstatus.DataBind();
                        }
                        pnlgrid.Visible = false;
                        pnlform.Visible = true;
                      
                    
                      
                    }

                   
                  
                }
            }
            catch (Exception)
            {

                throw;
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

        //protected void btnreject_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        Updatestatus(hdnregid.Value, "4", txtremarks.Text);
        //    }
        //    catch (Exception ex)
        //    {

        //        throw ex;
        //    }
        //}

        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                Updatestatus(hdnregid.Value, "3", txtremarks.Text);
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
            Bindgrid("3");
        }

        protected void lnkrejected_Click(object sender, EventArgs e)
        {
            Bindgrid("4");
        }

        public void Updatestatus(string regid,string status,string remarks)
        {
            Sendmail sm = new Sendmail();
            string user = hfuserid.Value;
            //string newfile = "", jcpath = "";

            //string path = hdnfilepath.Value;
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
            //newfile = regid + "_" + dt + "_COMMNotes.pdf";
            //string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //if (File.Exists(path))
            //{
            //    string oldFile = path;
            //    jcpath = AddDataToNewPage(oldFile, n);
            //}

            //string Browndata_Sub_Flag = "";

            bool res= rbal.UpdateApproverejectstatus(status, regid, remarks, user, "","N");


            rbal.UpdateBrownDataFlag(regid, hfuserid.Value.Trim(), "N", "");




            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, regid, "", "", "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status=="3")
                {
                    string userid = regid;
                    var Normaltext = Encoding.UTF8.GetBytes(userid);
                    var encryptedcode = MachineKey.Encode(Normaltext, MachineKeyProtection.All);

                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Approved Successfully','success');", true);
                   
                   
                    sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "" + " Approved", "Dear Team, " + " <br/>" + "  Your Project is Approved and the User ID is " + regid + " . Please refer the link to create the password." + "<br/>" + " Password: <a href=\"http://uat-apcrda.aptonline.in:8443/APRR/Views/PasswordUpdate.aspx?UserName=" + encryptedcode + "\">Click here</a>", "");
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Approved Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text+""+" Approved", "Dear Team, </br> Your Project is Approved. Please find below login credentials.</br></br><strong>Login Details:</strong></br>UserName: " + regid+ "</br>Password: 123456", "");
                    string msg = string.Format(SMSTemplates.requiringbodyCredentials, regid,"123456");
                    SendSMSService.Sendmessage(msg, lblmobile.Text);
                    Bindgrid("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
                if (status == "4")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Return to JD,R&R Successfully','success');", true);
                   // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
                    Bindgrid("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
                //if (status == "5")
                //{
                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Returned to JD,R&R Successfully','success');", true);
                //    // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
                //    Bindgrid("");
                //    pnlgrid.Visible = true;
                //    pnlform.Visible = false;
                //}
            }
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
                    ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 480, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 410, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 400, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                    ct.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }

        protected void grd1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            //if (e.Row.RowType == DataControlRowType.DataRow)
            //{
            //    HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnstatus");
            //    if (Recivedstatus.Value == "3" || Recivedstatus.Value == "4")
            //    {
            //        LinkButton lnkupdate = (LinkButton)e.Row.FindControl("lnkupdate");
            //        lnkupdate.Enabled = false;
            //    }
            //}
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

        protected void btnreturnjd_Click(object sender, EventArgs e)
        {
            Updatestatus(hdnregid.Value, "4", txtremarks.Text);
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {

            if (hdnjdstatus.Value == "2" || hdnjdstatus.Value == "1")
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
        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
        }
    }
}