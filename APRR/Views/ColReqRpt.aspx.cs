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
    public partial class ColReqRpt : System.Web.UI.Page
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
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string RegistrationID = "";
                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            DistId = portalUser.District_ID.ToString();
                        }
                        BindColRequestReport("");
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
        protected void BindColRequestReport(string status)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetColRequestReport(DistId, status, portalUser.UserID);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdstatus.DataSource = ds.Tables[0];
                    grdstatus.DataBind();
                    if (hfrole.Value=="SPLC")
                    {
                        grdstatus.Columns[4].Visible = false;
                        grdstatus.Columns[5].Visible = false;
                    }
                    else
                    {
                        grdstatus.Columns[4].Visible = true;
                        grdstatus.Columns[5].Visible = true;
                    }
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
            //        lnkupdate.NavigateUrl = "~/Views/AppendixDocuments.aspx?t=" + Encrypted.EncyptIt(hdnregid.Value);
            //    }
            //}
        }

        protected void lnktotal_Click(object sender, EventArgs e)
        {
            BindColRequestReport("");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            BindColRequestReport("1");
        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            BindColRequestReport("2");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            BindColRequestReport("3");
        }

        public void Binduserids(string pid,string LAO_UserID)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            UsersBAL objbal = new UsersBAL();

            DataTable dtDist = new DataTable();
            ddlusers.Items.Clear();

            dtDist = objbal.GetLAOUSers(pid, portalUser.UserID);
            if (dtDist.Rows.Count > 0)
            {
                ddlusers.DataSource = dtDist;
                ddlusers.DataTextField = "NAME"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlusers.DataValueField = "ID";
                ddlusers.DataBind();
            }
            ddlusers.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "0"));
            if (LAO_UserID!="")
            {
                if (dtDist.Rows.Count>0)
                {
                    System.Web.UI.WebControls.ListItem li = ddlusers.Items.FindByValue(LAO_UserID);
                    if (li != null)
                    {
                        ddlusers.SelectedValue = LAO_UserID;
                    }
                }
              
            }
        
        }
        public void BindForm(string tid)
        {
            DataSet ds = rbal.GetRequestsByCOLid(tid);

            if (ds.Tables[0].Rows.Count > 0)
            {
                hdnpdfsigndata.Value = "";
                hdnsignedData.Value = "";
                hdnregid.Value = tid;
                hfcreatedby.Value = ds.Tables[0].Rows[0]["Create_By"].ToString();
                lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                //lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                lblcost.Text = ds.Tables[0].Rows[0]["EstimatedCostOfProject"].ToString();
                // lbldate.Text= ds.Tables[0].Rows[0]["Date"].ToString();
                Session["ProjectID"] = tid;
                hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("CRR=" + tid);
                if (ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString() != "")
                {
                    hlagricombined.Visible = true;
                    hlagricombined.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString());
                }
                else
                {
                    hlagricombined.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString() != "")
                {
                    hlagridpr.Visible = true;
                    hlagridpr.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString());
                }
                else
                {
                    hlagridpr.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString() != "")
                {
                    hlnonagricombined.Visible = true;
                    hlnonagricombined.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString());
                }
                else
                {
                    hlnonagricombined.Visible = false;
                }
                if (ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString() != "")
                {
                    hlnonagridpr.Visible = true;
                    hlnonagridpr.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString());
                }
                else
                {
                    hlnonagridpr.Visible = false;
                }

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
                if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "14" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "16")
                {
                    lblstatus.Visible = true;
                }
                else
                {
                    lblstatus.Visible = false;
                }


                //ipdf.Attributes["src"] = null;

                if (ds.Tables[0].Rows[0]["COL_Final_Filepath"].ToString() != "")
                {
                   // ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_Final_Filepath"].ToString());
                }
                else if (ds.Tables[0].Rows[0]["COL_Approval_FilePath"].ToString() != "")
                {
                   // ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_Approval_FilePath"].ToString());
                }
                else if (ds.Tables[0].Rows[0]["JC_Return_FilePath"].ToString() != "")
                {

                    //ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["JC_Return_FilePath"].ToString());
                }
                else if (ds.Tables[0].Rows[0]["Col_FilePath"].ToString() != "")
                {
                  
                    //ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["Col_FilePath"].ToString());
                }
               

                if (ds.Tables[0].Rows[0]["Flow"].ToString() == "F")
                {
                    pnlaftapproval.Visible = false;
                    // hySIAExempted.Visible = false;
                    // hySIANonExempted.Visible = false;
                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "1" || ds.Tables[0].Rows[0]["status_ID"].ToString() == "2")
                    {

                        txtremarks.Visible = true;
                        pnlsign.Visible = false;
                       // ipdf.Visible = false;
                        //ddlforwardto.Enabled = true;

                        rbal.UpdateCOLApproverejectstatus("2", tid, "", "", "", "");

                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                    }
                    else
                    {
                        txtremarks.Visible = false;
                        pnlsign.Visible = true;
                       // ipdf.Visible = true;
                        //hlviewnotes.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Col_FilePath"].ToString());


                        //ddlforwardto.SelectedValue= ds.Tables[0].Rows[0]["COL_Forwarded"].ToString();
                        //ddlforwardto.Enabled = false;


                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                    }
                }
                if (ds.Tables[0].Rows[0]["Flow"].ToString() == "R")
                {
                    hdnfilepath.Value = ds.Tables[0].Rows[0]["Col_FilePath"].ToString();
                    // hdnfilepath.Value = ds.Tables[0].Rows[0]["JC_Return_FilePath"].ToString();
                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "14")
                    {
                      
                        pnlaftapproval.Visible = true;
                        pnlappointment.Visible = true;
                        Binduserids(ds.Tables[0].Rows[0]["Create_By"].ToString(),"");
                        rdsplcoll.Enabled = true;
                        CheckExcemptionSplcoll();
                       
                        //  hySIAExempted.Visible = true;
                        //  hySIANonExempted.Visible = true;

                        if (ds.Tables[0].Rows[0]["Exemption_Flag"].ToString() == "Y" || ds.Tables[0].Rows[0]["NonExemption_Flag"].ToString() == "Y")
                        {
                            //  hySIAExempted.Enabled = false;
                            // hySIANonExempted.Enabled = false;
                        }
                        else
                        {
                            // hySIAExempted.Enabled = true;
                            // hySIANonExempted.Enabled = true;
                        }
                    }
                    else
                    {
                        pnlappointment.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "16")
                    {
                        pnlaftapproval.Visible = true;
                        pnlappointment.Visible = true;
                        if (ds.Tables[1].Rows.Count>0)
                        {
                            Binduserids(ds.Tables[0].Rows[0]["Create_By"].ToString(), ds.Tables[1].Rows[0]["LAO_UserID"].ToString());

                        }
                        else
                        {
                            Binduserids(ds.Tables[0].Rows[0]["Create_By"].ToString(), "");
                        }


                        //  ddlusers.SelectedValue = ds.Tables[1].Rows[0]["LAO_UserID"].ToString();
                        CheckExcemptionSplcoll();
                        rdsplcoll.Enabled = false;
                        //hySIAExempted.Visible = true;
                        //hySIANonExempted.Visible = true;
                        //hySIAExempted.Enabled = false;
                        //hySIANonExempted.Enabled = false;
                    }
                    if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "4")
                    {

                        txtremarks.Visible = false;
                        pnlappointment.Visible = false;


                    }
                    else
                    {
                        txtremarks.Visible = false;
                        pnlsign.Visible = true;
                      //  ipdf.Visible = true;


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
            DataSet ds = rbal.GetRequisionSign(regid, DistId);
            if (hdnstatus.Value=="14" || hdnstatus.Value=="16" || hdnstatus.Value == "4")
            {
               
                foreach (DataRow dr in ds.Tables[0].Rows)
                {

                    if (ds.Tables[1].Rows[0]["SPLFLAG"].ToString()=="Y")
                    {
                        if (portalUser.RoleID == "COL")
                        {
                            if (!(dr["Role"].ToString() == "COL_to_LAO_Remarks"))
                            {
                                if (dr["Remarks"].ToString() != "")
                                {
                                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                                        "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                                    "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                                            "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                                        "</div> </div> </div> </div> <hr />";

                                }
                            }
                        }
                        else
                        {
                            if (dr["Role"].ToString() == "COL_to_LAO_Remarks")
                            {
                                if (dr["Remarks"].ToString() != "")
                                {
                                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                                        "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                                    "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + portalUser.UserName + "</p>" +
                                                                            "<p class='m-0'>(" + portalUser.Designation + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                                        "</div> </div> </div> </div> <hr />";

                                }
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
                    else
                    {
                        if (dr["Remarks"].ToString() != "")
                        {
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                                "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                            "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                                    "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                                "</div> </div> </div> </div> <hr />";

                        }
                    }
                   

                }
            }
            else if (hdnstatus.Value == "3" || hdnstatus.Value == "2" || hdnstatus.Value == "1")
            {
                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString().ToLower()=="col")
                        {
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                          "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                              "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                          "</div> </div> </div> </div> <hr />";
                            break;
                        }
                      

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
                    hdnsignedData.Value = "";
                    BindForm(tid);

                }
            }
            catch (Exception ex)
            {

                SignBAL sbal = new SignBAL();
                sbal.Insert_Errors_UI(hfuserid.Value, "ColReqRPt.aspx", ex.Message, e.CommandArgument.ToString());
            }
        }

        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                Updatestatus(hdnregid.Value, "3", txtremarks.Text, "1");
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
        public void Updatestatus(string regid, string status, string remarks,string fstatus)
        {
         
            string newfile = "", jcpath = "";
            string user = hfuserid.Value;
            string path = "";
            if (hfSignEnable.Value == "Y")
            {
                if (status == "14")
                {
                    string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    byte[] signed_pdf = System.Convert.FromBase64String(hdnpdfsigndata.Value.Trim());
                    string filepath = hdnfilepath.Value;
                    string filename = Path.GetFileNameWithoutExtension(filepath);
                    path = Path.GetDirectoryName(filepath) + "\\" + filename + "_" + dt + "_Signed.pdf";
                    File.WriteAllBytes(path, signed_pdf);
                    System.Threading.Thread.Sleep(5000);
                }
            }
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value,regid , "", "", remarks, hdnsignedData.Value, user);
            bool res = rbal.UpdateCOLApproverejectstatus(status, regid, remarks, user, fstatus, path);
            if (res)
            {
                if (status == "3")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to JC Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    BindColRequestReport("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
                if (status == "14")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Approved Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    BindColRequestReport("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }


            }
            //if (hdnflow.Value=="F")
            //{
            //    path = GenerateNotes(regid);
            //}
            //else
            //{
            //    newfile = regid + "_" + dt + "_COLReturnNotes.pdf";
            //    path = hdnfilepath.Value;

            //}

            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
            //string newfile = filename+"_"+dt + "_COL.pdf";
            //string n=Path.GetDirectoryName(path)+"\\"+ newfile;
            //string npath = path.Replace(filename, newfile);
            //if (File.Exists(path))
            //{
            //    if (hdnflow.Value=="R")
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
            Updatestatus(hdnregid.Value, "14", txtremarks.Text, "");

            //
        }

        public string GenerateNotesCOLtoLAO(string id)
        {

            string createby = hfcreatedby.Value;
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string folder = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\"+ createby +"\\" + id;
            if (!Directory.Exists(folder))
            {
                Directory.CreateDirectory(folder);
            }
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createby + "\\" + id + "\\" + id + dt + "_COLtoLAONotes.pdf";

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
                        ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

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

        public string GenerateNotes(string id)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string createdby = hfcreatedby.Value;
            string folder = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createdby + "\\" + id;
            if (!Directory.Exists(folder))
            {
                Directory.CreateDirectory(folder);
            }
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createdby + "\\" + id + "\\" + id + dt + "_COLNotes.pdf";
          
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
                        ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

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

                    c.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 140, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 70, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 60, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                    c.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }
        protected string AddDataToNewPageReturnCOLtoLAO(string opath, string newpath)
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
            BindColRequestReport("");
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
                    BindColRequestReport("");
                }
                else if (e.CommandName== "NotViewed")
                {
                    BindColRequestReport("1");
                }
               else  if (e.CommandName == "Opened")
                {
                    BindColRequestReport("2");
                }
                else if (e.CommandName == "ForwardedtoJC")
                {
                    BindColRequestReport("3");
                }
                else if (e.CommandName == "ReturnedfromJC")
                {
                    BindColRequestReport("4");
                }
                else if (e.CommandName == "Approved")
                {
                    BindColRequestReport("14");
                }
                else if (e.CommandName == "LAO")
                {
                    BindColRequestReport("16");
                }
                else if (e.CommandName== "ForwardedfromSecretary")
                {
                    BindColRequestReport("100");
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
                //ipdf.Visible = false;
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
            if (hdnflow.Value == "R")
            {
                
                if (hdnstatus.Value == "4" || hdnstatus.Value == "14")
                {
                    txtremarks.Visible = true;

                    txtremarks.Focus();
                    pnlsign.Visible = false;
                    //ipdf.Visible = false;
                    if (hdnstatus.Value == "4")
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
          //  ipdf.Visible = true;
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
            try
            {
                DataSet ds = rbal.GetRequestsByCOLid(hdnregid.Value);
                if (ds.Tables[0].Rows[0]["Exemption_Flag"].ToString() == "Y" || ds.Tables[0].Rows[0]["NonExemption_Flag"].ToString() == "Y")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    string regid = hdnregid.Value;
                    //DataSet dspath = rbal.GetRequestsByCOLid(regid);
                    //string apppath = ds.Tables[0].Rows[0]["COL_Approval_FilePath"].ToString();
                    //string   newfile = regid + "_" + dt + "_COLForwardNotes.pdf";
                    //string n = Path.GetDirectoryName(apppath) + "\\" + newfile;
                   // string Forwardnewpath = AddDataToNewPageForward(apppath, n);
                 
                 
                    string user = hfuserid.Value;
                    string path = "";
                 //   path = GenerateNotesCOLtoLAO(regid);
                 
                    bool res = rbal.UpdateCOLTOLAOApproverejectstatus("16", hdnregid.Value, txtremarks.Text, hfuserid.Value, "", "", "");
                    bool ares = rbal.UPdateLAOAppointment(hfcreatedby.Value, hdnregid.Value, ddlusers.SelectedValue.ToString(), portalUser.UserID);
                    SignBAL signBAL = new SignBAL();
                    signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", txtremarks.Text, hdnsignedData.Value, user);
                    if (res)
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to LAO Successfully','success');", true);
                        BindColRequestReport("");
                        pnlgrid.Visible = true;
                        pnlform.Visible = false;
                        //UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //DataSet cds=  rbal.GetAppointmentscount(hdnregid.Value, portalUser.District_ID, "LAO");
                        //if (cds.Tables[0].Rows.Count>0)
                        //{
                        //    if (cds.Tables[0].Rows[0][0].ToString()=="0")
                        //    {
                        //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to LAO Successfully','success');", true);
                        //        BindColRequestReport("");
                        //        pnlgrid.Visible = true;
                        //        pnlform.Visible = false;
                        //        //                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                        //        //    title: 'Updated!',
                        //        //    text: 'Request Forwarded Successfully, Please Assign LAO to the Project',
                        //        //    icon: 'success'

                        //        //}).then((value) => {
                        //        //    window.location ='AppointmentofLAO.aspx';
                        //        //});", true);
                        //    }
                        //    else
                        //    {
                        //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to LAO Successfully','success');", true);
                        //        BindColRequestReport("");
                        //        pnlgrid.Visible = true;
                        //        pnlform.Visible = false;
                        //    }
                        //}

                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to LAO Successfully','success');", true);
                        //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                        //BindColRequestReport("");
                        //pnlgrid.Visible = true;
                        //pnlform.Visible = false;

                        //Response.Redirect("AppointmentofLAO.aspx");

                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidelaobuttonforwardclick('show');", true);
                   
                    return;
                }
            }
            catch (Exception)
            {

                throw;
            }

      
        }
        public string savefile(FileUpload file,string typ)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRSIALetter"] + hfcreatedby.Value + "\\" + hdnregid.Value + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                string ext = Path.GetFileNameWithoutExtension(file.FileName);
                string ty = Path.GetExtension(file.FileName);
                String ret = Regex.Replace(ext.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + typ+"_"+ ret + dt + ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }
     
        public string GetIP()
        {
            string ipaddress = string.Empty; ;
            ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            if (ipaddress == "" || ipaddress == null)
                ipaddress = Request.ServerVariables["REMOTE_ADDR"];

            return ipaddress;
        }
      
        public void CheckExcemptionSplcoll()
        {
            UsersBAL ubal = new UsersBAL();
            DataSet eds = new DataSet();
            DataSet ds = rbal.GetRequestsByCOLid(hdnregid.Value);
            if (ds.Tables[0].Rows.Count>0)
            {
                if (ds.Tables[0].Rows[0]["Exemption_Flag"].ToString() == "Y" || ds.Tables[0].Rows[0]["NonExemption_Flag"].ToString() == "Y")
                {
                    if (ds.Tables[0].Rows[0]["Exemption_Flag"].ToString() == "Y")
                    {
                        eds = new DataSet();
                        eds = rbal.GetExcemptiondetails(hfcreatedby.Value, hdnregid.Value, "SIA");
                        txtexcemremarks.Text = eds.Tables[0].Rows[0]["Remarks"].ToString();
                        rdsia.SelectedValue = "1";
                        rdsia.Enabled = false;
                        hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + eds.Tables[0].Rows[0]["UploadLetterForSIAExemption"].ToString());
                        hyfileexemp.Visible = true;
                        FileExeemption.Visible = false;
                        txtexcemremarks.ReadOnly = true;
                        lnkexempsubmit.Visible = true;
                        lnkexempsubmit.Enabled = false;
                        lnkexempsubmit.Text = "Submitted";
                        pnluploadcol.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["NonExemption_Flag"].ToString() == "Y")
                    {
                        DataTable dt = ubal.GetNonsiaExcempbyID(hdnregid.Value);
                        lnknonexmsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                        lnknonexmsubmit.Enabled = false;
                        //lnknonexmsubmit.Attributes.Add("style", "cursor:default");
                        //lnknonexmsubmit.Attributes.Add("style", "background:#79b979");
                       
                        lblremarkscol.Text = "Remarks by Commissioner";
                        lblsia.Text = "SIA Agency Appointment Letter";
                        hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COMM_Approval_Path"].ToString());
                        txtexcemremarks.Text = dt.Rows[0]["NE_COMM_Approval_Remarks"].ToString();
                        rdsia.SelectedValue = "2";
                        rdsia.Enabled = false;
                        hyfileexemp.Visible = true;
                        txtexcemremarks.ReadOnly = true;
                        FileExeemption.Visible = false;
                        lnkexempsubmit.Visible = false;
                      //  lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                        pnluploadcol.Visible = true;
                        fileexpert.Visible = false;
                        filegramasabha.Visible = false;
                        filesiafinalreport.Visible = false;
                        hyexpert.Visible = true;
                        hygramasabha.Visible = true;
                        hysiafinalreport.Visible = true;
                        hyexpert.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Expert_Report_Path"].ToString());
                        hysiafinalreport.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_SIA_Final_Report_Path"].ToString());
                        hygramasabha.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Gramasabha_Resolution_Path"].ToString());

                        //eds = new DataSet();
                        //eds = rbal.GetExcemptiondetails(hfcreatedby.Value, hdnregid.Value, "NONSIA");
                        //txtexcemremarks.Text = eds.Tables[0].Rows[0]["Remarks"].ToString();
                        //hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + eds.Tables[0].Rows[0]["UploadLetterForSIAExemption"].ToString());
                        //rdsia.SelectedValue = "2";
                        //rdsia.Enabled = false;
                        //hyfileexemp.Visible = true;
                        //txtexcemremarks.ReadOnly = true;
                        //FileExeemption.Visible = false;
                        //lnkexempsubmit.Enabled = false;
                        //lnkexempsubmit.Text = "Submitted";
                        //pnluploadcol.Visible = true;
                    }

                }
                else
                {
                    DataTable dt = ubal.GetNonsiaExcempbyID(hdnregid.Value);
                    if (dt.Rows.Count>0)
                    {
                        if (dt.Rows[0]["NE_COL_Status"].ToString()=="3")
                        {
                            lblremarkscol.Text = "Remarks";
                            hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_letter_Path"].ToString());
                            lblsia.Text = "Proposal for SIA Agency";
                            txtexcemremarks.Text = dt.Rows[0]["NE_COL_Remarks"].ToString();
                            rdsia.SelectedValue = "2";
                            rdsia.Enabled = false;
                            hyfileexemp.Visible = true;
                            txtexcemremarks.ReadOnly = true;
                            FileExeemption.Visible = false;
                            lnkexempsubmit.Enabled = false;
                            lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                            pnluploadcol.Visible = false;
                        }
                        else if (dt.Rows[0]["NE_COL_Status"].ToString() == "4")
                        {
                            lnknonexmsubmit.Text = "Submit";
                            lnknonexmsubmit.Enabled = true;
                            lblremarkscol.Text = "Commissioner Remarks";
                            lblsia.Text = "SIA Agency Appointment Letter";
                            hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COMM_Approval_Path"].ToString());
                            txtexcemremarks.Text = dt.Rows[0]["NE_COMM_Approval_Remarks"].ToString();
                            rdsia.SelectedValue = "2";
                            rdsia.Enabled = false;
                            hyfileexemp.Visible = true;
                            txtexcemremarks.ReadOnly = true;
                            FileExeemption.Visible = false;
                            lnkexempsubmit.Enabled = false;
                            lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                            pnluploadcol.Visible = true;
                            fileexpert.Visible = true;
                            filegramasabha.Visible = true;
                            filesiafinalreport.Visible = true;
                            hyexpert.Visible = false;
                            hygramasabha.Visible = false;
                            hysiafinalreport.Visible = false;
                        }
                        else if (dt.Rows[0]["NE_COL_Status"].ToString() == "17")
                        {
                            lnknonexmsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                            lnknonexmsubmit.Enabled = false;
                            //lnknonexmsubmit.Attributes.Add("style", "cursor:default");
                            //lnknonexmsubmit.Attributes.Add("style", "background:#79b979");
                           
                            lblremarkscol.Text = "Commissioner Remarks";
                            lblsia.Text = "SIA Agency Appointment Letter";
                            hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COMM_Approval_Path"].ToString());
                            txtexcemremarks.Text = dt.Rows[0]["NE_COMM_Approval_Remarks"].ToString();
                            rdsia.SelectedValue = "2";
                            rdsia.Enabled = false;
                            hyfileexemp.Visible = true;
                            txtexcemremarks.ReadOnly = true;
                            FileExeemption.Visible = false;
                            lnkexempsubmit.Visible = false;
                           // lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                            pnluploadcol.Visible = true;
                            fileexpert.Visible = false;
                            filegramasabha.Visible = false;
                            filesiafinalreport.Visible = false;
                            hyexpert.Visible = true;
                            hygramasabha.Visible = true;
                            hysiafinalreport.Visible = true;
                            hyexpert.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Expert_Report_Path"].ToString());
                            hysiafinalreport.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_SIA_Final_Report_Path"].ToString());
                            hygramasabha.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Gramasabha_Resolution_Path"].ToString());

                        }
                    }
                    else
                    {
                        lnkexempsubmit.Visible = true;
                        txtexcemremarks.ReadOnly = false;
                        txtexcemremarks.Text = "";
                        FileExeemption.Visible = true;
                        hyfileexemp.NavigateUrl = "";
                        hyfileexemp.Visible = false;
                        rdsia.Enabled = true;
                        lnkexempsubmit.Enabled = true;
                        pnluploadcol.Visible = false;
                        lnkexempsubmit.Text = "Submit";
                    }
                 
                }
                DataSet sds = rbal.GetSplcollectorDetails(hfcreatedby.Value, hdnregid.Value);
                if (ds.Tables[0].Rows[0]["SPL_Collector_Flag"].ToString() == "Y")
                {
                 
                    if (sds.Tables[0].Rows.Count>0)
                    {
                        rdsplcoll.SelectedValue = "Y";
                        divsplcoll.Attributes.Add("style", "display:block");
                        txtEmailID.Text = sds.Tables[0].Rows[0]["EmailID"].ToString();
                        txtgodate.Text = sds.Tables[0].Rows[0]["GO_Date"].ToString();
                        txtgonumber.Text = sds.Tables[0].Rows[0]["GO_Number"].ToString();
                        txtphonenumber.Text= sds.Tables[0].Rows[0]["Phone_No"].ToString();
                        txtsplcollname.Text= sds.Tables[0].Rows[0]["SPL_CollectorName"].ToString();
                        hysplcolgo.Visible = true;
                        hysplcolgo.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + sds.Tables[0].Rows[0]["GO_Notification_Path"].ToString());
                        filego.Visible = false;
                        rdsplcoll.Enabled = false;
                        txtEmailID.ReadOnly = true;
                        txtgodate.ReadOnly = true;
                        txtgonumber.ReadOnly = true;
                        txtphonenumber.ReadOnly = true;
                        txtsplcollname.ReadOnly = true;
                        btnsplcoll.Enabled = false;
                     
                        btnsplcoll.Text = "Appointed";
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        if (portalUser.RoleID=="SPLC")
                        {
                            lnkaddnotes.Visible = true;
                        }
                        else
                        {
                            lnkaddnotes.Visible = false;
                        }
                    }
          
                 
                }
                else
                {
                    if (sds.Tables[1].Rows.Count > 0)
                    {
                        rdsplcoll.SelectedValue = "N";
                        divsplcoll.Attributes.Add("style", "display:none");
                        txtEmailID.Text = "";
                        txtgodate.Text = "";
                        txtgonumber.Text = "";
                        txtphonenumber.Text = "";
                        txtsplcollname.Text = "";
                        hysplcolgo.Visible = false;
                        filego.Visible = true;
                        rdsplcoll.Enabled = false;
                        txtEmailID.ReadOnly = false;
                        txtgodate.ReadOnly = false;
                        txtgonumber.ReadOnly = false;
                        txtphonenumber.ReadOnly = false;
                        txtsplcollname.ReadOnly = false;
                        btnsplcoll.Enabled = true;
                        btnsplcoll.Text = "Submit";
                        lnkaddnotes.Visible = true;
                    }
                    else
                    {
                        rdsplcoll.SelectedValue = "N";
                        divsplcoll.Attributes.Add("style", "display:none");
                        txtEmailID.Text = "";
                        txtgodate.Text = "";
                        txtgonumber.Text = "";
                        txtphonenumber.Text = "";
                        txtsplcollname.Text = "";
                        hysplcolgo.Visible = false;
                        filego.Visible = true;
                        rdsplcoll.Enabled = true;
                        txtEmailID.ReadOnly = false;
                        txtgodate.ReadOnly = false;
                        txtgonumber.ReadOnly = false;
                        txtphonenumber.ReadOnly = false;
                        txtsplcollname.ReadOnly = false;
                        btnsplcoll.Enabled = true;
                        btnsplcoll.Text = "Submit";
                        lnkaddnotes.Visible = true;
                    }

             
                }
            }
        
        }
        protected void btnexempsubmit_Click(object sender, EventArgs e)

        {
            try
            {
                if (txtexcemremarks.Text != "")
                {
                    if (rdsia.SelectedValue == "1")
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        UsersBAL obj = new UsersBAL();
                        SIAExemption_Params objparams = new SIAExemption_Params();
                        objparams.ProjectId = hfcreatedby.Value;
                        objparams.ApplicationNumber = hdnregid.Value;
                        objparams.UploadLetterForSIAExemption = savefile(FileExeemption, "SIAExeemption");
                        objparams.Remarks = txtexcemremarks.Text.Trim();
                        objparams.SystemIP = GetIP();
                        objparams.CreatedBy = portalUser.UserID.ToString();
                        objparams.UpdatedBY = "";
                        objparams.UpdatedDate = "";
                        int result = obj.SaveSIAExemption(objparams);
                        if (result > 0)
                        {
            //                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
            //    title: 'Saved!',
            //    text: 'Submitted Successfully',
            //    icon: 'success'
            
            //}).then((value) => {
            //    window.location ='ColReqRpt.aspx';
            //});", true);
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                            CheckExcemptionSplcoll();
                            // Response.Redirect("LtrSIAExemption.aspx");
                            // ClearControls();

                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                            return;
                        }
                    }
                    if (rdsia.SelectedValue == "2")
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        UsersBAL obj = new UsersBAL();
                        SIANonExemption_Params objparams = new SIANonExemption_Params();
                        objparams.CreatedBy = portalUser.UserID.ToString();
                        objparams.UploadLetterForSIAExemption = savefile(FileExeemption,"SIA_Agency_Letter_to_Comm");
                        objparams.Remarks = txtexcemremarks.Text.Trim();
                        objparams.ApplicationNumber = hdnregid.Value;
                        int result = obj.UpdateSIANonExemptionCOL(objparams);
                        if (result > 0)
                        {
                            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            //    title: 'Saved!',
                            //    text: 'Forwarded to Commissioner Successfully',
                            //    icon: 'success'

                            //}).then((value) => {
                            //    window.location ='ColReqRpt.aspx';
                            //});", true);
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Forwarded to Commissioner Successfully','success');", true);
                            CheckExcemptionSplcoll();
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                            return;
                        }
                        //            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //            UsersBAL obj = new UsersBAL();
                        //            SIANonExemption_Params objparams = new SIANonExemption_Params();
                        //            objparams.ProjectId = hfcreatedby.Value;
                        //            objparams.UploadLetterForSIAExemption = savefile(FileExeemption);
                        //            objparams.Remarks = txtexcemremarks.Text.Trim();
                        //            objparams.SystemIP = GetIP();
                        //            objparams.CreatedBy = portalUser.UserID.ToString();
                        //            objparams.UpdatedBY = "";
                        //            objparams.UpdatedDate = "";
                        //            objparams.ApplicationNumber = hdnregid.Value;
                        //            int result = obj.SaveSIANonExemption(objparams);
                        //            if (result > 0)
                        //            {
                        //                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                        //    title: 'Saved!',
                        //    text: 'Submitted Successfully',
                        //    icon: 'success'

                        //}).then((value) => {
                        //    window.location ='ColReqRpt.aspx';
                        //});", true);
                        //                // ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                        //                CheckExcemptionSplcoll();
                        //                //Response.Redirect("LtrSIANonExemption.aspx");
                        //                // ClearControls();

                        //            }
                        //            else
                        //            {
                        //                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                        //                return;
                        //            }
                        //        }
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnsplcoll_Click(object sender, EventArgs e)
        {
            try
            {
                string gonumber = txtgonumber.Text;
                string godate ="";
                string gopath= savefile(filego,"SPL_Collector_GO");
                string name = txtsplcollname.Text;
                string phnno = txtphonenumber.Text;
                string email = txtEmailID.Text;
                string[] godatesplit = txtgodate.Text.Split('/');
               
                if (godatesplit != null && godatesplit.Length > 0)
                {
                    godate = godatesplit[2] + "-" + godatesplit[1] + "-" + godatesplit[0];
                }
                bool res=   rbal.UpdateSplCol(gonumber, godate, gopath, name, phnno, email, hfcreatedby.Value, hdnregid.Value, hfuserid.Value);
                if (res)
                {
                    DataSet sds = rbal.GetSplcollectorDetails(hfcreatedby.Value, hdnregid.Value);
                    Sendmail sm = new Sendmail();
                    string msg = string.Format(SMSTemplates.Appointments, "Special Collector", lblprojectName.Text, sds.Tables[0].Rows[0]["SPL_Col_UserID"].ToString(), "123456");
                    sm.SendMail(txtEmailID.Text, "Support@aptonline.in", "Reg-Appointment of Special Collector for the Project " + lblprojectName.Text, "Dear " + txtsplcollname.Text + ", </br> " + msg, "");
                    //lblRegID.Text = "Your Project ID/ Reference Number is " + result.Rows[0]["ReturnValue"].ToString() + ", Please Note this Number for Future Correspondence";

                    SendSMSService.Sendmessage(msg, txtphonenumber.Text.Trim());
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //            title: 'Saved!',
                    //            text: 'Submitted Successfully',
                    //            icon: 'success'

                    //        }).then((value) => {
                    //            window.location ='ColReqRpt.aspx';
                    //        });", true);
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                    CheckExcemptionSplcoll();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Failed to Appoint Spl.Collector','error');", true);
                }
            }
            catch (Exception ex)
            {
                
              
            }
        }

        protected void btnnonexesubmit_Click(object sender, EventArgs e)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                UsersBAL obj = new UsersBAL();
                SIAExemption_Params objparams = new SIAExemption_Params();
                objparams.ProjectId = hfcreatedby.Value;
                objparams.ApplicationNumber = hdnregid.Value;
                objparams.Status = "17";
                objparams.SystemIP= GetIP();
                objparams.Remarks = "";
                objparams.CreatedBy = portalUser.UserID.ToString();
                objparams.UpdatedBY = portalUser.UserID.ToString();
                objparams.Gramasabharesolution = savefile(filegramasabha, "Gramasabharesolution");
                objparams.Expertcommitteereport = savefile(fileexpert, "Expert_Committee_Report");
                objparams.SIAFinalreport = savefile(filesiafinalreport, "Sia_Final_Report");
                int result=  obj.UpdateSIANonExemptionFinalApprovalCOL(objparams);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                title: 'Saved!',
                                text: 'Submitted Successfully',
                                icon: 'success'

                            }).then((value) => {
                                window.location ='ColReqRpt.aspx';
                            });", true);
                   
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                    return;
                }

            }
            catch (Exception ex)
            {

                throw;
            }
        }
    }
}