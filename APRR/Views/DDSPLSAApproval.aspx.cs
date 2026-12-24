using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class DDSPLSAApproval : System.Web.UI.Page
    {
        Appendix1Bal objbal = new Appendix1Bal();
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
                        string RegistrationID = "", PNID = "";
                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID.ToString();

                            BindProjects(DistID);
                            #region Dropdownbinding
                            if (Request.QueryString["?enc"] != null)
                            {
                                string Createdbyid = "";
                                string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                                string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                                string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                                ProjectID = QueryStringparameters[0].Split('=')[1];
                                RegistrationID = QueryStringparameters[1].Split('=')[1];
                                PNID = QueryStringparameters[2].Split('=')[1];
                                ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                                BindRequesition(ddlProjectName.SelectedValue.Trim());
                                ddlappno.Items.FindByValue(RegistrationID).Selected = true;
                                BindPNs();
                                ddlpns.Items.FindByValue(PNID).Selected = true;
                                BindGrid();
                            }
                            #endregion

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
        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindRequesition(ddlProjectName.SelectedValue.Trim());
                pnlgrid.Visible = false;
                pnlremarks.Visible = false;
            }

        }
        protected void ddlapp_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlappno.SelectedValue.ToString() != "00")
            {
                BindPNs();
                pnlgrid.Visible = false;
                pnlremarks.Visible = false;
            }
            // BindGrid();
        }
        protected void ddlpns_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlappno.SelectedValue.ToString() != "00" && ddlpns.SelectedValue.ToString() != "00")
            {
                BindGrid();
            }
        }

        public void BindProjects(string did)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                UsersBAL objbal = new UsersBAL();
                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectIDSPLCDD_SAApprovel(did, portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

            }
            catch (Exception)
            {

                throw;
            }
        }
        
        public void BindRequesition(string ProjectID)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlappno.Items.Clear();

                dtDist = objbal.SPLC_SA_Get_DD_Requisiton_Requests_By_ProjectID(ProjectID, portalUser.District_ID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlappno.DataSource = dtDist;
                    ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                    ddlappno.DataValueField = "Registration_ID";
                    ddlappno.DataBind();
                }
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindPNs()
        {
            try
            {
                if (ddlappno.SelectedValue.ToString() != "00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL ub = new UsersBAL();
                    DataSet ads = ub.SPLC_SA_GET_DD_Draft_COL_PNNO(ddlappno.SelectedValue.ToString());
                    ddlpns.Items.Clear();
                    if (ads.Tables[0].Rows.Count > 0)
                    {
                        ddlpns.DataSource = ads.Tables[0];
                        ddlpns.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlpns.DataValueField = "PNID";
                        ddlpns.DataBind();
                    }
                    ddlpns.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindGrid()
        {
            try
            {
                if (ddlappno.SelectedValue.ToString() != "00")
                {
                    UsersBAL objbal = new UsersBAL();


                    txtremarks.Text = "";
                    DataSet dt = objbal.SPLC_SA_GetDDCOLNew(ddlappno.SelectedValue.ToString(), ddlpns.SelectedValue.ToString());
                    if (dt.Tables[0].Rows.Count > 0)
                    {

                        gvPNLAO.DataSource = dt.Tables[0];
                        gvPNLAO.DataBind();
                        pnlgrid.Visible = true;
                        pnlupload.Visible = false;
                        pnlremarks.Visible = false;
                    }
                    else
                    {
                        gvPNLAO.DataSource = dt.Tables[0];
                        gvPNLAO.DataBind();
                        pnlgrid.Visible = true;
                        pnlupload.Visible = false;
                        pnlremarks.Visible = false;

                    }

                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        public void Clear()
        {
            txtremarks.Text = "";
            ddlappno.Items.Clear();
            ddlpns.Items.Clear();
            ddlappno.ClearSelection();
            ddlProjectName.ClearSelection();
            ddlpns.ClearSelection();
            pnlgrid.Visible = false;
            pnlremarks.Visible = false;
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
                HiddenField hdnpathtelugu = (HiddenField)e.Row.FindControl("hdnpathtelugu");
                HiddenField hdnddpathtelugu = (HiddenField)e.Row.FindControl("hdnddpathtelugu");
                if (hdnddpathtelugu.Value != "")
                {
                    HyperLink hypnlinktelugu = (HyperLink)e.Row.FindControl("hyddlinktelugu");
                    hypnlinktelugu.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnddpathtelugu.Value);
                }
                if (hdnpathtelugu.Value != "")
                {
                    HyperLink hypnlinktelugu = (HyperLink)e.Row.FindControl("hypnlinktelugu");
                    hypnlinktelugu.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnpathtelugu.Value);
                }
                if (Recivedstatus.Value != "")
                {
                    HyperLink hypnlink = (HyperLink)e.Row.FindControl("hypnlink");
                    hypnlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Recivedstatus.Value); ;
                }

                HiddenField hdnddpath = (HiddenField)e.Row.FindControl("hdnddpath");
                if (hdnddpath.Value != "")
                {
                    HyperLink hyddlink = (HyperLink)e.Row.FindControl("hyddlink");
                    hyddlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnddpath.Value); ;
                }
                HiddenField hdnflag = (HiddenField)e.Row.FindControl("hdnflag");
                if (hdnflag.Value == "1")
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    lb.Text = "Proceed";
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "Opened";

                }
                else if (hdnflag.Value == "13")
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    lb.Text = "Proceed";
                }
                else
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");

                    lb.Text = "View Notes";
                }
            }
        }

        protected void gvPNLAO_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                UsersBAL bal = new UsersBAL();
                if (e.CommandName == "ViewDD")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string ddid = e.CommandArgument.ToString();
                    DataSet ds = bal.SPLC_SA_GetCOLNewByDD(ddid);
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        hdnpdfsigndata.Value = "";
                        hdnsignedData.Value = "";

                        pnlremarks.Visible = true;
                        hfddid.Value = ddid;
                        hdnregid.Value = ddlappno.SelectedValue.ToString();
                        hdnstatus.Value = ds.Tables[0].Rows[0]["status_ID"].ToString();
                        hdnflow.Value = ds.Tables[0].Rows[0]["SPLC_FLOW_FLAG"].ToString();
                        hdnfilepath.Value = ds.Tables[0].Rows[0]["DD_FilePath"].ToString();

                        if (ds.Tables[0].Rows[0]["Notice152_Filepath"].ToString() != "")
                        {
                            hynotice.Visible = true;
                            hynotice.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Notice152_Filepath"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["Remarks152_Filepath"].ToString() != "")
                        {
                            hyremarks.Visible = true;
                            hyremarks.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Remarks152_Filepath"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["Decision152_Filepath"].ToString() != "")
                        {
                            hydecision.Visible = true;
                            hydecision.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Decision152_Filepath"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["Subdivision_Rescored_Filepath"].ToString() != "")
                        {
                            hysubdivision.Visible = true;
                            hysubdivision.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Subdivision_Rescored_Filepath"].ToString());
                        }
                        if (ds.Tables[0].Rows[0]["Other_Filepath"].ToString() != "")
                        {
                            hyother.Visible = true;
                            hyother.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Other_Filepath"].ToString());
                        }
                        else
                        {
                            hyother.Visible = false;
                        }
                        if (ds.Tables[0].Rows[0]["Otherfile_name"].ToString() != "")
                        {

                            lblother.Visible = true;
                            lblother.Text = ds.Tables[0].Rows[0]["Otherfile_name"].ToString();
                        }
                        else
                        {
                            lblother.Visible = false;
                        }
                        pnlupload.Visible = true;


                        //ipdf.Attributes["src"] = null;
                        //if (ds.Tables[0].Rows[0]["COL_DD_Approval_FilePath"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_DD_Approval_FilePath"].ToString());
                        //}
                        //else if (ds.Tables[0].Rows[0]["JC_DD_Return_FilePath"].ToString() != "")
                        //{

                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["JC_DD_Return_FilePath"].ToString());
                        //}
                        //else if (ds.Tables[0].Rows[0]["Col_DD_FilePath"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["Col_DD_FilePath"].ToString());
                        //}
                        //else if (ds.Tables[0].Rows[0]["LAO_DD_Draft_Path"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["LAO_DD_Draft_Path"].ToString());
                        //}
                        if (ds.Tables[0].Rows[0]["SPLC_FLOW_FLAG"].ToString() == "F")
                        {
                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "1")
                            {
                                lnkaddnotes.Visible = true;
                                txtremarks.Visible = true;
                                pnlsign.Visible = false;
                                //ddlforwardto.Enabled = true;

                                // rbal.UpdateCOLApproverejectstatus("2", tid, "", "", "", "");

                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                            }
                            else
                            {
                                lnkaddnotes.Visible = false;
                                txtremarks.Visible = false;

                                pnlsign.Visible = true;
                                //hlviewnotes.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Col_FilePath"].ToString());


                                //ddlforwardto.SelectedValue= ds.Tables[0].Rows[0]["COL_Forwarded"].ToString();
                                //ddlforwardto.Enabled = false;


                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                            }
                        }

                        if (ds.Tables[0].Rows[0]["SPLC_FLOW_FLAG"].ToString() == "R")
                        {

                            if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "13")
                            {
                                txtremarks.Visible = true;
                                lnkaddnotes.Visible = true;
                                txtremarks.Focus();
                                pnlsign.Visible = false;
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);


                            }
                            else
                            {
                                // ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_PN_Approval_FilePath"].ToString());
                                lnkaddnotes.Visible = false;
                                txtremarks.Visible = false;
                                pnlsign.Visible = true;


                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);
                            }

                        }
                        Bindremarks(ddlappno.SelectedValue.ToString(), ddlpns.SelectedValue.ToString(), ddid);

                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void btnreject_Click(object sender, EventArgs e)
        {

            Updatestatus(ddlappno.SelectedValue.ToString(), "11", txtremarks.Text, "");
        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            Updatestatus(ddlappno.SelectedValue.ToString(), "12", txtremarks.Text, "1");

        }
        public void Updatestatus(string regid, string status, string remarks, string fstatus)
        {
            UsersBAL ubal = new UsersBAL();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string newfile = "", jcpath = "";
            string user = hfuserid.Value;
            string path = "";

            bool res = ubal.UpdateSPLCSAApproverejectDDstatus(status, regid, remarks, user, fstatus, path, hfddid.Value);
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, ddlProjectName.SelectedValue.ToString(), ddlappno.SelectedValue.ToString(), ddlpns.SelectedValue.ToString(), hfddid.Value, txtremarks.Text, hdnsignedData.Value, user);

            if (res)
            {
                if (status == "12")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','DD Forwarded to  Inspector of Surveyor Successfully','success');", true);

                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                    Clear();
                }
                if (status == "11")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','DD Submitted to Special Deputy Tahsildar Successfully','success');", true);
                    //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");

                    Clear();
                }



            }

            //if (hdnflow.Value == "F")
            //{
            //    path = GenerateNotes();
            //}
            //if (hdnflow.Value == "R")
            //{
            //    newfile = ddlappno.SelectedValue.ToString() + "_" + ddlpns.SelectedValue.ToString()+"_"+hfddid.Value + "_" + dt + "_COLDDReturnNotes.pdf";
            //    path = hdnfilepath.Value;
            //    string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //    path = AddDataToNewPageReturn(path, n);
            //}



            //if (File.Exists(path))
            //{




            //}



        }

    

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnflow.Value == "F")
            {
                txtremarks.Visible = true;

                pnlsign.Visible = false;
                txtremarks.Focus();
                if (hdnstatus.Value == "1")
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
                if (hdnstatus.Value == "13")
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
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

        }
        protected void lnkback_Click(object sender, EventArgs e)
        {
            Clear();
        }

        public void Bindremarks(string regid, string PNID, string ddid)
        {
            UsersBAL rbal = new UsersBAL();
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = ddlProjectName.SelectedValue.ToString();
            DataSet ds = rbal.GetRequisionSignDD(regid, DistId, PNID, ddid);
            if (hdnstatus.Value == "13" || hdnstatus.Value == "11")
            {

                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString() == "SPLSA-Return")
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

            }
            else if (hdnstatus.Value == "1" || hdnstatus.Value == "12")
            {


                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Remarks"].ToString() != "")
                    {
                        if (dr["Role"].ToString() == "SPLSA")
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


            }

            liremarks.Text = dynamictag;

        }
    }
}