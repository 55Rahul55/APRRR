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
    public partial class DepTAHReqRptEditPNWise : System.Web.UI.Page
    {
        Appendix1Bal objbal = new Appendix1Bal();
        RequestsBAL rbal = new RequestsBAL();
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
                        string ProjectID = "", DistID = "";
                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID.ToString();

                            BindProjects(DistID);
                            Bindtoken();
                        }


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

        public void BindProjects(string did)
        {
            try
            {


                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectsDTAHEDIT(did, hfuserid.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindAppids()
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                    DataTable ads = objbal.GetRequisitionsDTAHEDIT(portalUser.UserID, ddlProjectName.SelectedValue.ToString());
                    if (ads.Rows.Count > 0)
                    {
                        if (ads.Rows.Count > 0)
                        {
                            ddlappno.DataSource = ads;
                            ddlappno.DataTextField = "RegistrationID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                            ddlappno.DataValueField = "RegistrationID";
                            ddlappno.DataBind();
                        }
                        ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                    }
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindAppids();
            pnlgrid.Visible = false;
            pnlremarks.Visible = false;
        }

        protected void ddlappno_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindGrid();
        }
        public void BindGrid()
        {
            try
            {
                if (ddlappno.SelectedValue.ToString() != "00")
                {

                    pnlgrid.Visible = true;

                    txtremarks.Text = "";
                    DataSet dt = objbal.GetPNIDDTAHEDIT(ddlappno.SelectedValue.ToString());
                    if (dt.Tables[0].Rows.Count > 0)
                    {
                        gvPNLAO.DataSource = dt.Tables[0];
                        gvPNLAO.DataBind();

                        //  hdnfilepath.Value = dt.Tables[1].Rows[0]["COL_To_LAO_Filepath"].ToString();
                    }
                    else
                    {
                        pnlremarks.Visible = false;

                    }

                }
            }
            catch (Exception ex)
            {

                throw;
            }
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
                HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdpnpath");
                HiddenField hdnpnid = (HiddenField)e.Row.FindControl("hdnpnid");
                HiddenField hdnflag = (HiddenField)e.Row.FindControl("hdnpnstatus");
                if (Recivedstatus.Value != "")
                {
                    HyperLink hypnlink = (HyperLink)e.Row.FindControl("hypnlink");
                    hypnlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Recivedstatus.Value); ;
                }
                HiddenField hdnflowflag = (HiddenField)e.Row.FindControl("hdnflowflag");
                HyperLink hypSchedules = (HyperLink)e.Row.FindControl("hypSchedules");
                HyperLink HyperLink1 = (HyperLink)e.Row.FindControl("HyperLink1");
                hypSchedules.NavigateUrl = "/APRR/Views/AppendixSchedulesEdit.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + ddlappno.SelectedValue.ToString() + "&PID=" + ddlProjectName.SelectedValue.ToString() + "&PNID=" + hdnpnid.Value);

                if (hdnflowflag.Value=="F")
                {

                    HyperLink1.Visible = false;

                }
                else if (hdnflowflag.Value == "R")
                {
                    HyperLink1.Visible = true;

                    HyperLink1.NavigateUrl = "/APRR/Views/Appendix1A_DTahEdit.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + ddlappno.SelectedValue.ToString() + "&PID=" + ddlProjectName.SelectedValue.ToString() + "&PNID=" + hdnpnid.Value);
                    //if (hdnflag.Value=="23")
                    //{
                    //    hypSchedules
                    //    //hypSchedules.NavigateUrl = "/APRR/Views/AppendixSchedulesEdit.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + ddlappno.SelectedValue.ToString() + "&PID=" + ddlProjectName.SelectedValue.ToString() + "&PNID=" + hdnpnid.Value);
                    //}
                    //else
                    //{
                    //    hypSchedules.NavigateUrl = "/APRR/Views/Appendix1A_DTahEdit.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + ddlappno.SelectedValue.ToString() + "&PID=" + ddlProjectName.SelectedValue.ToString() + "&PNID=" + hdnpnid.Value);
                    //}
              

                }

          
                if (hdnflag.Value == "1" || hdnflag.Value == "2")
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    lb.Text = "Proceed";
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "Pending";

                }
                else
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");

                    lb.Text = "View Notes";
                }
            }
        }

        protected void gvPNLAO_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                Appendix1Bal bal = new Appendix1Bal();
                if (e.CommandName == "ViewPN")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string pnid = e.CommandArgument.ToString();
                    DataSet ds = bal.GetPNIDDTAHEDIT_byPNIID(pnid);
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        pnlremarks.Visible = true;
                        hfpnid.Value = pnid;
                        hdnsignedData.Value = "";
                        hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                        hdnflow.Value = ds.Tables[0].Rows[0]["Flow"].ToString();
                        //if (ds.Tables[0].Rows[0]["DTAH_EDIT_FilePath"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["DTAH_EDIT_FilePath"].ToString());
                        //}
                        //else
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["TAH_EDIT_FilePath"].ToString());

                        //}
                        if (ds.Tables[0].Rows[0]["Flow"].ToString() == "F")
                        {
                            pnlsign.Visible = true;
                            hdnfilepath.Value = ds.Tables[0].Rows[0]["TAH_EDIT_FilePath"].ToString();
                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "1" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "2")
                            {
                                lnkaddnotes.Visible = true;
                                txtremarks.Visible = true;
                                pnlsign.Visible = false;
                                txtremarks.Focus();
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('show');", true);

                            }
                            else
                            {

                                lnkaddnotes.Visible = false;
                                txtremarks.Visible = false;

                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                            }
                        }
                        if (ds.Tables[0].Rows[0]["Flow"].ToString() == "R")
                        {
                            lnkaddnotes.Visible = false;
                       

                            txtremarks.Visible = false;
                            pnlsign.Visible = true;
                           
                        }
                        Bindremarks(ddlappno.SelectedValue.ToString(), pnid);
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
                txtremarks.Visible = true;

                pnlsign.Visible = false;
                txtremarks.Focus();
                if (hdnstatus.Value == "1" || hdnstatus.Value == "2")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('show');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);
                }
            }
            if (hdnflow.Value == "R")
            {
                if (hdnstatus.Value == "18" || hdnstatus.Value == "25")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                    pnlsign.Visible = false;
                    if (hdnstatus.Value == "18")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);
                    }
                    else if (hdnstatus.Value == "14")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidelaobutton('show');", true);
                    }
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
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hideforwardbutton('hide');", true);

        }
        public void Clear()
        {
            txtremarks.Text = "";
            ddlappno.Items.Clear();
            ddlappno.ClearSelection();
            ddlProjectName.ClearSelection();
            pnlgrid.Visible = false;
            pnlremarks.Visible = false;
        }
        public void Updatestatus(string regid, string status, string remarks, string fstatus)
        {
            string pnid=hfpnid.Value;
            string newfile = "";
            string user = hfuserid.Value;
            bool res = rbal.UpdateDepTAHApproverejectstatusEditPNID(status, pnid, remarks, user, fstatus, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, ddlProjectName.SelectedValue.ToString(), ddlappno.SelectedValue.ToString(), hfpnid.Value, "", txtremarks.Text, hdnsignedData.Value, user);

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
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to DEO Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    Clear();
                }

                if (status == "23")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to Tahsildar Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    Clear();
                }

            }
            //string path = hdnfilepath.Value;
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);


            //if (File.Exists(path))
            //{
            //    string jcpath = "";
            //    string oldFile = path;
            //    if (hdnflow.Value == "F")
            //    {
            //        newfile = regid+"_"+pnid + "_" + dt + "_SeniorAssistantNotesEdit.pdf";
            //    }
            //    else
            //    {
            //        newfile = regid + "_" + pnid + "_" + dt + "_SeniorAssistantReturnNotesEdit.pdf";
            //    }

            //    string n = Path.GetDirectoryName(path) + "\\" + newfile;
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


        protected void lnkback_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                Updatestatus(ddlappno.SelectedValue.ToString(), "22", txtremarks.Text, "");
                //string forward = ddlforwardto.SelectedValue.ToString();
                //if (forward=="1")
                //{
                //    Updatestatus(hdnregid.Value, "3", txtremarks.Text, "1");
                //}
                //else if (forward == "2")
                //{
                //    Updatestatus(hdnregid.Value, "4", txtremarks.Text, "2");
                //}
                //else if (forward == "3")
                //{
                //    Updatestatus(hdnregid.Value, "5", txtremarks.Text, "3");

                //}

            }
            catch (Exception ex)
            {

            }
        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            Updatestatus(ddlappno.SelectedValue.ToString(), "23", txtremarks.Text, "");
        }
        public void Bindremarks(string regid, string PNID)
        {
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionLAOtoCOSignPN(regid, DistId, PNID);

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                if (dr["Remarks"].ToString() != "")
                {
                    if (dr["Role"].ToString().ToLower() == "dtah")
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
    }
}