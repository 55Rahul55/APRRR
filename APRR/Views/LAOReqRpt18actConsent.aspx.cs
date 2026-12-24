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
    public partial class LAOReqRpt18actConsent : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        string DistId = string.Empty;
        private readonly object Element;

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

                //SendSMSService sm = new SendSMSService();
                //sm.Sendmessage();
                Page.MaintainScrollPositionOnPostBack = true;
                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        string RegistrationID = "";
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            DistId = portalUser.District_ID.ToString();
                        }
                        BindLAORequestReport_Consent("");
                        #region Dropdownbinding
                        if (Request.QueryString["?enc"] != null)
                        {
                            string Createdbyid = "";
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                            string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                            RegistrationID = QueryStringparameters[0].Split('=')[1];

                            BindForm(RegistrationID);
                        }
                        #endregion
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
            DataTable dt = sbal.ValidateSign_Consent(hfuserid.Value, "");
            if (dt.Rows.Count > 0)
            {
                hdntokentype.Value = dt.Rows[0]["TokenType"].ToString();
            }
            else
            {
                hdntokentype.Value = "";
            }
        }

        protected void BindLAORequestReport_Consent(string status)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                string userid = portalUser.UserID;
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetLAORequest18ACT_Consent(DistId, status, userid);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdstatus.DataSource = ds.Tables[0];
                    grdstatus.DataBind();
                    // lbltotal.Text = ds.Tables[0].Rows[0]["Total_Requests"].ToString();
                    // lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                    //// lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                    // lblapproved.Text = ds.Tables[0].Rows[0]["Forwarded_TO_JC"].ToString();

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

            //GridViewRow gvRow = e.Row;
            //if (gvRow.RowType == DataControlRowType.Header)
            //{
            //    if (gvRow.Cells[5].Text == "Agriculture Land (In Acrs.)")
            //    {
            //        gvRow.Cells.Remove(gvRow.Cells[5]);
            //        GridViewRow gvHeader = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
            //        TableCell headerCell0 = new TableCell()
            //        {
            //            Text = "Total Land area Required",
            //            HorizontalAlign = HorizontalAlign.Center,
            //            RowSpan = 2
            //        };

            //        gvHeader.Cells.Add(headerCell0);

            //        grdReqReport.Controls[0].Controls.AddAt(5, gvHeader);
            //    }
            //}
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
            BindLAORequestReport_Consent("");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            BindLAORequestReport_Consent("1");
        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            BindLAORequestReport_Consent("2");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            BindLAORequestReport_Consent("3");
        }

        public void Binduserids(string pid)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            UsersBAL objbal = new UsersBAL();

            DataTable dtDist = new DataTable();
            ddlusers.Items.Clear();

            dtDist = objbal.GetDTAHUSers_Consent(pid, portalUser.UserID);
            if (dtDist.Rows.Count > 0)
            {
                ddlusers.DataSource = dtDist;
                ddlusers.DataTextField = "NAME"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlusers.DataValueField = "ID";
                ddlusers.DataBind();
            }
            ddlusers.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "0"));
        }
        public void BindForm(string tid)
        {
            DataSet ds = rbal.GetRequestByLAOid18ACT_Consent(tid);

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
                hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["COL_FilePath"].ToString());
                //hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("CRR=" + tid);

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
                hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                hdnflow.Value = ds.Tables[0].Rows[0]["Flow"].ToString();
                if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "25")
                {
                    lblstatus.Visible = true;
                }
                else
                {
                    lblstatus.Visible = false;
                }

                //if (ds.Tables[0].Rows[0]["TAH_Return_FilePath"].ToString() != "")
                //{
                //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["TAH_Return_FilePath"].ToString());
                //}
                //else if (ds.Tables[0].Rows[0]["LAO_FilePath"].ToString() != "")
                //{
                //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["LAO_FilePath"].ToString());
                //}
                //else
                //{
                //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_To_LAO_Filepath"].ToString());

                //}
                HyperLink1.NavigateUrl = "/APRR/Views/AppendixSchedules18ACT.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());
                if (ds.Tables[0].Rows[0]["Flow"].ToString() == "F")
                {
                    pnlappointment.Visible = true;
                    Binduserids(ds.Tables[0].Rows[0]["Created_By"].ToString());
                    lnkaddnotes.Visible = true;
                    hdnfilepath.Value = ds.Tables[0].Rows[0]["COL_To_LAO_Filepath"].ToString();
                    HyperLink2.Visible = false;
                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "1" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "2")
                    {

                        txtremarks.Visible = false;
                        pnlsign.Visible = true;
                        //ddlforwardto.Enabled = true;

                        rbal.UpdateLAOApproverejectstatus18ACT_Consent("2", tid, "", "", "", "");

                        // ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                    }
                    else
                    {

                        txtremarks.Visible = false;
                        pnlsign.Visible = true;

                        //hlviewnotes.NavigateUrl = "~/Views/AppendixDocuments18ACT.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Col_FilePath"].ToString());


                        //ddlforwardto.SelectedValue= ds.Tables[0].Rows[0]["COL_Forwarded"].ToString();
                        //ddlforwardto.Enabled = false;


                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                    }
                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "17")
                    {
                        if (ds.Tables[1].Rows.Count > 0)
                        {
                            System.Web.UI.WebControls.ListItem li = ddlusers.Items.FindByValue(ds.Tables[1].Rows[0]["Tah_UserID"].ToString());
                            if (li != null)
                            {
                                ddlusers.SelectedValue = ds.Tables[1].Rows[0]["Tah_UserID"].ToString();
                            }
                        }
                        else
                        {
                            ddlusers.Items.Clear();
                        }
                        // ddlusers.SelectedValue = ds.Tables[1].Rows[0]["Tah_UserID"].ToString();
                    }
                }
                if (ds.Tables[0].Rows[0]["Flow"].ToString() == "R")
                {
                    pnlappointment.Visible = true;
                    Binduserids(ds.Tables[0].Rows[0]["Created_By"].ToString());
                    if (ds.Tables[1].Rows[0]["Tah_UserID"].ToString() == "")
                    {
                        ddlusers.SelectedValue = "0";
                    }
                    else
                    {
                        System.Web.UI.WebControls.ListItem li = ddlusers.Items.FindByValue(ds.Tables[1].Rows[0]["Tah_UserID"].ToString());
                        if (li != null)
                        {
                            ddlusers.SelectedValue = ds.Tables[1].Rows[0]["Tah_UserID"].ToString();
                        }

                    }

                    lnkaddnotes.Visible = false;
                    HyperLink2.Visible = true;
                    HyperLink2.NavigateUrl = "/APRR/Views/Appendix1A_LAO18ACT.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());

                    //if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "25")
                    //{
                    //    HyperLink1.NavigateUrl = "/APRR/Views/Appendix1A_LAO.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());
                    //    // HyperLink1.NavigateUrl = "/APRR/Views/AppendixSchedules.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());
                    //}
                    //else
                    //{
                    //    HyperLink2.Visible = true;
                    //    HyperLink2.NavigateUrl = "/APRR/Views/Appendix1A_LAO.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + tid + "&PID=" + ds.Tables[0].Rows[0]["Created_By"].ToString());
                    //}


                    hdnfilepath.Value = ds.Tables[0].Rows[0]["TAH_Return_FilePath"].ToString();


                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "4")
                    {

                        txtremarks.Visible = false;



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
        public void Bindremarks(string regid)
        {
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionLAOtoCOSign18ACT_Consent(regid, DistId);

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                if (dr["Remarks"].ToString() != "")
                {
                    if (dr["Role"].ToString().ToLower() == "lao")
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
        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    BindForm(tid);

                }
            }
            catch (Exception)
            {

                throw;
            }
        }


        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                //Updatestatus(hdnregid.Value, "17", txtremarks.Text, "1");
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
        public void UpdatestatusConsent(string regid, string status, string remarks, string fstatus)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string newfile = "", jcpath = "";
            string user = hfuserid.Value;
            string path = "";
            bool res = rbal.UpdateLAOApproverejectstatus18ACTConsent(status, regid, remarks, user, fstatus, path);
            bool ares = rbal.UPdateDTAHAppointmentConsent(hfcreatedby.Value, regid, ddlusers.SelectedValue.ToString(), hfuserid.Value);

            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details_Consent(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, hdnsignedData.Value, user);
            if (res)
            {
                if (status == "17")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Deputy Tahsildhar Successfully','success');", true);
                    BindLAORequestReport_Consent("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                    //          DataSet cds = rbal.GetAppointmentscount(hdnregid.Value, portalUser.District_ID, "TAH");
                    //          if (cds.Tables[0].Rows.Count > 0)
                    //          {
                    //              if (cds.Tables[0].Rows[0][0].ToString() == "0")
                    //              {
                    //                  ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //      title: 'Updated!',
                    //      text: 'Request Forwarded Successfully, Please Assign Deputy Tahsildhar to the Project',
                    //      icon: 'success'
                    //}).then((value) => {
                    //      window.location ='AppointmentofTahsildar.aspx';
                    //  });", true);
                    //              }
                    //              else
                    //              {
                    //                  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Deputy Tahsildhar Successfully','success');", true);
                    //                  BindLAORequestReport("");
                    //                  pnlgrid.Visible = true;
                    //                  pnlform.Visible = false;
                    //              }
                    //          }

                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Tahsildhar Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                }
                if (status == "25")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Approved Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    BindLAORequestReport_Consent("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }


            }
            //if (hdnflow.Value == "F")
            //{
            //    newfile = regid + "_" + dt + "_LAONotes.pdf";
            //    path = hdnfilepath.Value;

            //}
            //else
            //{
            //    newfile = regid + "_" + dt + "_LAOReturnNotes.pdf";
            //    path = hdnfilepath.Value;

            //}

            ////string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            ////string filename = Path.GetFileNameWithoutExtension(path);
            ////string newfile = filename+"_"+dt + "_COL.pdf";
            ////string n=Path.GetDirectoryName(path)+"\\"+ newfile;
            ////string npath = path.Replace(filename, newfile);
            //if (File.Exists(path))
            //{
            //    if (hdnflow.Value == "F")
            //    {
            //        string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //        path = AddDataToNewPageForward(path, n);
            //    }
            //    if (hdnflow.Value == "R")
            //    {
            //        string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //        path = AddDataToNewPageReturn(path, n);
            //    }
            //    //string oldFile = path;
            //    //string newFile = npath;
            //    //string colpath=  AddDataToNewPage(oldFile, n);

            //    //using (var reader = new PdfReader(oldFile))
            //    //{
            //    //    using (var fileStream = new FileStream(newFile, FileMode.OpenOrCreate, FileAccess.Write))
            //    //    {
            //    //        var document = new iTextSharp.text.Document(reader.GetPageSizeWithRotation(1));
            //    //        var writer = PdfWriter.GetInstance(document, fileStream);

            //    //        document.Open();
            //    //        document.NewPage();
            //    //        Paragraph p2 = new Paragraph("This is Second Page");
            //    //        document.Add(p2);
            //    //        //Add the paragarh to the document  
            //    //                         //int pageno = reader.NumberOfPages;
            //    //                         //for (var i = 1; i <= reader.NumberOfPages; i++)
            //    //                         //{


            //    //        //    var baseFont = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            //    //        //    var importedPage = writer.GetImportedPage(reader, i);

            //    //        //    var contentByte = writer.DirectContent;
            //    //        //    contentByte.BeginText();
            //    //        //    contentByte.SetFontAndSize(baseFont, 8);
            //    //        //    if (i == pageno)
            //    //        //    {

            //    //        //        contentByte.ShowTextAligned(PdfContentByte.ALIGN_LEFT, txtremarks.Text, 50, 750, 0);
            //    //        //        //var multiLineString = "Hello,\r\nWorld!".Split('\n');

            //    //        //        //foreach (var line in multiLineString)
            //    //        //        //{
            //    //        //        //    contentByte.ShowTextAligned(PdfContentByte.ALIGN_LEFT, line, 200, 200, 0);
            //    //        //        //}

            //    //        //    }

            //    //        //    contentByte.EndText();
            //    //        //    contentByte.AddTemplate(importedPage, 0, 0);
            //    //        //}

            //    //        document.Close();
            //    //        writer.Close();
            //    //    }
            //    //}

            //}



        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            UpdatestatusConsent(hdnregid.Value, "25", txtremarks.Text, "");
        }
        public string GenerateNotes(string id)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + id + "\\" + id + dt + "_LAONotes.pdf";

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
        public string GeneratePdfs(string id)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + id + "\\" + id + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"].ToString() + "\\" + id))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs"].ToString() + "\\" + id);
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/Form1.aspx?t=" + id;


                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"];


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path + "\\" + id;
                    var wkhtml = pathEXE + "Amaravathiack.exe";

                    //   var wkhtmlDir = @"D:\Pdf\ICG\";
                    //   var wkhtml = @"D:\PDFEXE\IncomeGen.exe";

                    using (var p = new Process())
                    {
                        p.StartInfo.CreateNoWindow = true;
                        p.StartInfo.RedirectStandardOutput = true;
                        p.StartInfo.RedirectStandardError = true;
                        p.StartInfo.RedirectStandardInput = true;
                        p.StartInfo.UseShellExecute = false;
                        p.StartInfo.FileName = wkhtml;
                        p.StartInfo.WorkingDirectory = wkhtmlDir;

                        string switches = "";
                        switches += "--print-media-type ";
                        switches += "--margin-top 5mm --margin-bottom 5mm --margin-right 10mm --margin-left 10mm ";
                        switches += "--page-size A4 ";
                        switches += "--disable-smart-shrinking";
                        p.StartInfo.Arguments = switches + " " + url + " " + id + ".pdf";
                        try
                        {
                            p.Start();
                            //read output
                            byte[] buffer = new byte[327689];
                            byte[] file;
                            using (var ms = new MemoryStream())
                            {
                                while (true)
                                {
                                    int read = p.StandardOutput.BaseStream.Read(buffer, 0, buffer.Length);

                                    if (read <= 0)
                                    {
                                        break;
                                    }
                                    ms.Write(buffer, 0, read);
                                }
                                file = ms.ToArray();
                            }
                            // wait or exit
                            p.WaitForExit();
                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'Y', "SUCCESS");
                            // read the exit code, close process
                            int returnCode = p.ExitCode;
                            p.Close();
                            result = true;
                        }
                        catch (Exception ex)
                        {

                            //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                            p.Close();
                            //result = false;
                        }
                    }
                }
                catch (Exception ex)
                {
                    //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                    ex.Message.ToString();
                    result = false;
                }


            }

            return fpath;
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

                    ColumnText ct = new ColumnText(stamper.GetOverContent(1));

                    iTextSharp.text.Rectangle rect = new iTextSharp.text.Rectangle(46, 190, 530, 36);
                    ct.SetSimpleColumn(36, 36, PageSize.A4.Width - 36, PageSize.A4.Height - 175);
                    ct.Go();
                    iTextSharp.text.Rectangle rectangle = reader.GetPageSize(1);
                    int HfPgNumber = 1;
                    int pagenumbers = reader.NumberOfPages;
                    stamper.InsertPage(Convert.ToInt16(1), rectangle);
                    BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    PdfContentByte overContent = stamper.GetOverContent(pagenumbers + 1);

                    overContent.SaveState();
                    overContent.BeginText();
                    overContent.SetFontAndSize(font, 8);
                    overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtremarks.Text, 40, 770, 0);
                    overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 755, 0);
                    overContent.SetFontAndSize(Boldfont, 8);
                    overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, hfname.Value, 500, 755, 0);
                    overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + hfdesignation.Value + ")", 500, 745, 0);

                    // overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
                    overContent.EndText();
                    overContent.RestoreState();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }

        protected string AddDataToNewPageForward(string opath, string newpath)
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
                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 310, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 240, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 230, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);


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
            BindLAORequestReport_Consent("");
        }

        protected void grdstatus_PreRender(object sender, EventArgs e)
        {
            if (grdstatus.Rows.Count > 0)
            {
                grdstatus.UseAccessibleHeader = true;
                grdstatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdstatus.FooterRow.TableSection = TableRowSection.TableFooter;

            }
        }

        protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Total")
                {
                    BindLAORequestReport_Consent("");
                }
                else if (e.CommandName == "NotViewed")
                {
                    BindLAORequestReport_Consent("1");
                }
                else if (e.CommandName == "Opened")
                {
                    BindLAORequestReport_Consent("2");
                }
                else if (e.CommandName == "ForwardedTOTahsildar")
                {
                    BindLAORequestReport_Consent("17");
                }
                else if (e.CommandName == "Returnedfromtah")
                {
                    BindLAORequestReport_Consent("18");
                }
                else if (e.CommandName == "Approved")
                {
                    BindLAORequestReport_Consent("25");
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
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                }
                else
                {
                    txtremarks.Visible = false;

                    pnlsign.Visible = true;
                    txtremarks.Focus();
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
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
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

        }

        protected void grdReqReport_DataBound(object sender, EventArgs e)
        {

        }

        protected void grdReqReport_DataBound1(object sender, EventArgs e)
        {
            if (grdReqReport.Rows.Count > 0)
            {
                grdReqReport.UseAccessibleHeader = true;
                grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
            }
            GridViewRow row = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);
            TableHeaderCell cell = new TableHeaderCell();
            cell.Text = "Customers";
            cell.ColumnSpan = 2;
            row.Controls.Add(cell);

            cell = new TableHeaderCell();
            cell.ColumnSpan = 2;
            cell.Text = "Employees";
            row.Controls.Add(cell);

            row.BackColor = ColorTranslator.FromHtml("#3AC0F2");
            grdReqReport.HeaderRow.Parent.Controls.AddAt(0, row);
        }

        protected void grdReqReport_RowCreated(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                GridView HeaderGrid = (GridView)sender;
                GridViewRow HeaderGridRow = new GridViewRow(0, 4, DataControlRowType.Header,
                                                            DataControlRowState.Insert);  //creating new Header Type 
                TableCell HeaderCell = new TableCell(); //creating HeaderCell
                HeaderCell.Text = "Department";
                HeaderCell.ColumnSpan = 2;
                HeaderGridRow.Cells.Add(HeaderCell);//Adding HeaderCell to header.



                grdReqReport.Controls[0].Controls.AddAt(0, HeaderGridRow);
            }
        }

        protected void btnfowardLAO_Click(object sender, EventArgs e)
        {

            //bool res = rbal.UpdateCOLTOLAOApproverejectstatus("16", hdnregid.Value, txtremarks.Text, hfuserid.Value, "", "");
            //if (res)
            //{
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to LAO Successfully','success');", true);
            //    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
            //    BindLAORequestReport("");
            //    pnlgrid.Visible = true;
            //    pnlform.Visible = false;
            //}
        }
    }
}