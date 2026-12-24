using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using iTextSharp.text;
using iTextSharp.text.pdf;

namespace APRR.Views
{
    public partial class DepTAHReqRptEdit : System.Web.UI.Page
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
                            // hfname.Value = portalUser.UserName.ToString();
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            DistId = portalUser.District_ID.ToString();
                        }
                        BindDEPTAHRequestReport("");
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

        protected void BindDEPTAHRequestReport(string status)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                string userid = portalUser.UserID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetDepTAHRequestReportEDit(DistId, status, userid);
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
            //        lnkupdate.NavigateUrl = "~/Views/AppendixDocuments.aspx?t=" + Encrypted.EncyptIt(hdnregid.Value);
            //    }
            //}
        }


        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    DataSet ds = rbal.GetRequestsByDepTAhidEdit(tid);

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        hdnregid.Value = tid;
                        lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                        lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                        lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                        lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                        lblcost.Text = ds.Tables[0].Rows[0]["EstimatedCostOfProject"].ToString();
                        lbldate.Text = ds.Tables[0].Rows[0]["Date"].ToString();
                        Session["ProjectID"] = ds.Tables[0].Rows[0]["Created_By"].ToString();
                        Session["AppID"] = tid;
                       // hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("CRR=" + tid);


                        pnlgrid.Visible = false;
                        pnlform.Visible = true;

                        txtremarks.Text = "";
                        hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                        hdnflow.Value = ds.Tables[0].Rows[0]["Flow"].ToString();
                        if (ds.Tables[0].Rows[0]["DTAH_EDIT_FilePath"].ToString() != "")
                        {
                            ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["DTAH_EDIT_FilePath"].ToString());
                        }
                        else if (ds.Tables[0].Rows[0]["CO_EDIT_FilePath"].ToString() != "")
                        {
                            ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["CO_EDIT_FilePath"].ToString());
                        }
                        else if (ds.Tables[0].Rows[0]["TAH_EDIT_FilePath"].ToString() != "")
                        {
                            ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["TAH_EDIT_FilePath"].ToString());
                        }

                        if (ds.Tables[0].Rows[0]["Flow"].ToString() == "F")
                        {
                            lnkaddnotes.Visible = true;
                            HyperLink1.NavigateUrl = "/APRR/Views/AppendixSchedulesEdit.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());
                            hdnpath.Value = ds.Tables[0].Rows[0]["TAH_EDIT_FilePath"].ToString();

                            txtremarks.Visible = false;
                            ipdf.Visible = true;
                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "2" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "1")
                            {
                                rbal.UpdateDepTAHApproverejectstatusEdit("2", tid, "", "", "", "");




                            }
                            else
                            {



                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                            }
                        }
                        if (ds.Tables[0].Rows[0]["Flow"].ToString() == "R")
                        {
                            lnkaddnotes.Visible = false;
                            HyperLink1.NavigateUrl = "/APRR/Views/Appendix1A_DTahEdit.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());
                            hdnpath.Value = ds.Tables[0].Rows[0]["CO_EDIT_FilePath"].ToString();

                            txtremarks.Visible = false;
                            ipdf.Visible = true;
                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "24")
                            {



                            }
                            else
                            {


                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);
                            }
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
                    if (ds.Tables[1].Rows.Count > 0)
                    {
                        gvPNLAO.DataSource = ds.Tables[1];
                        gvPNLAO.DataBind();
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnflow.Value == "F")
            {
                if (hdnstatus.Value == "2" || hdnstatus.Value == "1")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                    ipdf.Visible = false;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('show');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                }
            }
            if (hdnflow.Value == "R")
            {
                if (hdnstatus.Value == "24")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                    ipdf.Visible = false;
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
            ipdf.Visible = true;

        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {

                Updatestatus(hdnregid.Value, "22", txtremarks.Text, "");

            }
            catch (Exception ex)
            {

            }
        }
        public void Updatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "";
            string user = hfuserid.Value;
            string path = hdnpath.Value;
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string filename = Path.GetFileNameWithoutExtension(path);


            if (File.Exists(path))
            {
                string jcpath = "";
                string oldFile = path;
                if (hdnflow.Value == "F")
                {
                    newfile = regid + "_" + dt + "_DepTAHNotesEdit.pdf";
                }
                else
                {
                    newfile = regid + "_" + dt + "_DepTAHReturnNotesEdit.pdf";
                }

                string n = Path.GetDirectoryName(path) + "\\" + newfile;
                if (hdnflow.Value == "F")
                {
                    jcpath = AddDataToNewPage(oldFile, n);
                }
                else
                {
                    jcpath = AddDataToNewPageReturn(oldFile, n);
                }
                bool res = rbal.UpdateDepTAHApproverejectstatusEdit(status, regid, remarks, user, fstatus, jcpath);
                if (res)
                {
                    if (status == "22")
                    {
          //              ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
          //      title: 'Updated!',
          //      text: 'Request Forwarded Successfully, Please Assign Computer Operator to the Project',
          //      icon: 'success'
          //}).then((value) => {
          //      window.location ='AppointmentofComputerOperator.aspx';
          //  });", true);
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Computer Operator Successfully','success');", true);
                        //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                        BindDEPTAHRequestReport("");
                        pnlgrid.Visible = true;
                        pnlform.Visible = false;
                    }

                    if (status == "23")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to Tahsildar Successfully','success');", true);
                        //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                        BindDEPTAHRequestReport("");
                        pnlgrid.Visible = true;
                        pnlform.Visible = false;
                    }

                }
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
                    ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 310, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 240, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 230, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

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
                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 650, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 580, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 570, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);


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
            BindDEPTAHRequestReport("");
        }

        protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Total")
                {
                    BindDEPTAHRequestReport("");
                }
                else if (e.CommandName == "NotViewed")
                {
                    BindDEPTAHRequestReport("1");
                }
                else if (e.CommandName == "Opened")
                {
                    BindDEPTAHRequestReport("2");
                }
                else if (e.CommandName == "ReturnedTOTAH")
                {
                    BindDEPTAHRequestReport("23");
                }
                else if (e.CommandName == "ForwardedtoCO")
                {
                    BindDEPTAHRequestReport("22");
                }
                else if (e.CommandName == "ReturnedFromCO")
                {
                    BindDEPTAHRequestReport("24");
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            Updatestatus(hdnregid.Value, "23", txtremarks.Text, "");
        }

        protected void gvPNLAO_PreRender(object sender, EventArgs e)
        {
            if (gvPNLAO.Rows.Count > 0)
            {
                gvPNLAO.UseAccessibleHeader = true;
                gvPNLAO.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvPNLAO.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void gvPNLAO_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnpath");
                if (Recivedstatus.Value != "")
                {
                    HyperLink hypnlink = (HyperLink)e.Row.FindControl("hypnlink");
                    hypnlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Recivedstatus.Value); ;
                }
            }
        }
    }
}