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
    public partial class DIOSReqRpt18Act : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        string DistId = string.Empty;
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
                        BindTAHRequestReport("");
                        Bindtoken();
                    }
                }
            }
            catch (Exception)
            {

                throw;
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
        protected void BindTAHRequestReport(string status)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                string user = portalUser.UserID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetDIOSRequestReport18Act(DistId, status, user);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdstatus.DataSource = ds.Tables[0];
                    grdstatus.DataBind();
                    //lbltotal.Text = ds.Tables[0].Rows[0]["Total_Requests"].ToString();
                    //lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                    //lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                    //lblapproved.Text = ds.Tables[0].Rows[0]["Forwarded_TO_LAO"].ToString();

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
            //if (e.Row.RowType == DataControlRowType.DataRow)
            //{
            //    HiddenField hdnregid = (HiddenField)e.Row.FindControl("hdnregid");
            //    if (hdnregid.Value != "")
            //    {
            //        HyperLink lnkupdate = (HyperLink)e.Row.FindControl("hlDocumentView");
            //        lnkupdate.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?t=" + Encrypted.EncyptIt(hdnregid.Value);
            //    }
            //}
        }

        protected void lnktotal_Click(object sender, EventArgs e)
        {
            BindTAHRequestReport("");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            BindTAHRequestReport("1");
        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            BindTAHRequestReport("2");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            BindTAHRequestReport("4");
        }
        public void Binduserids(string pid)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            UsersBAL objbal = new UsersBAL();

            DataTable dtDist = new DataTable();
            ddlusers.Items.Clear();

            dtDist = objbal.GetSurveyorUSers(pid, portalUser.UserID);
            if (dtDist.Rows.Count > 0)
            {
                ddlusers.DataSource = dtDist;
                ddlusers.DataTextField = "NAME"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlusers.DataValueField = "ID";
                ddlusers.DataBind();
            }
            ddlusers.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "0"));
        }
        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    DataSet ds = rbal.GetRequestsByDIOSid18Act(tid);

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        hdnregid.Value = tid;
                        hdnsignedData.Value = "";
                        lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                        lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                        lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                        lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                        lblcost.Text = ds.Tables[0].Rows[0]["EstimatedCostOfProject"].ToString();
                        lbldate.Text = ds.Tables[0].Rows[0]["Date"].ToString();
                        Session["ProjectID"] = ds.Tables[0].Rows[0]["Created_By"].ToString();
                        Session["AppID"] = tid;
                        hfcreatedby.Value = ds.Tables[0].Rows[0]["Created_By"].ToString();
                        //   hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("CRR=" + tid);
                        hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["COL_FilePath"].ToString());

                        pnlgrid.Visible = false;
                        pnlform.Visible = true;

                        txtremarks.Text = "";
                        hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                        hdnflow.Value = ds.Tables[0].Rows[0]["Flow"].ToString();
                        //if (ds.Tables[0].Rows[0]["DTAH_Return_FilePath"].ToString()!="")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["DTAH_Return_FilePath"].ToString());
                        //}
                        //else if(ds.Tables[0].Rows[0]["LAO_FilePath"].ToString()!="")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["LAO_FilePath"].ToString());
                        //}
                        HyperLink1.NavigateUrl = "/APRR/Views/AppendixSchedules18ACT.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());

                        if (ds.Tables[0].Rows[0]["Flow"].ToString() == "F")
                        {
                            HyperLink2.Visible = false;
                            lnkaddnotes.Visible = true;
                            pnlappointment.Visible = true;
                            Binduserids(ds.Tables[0].Rows[0]["Created_By"].ToString());
                            //     hdnfilepath.Value = ds.Tables[0].Rows[0]["LAO_FilePath"].ToString();


                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "2" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "1")
                            {
                                rbal.UpdateDIOSApproverejectstatus18Act("2", tid, "", "", "", "");
                                txtremarks.Visible = false;
                                pnlsign.Visible = true;

                            }
                            else
                            {
                                txtremarks.Visible = false;
                                pnlsign.Visible = true;


                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                            }
                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "26")
                            {
                                if (ds.Tables[1].Rows.Count > 0)
                                {
                                    System.Web.UI.WebControls.ListItem li = ddlusers.Items.FindByValue(ds.Tables[1].Rows[0]["DTah_UserID"].ToString());
                                    if (li != null)
                                    {
                                        ddlusers.SelectedValue = ds.Tables[1].Rows[0]["DTah_UserID"].ToString();
                                    }
                                }
                                else
                                {
                                    ddlusers.Items.Clear();
                                }
                            }
                        }
                        if (ds.Tables[0].Rows[0]["Flow"].ToString() == "R")
                        {
                            lnkaddnotes.Visible = false;
                            HyperLink2.Visible = true;
                            HyperLink2.NavigateUrl = "/APRR/Views/Appendix1A_DIOS18ACT.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());
                            // hdnfilepath.Value = ds.Tables[0].Rows[0]["DTAH_Return_FilePath"].ToString();
                            pnlappointment.Visible = true;
                            Binduserids(ds.Tables[0].Rows[0]["Created_By"].ToString());
                            if (ds.Tables[1].Rows[0]["DTah_UserID"].ToString() == "")
                            {
                                ddlusers.SelectedValue = "0";
                            }
                            else
                            {
                                System.Web.UI.WebControls.ListItem li = ddlusers.Items.FindByValue(ds.Tables[1].Rows[0]["DTah_UserID"].ToString());
                                if (li != null)
                                {
                                    ddlusers.SelectedValue = ds.Tables[1].Rows[0]["DTah_UserID"].ToString();
                                }

                            }

                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "29")
                            {

                                txtremarks.Visible = false;
                                // HyperLink1.NavigateUrl = "/APRR/Views/Appendix1A_Tah.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());
                                //HyperLink1.NavigateUrl = "/APRR/Views/AppendixSchedules.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());


                            }
                            else
                            {

                                txtremarks.Visible = false;
                                pnlsign.Visible = true;


                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);
                            }
                        }

                        Bindremarks(tid);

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
        public void Bindremarks(string regid)
        {
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionLAOtoCOSign18ACT(regid, DistId);

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                if (dr["Remarks"].ToString() != "")
                {
                    if (dr["Role"].ToString().ToLower() == "dios")
                    {
                        dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                         "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                             "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                         "</div> </div> </div> </div> <hr />";
                        break;
                    }
                    else
                    {
                        dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                       "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                   "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                           "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                       "</div> </div> </div> </div> <hr />";
                    }

                }

            }


            liremarks.Text = dynamictag;

        }
        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnflow.Value == "F")
            {
                if (hdnstatus.Value == "2" || hdnstatus.Value == "1")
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
            if (hdnflow.Value == "R")
            {
                if (hdnstatus.Value == "21")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                    pnlsign.Visible = false;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);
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
        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {

                Updatestatus(hdnregid.Value, "26", txtremarks.Text, "");

            }
            catch (Exception ex)
            {

            }
        }
        public void Updatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "", jcpath = "";
            string user = hfuserid.Value;
            bool res = rbal.UpdateDIOSApproverejectstatus18Act(status, regid, remarks, user, fstatus, jcpath);
            bool ares = rbal.UPdateSURVEYORAppointment(hfcreatedby.Value, regid, ddlusers.SelectedValue.ToString(), hfuserid.Value);

            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status == "26")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Surveyor Successfully','success');", true);
                    BindTAHRequestReport("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                    //          DataSet cds = rbal.GetAppointmentscount(hdnregid.Value, portalUser.District_ID, "DTAH");
                    //          if (cds.Tables[0].Rows.Count > 0)
                    //          {
                    //              if (cds.Tables[0].Rows[0][0].ToString() == "0")
                    //              {
                    //                  ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //      title: 'Updated!',
                    //      text: 'Request Forwarded Successfully, Please Assign Surveyor to the Project',
                    //      icon: 'success'
                    //}).then((value) => {
                    //      window.location ='AppointmentofDeputyTahsildar.aspx';
                    //  });", true);
                    //              }
                    //              else
                    //              {
                    //                  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Surveyor Successfully','success');", true);
                    //                  BindTAHRequestReport("");
                    //                  pnlgrid.Visible = true;
                    //                  pnlform.Visible = false;
                    //              }
                    //          }


                    //  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Deputy Tahsildhar Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                }
                if (status == "29")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to LAO Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    BindTAHRequestReport("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }



            }
            //string path = hdnfilepath.Value;
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
            //if (hdnflow.Value == "F")
            //{
            //    newfile = regid + "_" + dt + "_DTAHNotes.pdf";
            //}
            //else
            //{
            //    newfile = regid + "_" + dt + "_DTAHReturnNotes.pdf";
            //}
            //string n = Path.GetDirectoryName(path) + "\\" + newfile;

            //if (File.Exists(path))
            //{
            //    string oldFile = path;

            //    if (hdnflow.Value == "F")
            //    {
            //        jcpath = AddDataToNewPage(oldFile, n);
            //    }
            //    else
            //    {
            //        jcpath = AddDataToNewPageReturn(oldFile, n);
            //    }

            //}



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
                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 480, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 410, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 400, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);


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
            BindTAHRequestReport("");
        }

        protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Total")
                {
                    BindTAHRequestReport("");
                }
                else if (e.CommandName == "NotViewed")
                {
                    BindTAHRequestReport("1");
                }
                else if (e.CommandName == "Opened")
                {
                    BindTAHRequestReport("2");
                }
                else if (e.CommandName == "ReturnedTOLAO")
                {
                    BindTAHRequestReport("29");
                }
                else if (e.CommandName == "Forwardedtodptah")
                {
                    BindTAHRequestReport("26");
                }
                else if (e.CommandName == "ReturnedFromdptah")
                {
                    BindTAHRequestReport("21");
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            Updatestatus(hdnregid.Value, "20", txtremarks.Text, "");
        }
    }
}