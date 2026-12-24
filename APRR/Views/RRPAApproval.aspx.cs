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

namespace APRR.Views
{
    public partial class RRPAApproval : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        RequestsBAL rbal = new RequestsBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                string ProjectID = "", DistID = "";
                string RegistrationID = "", PNID = "";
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
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID.ToString();
                            BindProjects();
                        }
                    }

                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        public void BindProjects()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlProjectName.Items.Clear();

            dtDist = objbal.GetProjectIDPR(hfuserid.Value);
            if (dtDist.Rows.Count > 0)
            {
                ddlProjectName.DataSource = dtDist;
                ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlProjectName.DataValueField = "ProjectID";
                ddlProjectName.DataBind();
            }
            ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

        }

        public void BindRequesition()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlappno.Items.Clear();
                ddlpns.Items.Clear();
                dtDist = objbal.Get_Requisiton_RequestsPR(ddlProjectName.SelectedValue.ToString(), hfuserid.Value);
                if (dtDist.Rows.Count > 0)
                {
                    ddlappno.DataSource = dtDist;
                    ddlappno.DataTextField = "RequisitionNo"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                    ddlappno.DataValueField = "RequisitionNo";
                    ddlappno.DataBind();
                }
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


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
                    DataSet ads = ub.GET_PNNO_PR(ddlappno.SelectedValue.ToString(),ddlProjectName.SelectedValue.ToString(),hfuserid.Value);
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
        //public void BindRemarks(DataTable dt)
        //{

        //string dynamictag = string.Empty;
        //if (dt.Rows[0]["PA_Status"].ToString() == "3")
        //{

        //    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Rows[0]["RRO_Remarks"].ToString() + "</p>" +
        //                                              "<p class='m-0'><b>Date:</b> " + dt.Rows[0]["RRO_Date"].ToString() + "</p>" +
        //                                          "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + "" + "</p>" +
        //                                                  "<p class='m-0'>(" + "" + ")</p> <img src='../Images/digitally-signed.png' />" +
        //                                              "</div> </div> </div> </div> <hr />";
        //    liremarks.Text = dynamictag;
        //}
        //else if (dt.Rows[0]["PA_Status"].ToString() == "5")
        //{
        //    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Rows[0]["RRO_Remarks"].ToString() + "</p>" +
        //                                            "<p class='m-0'><b>Date:</b> " + dt.Rows[0]["RRO_Date"].ToString() + "</p>" +
        //                                        "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + "" + "</p>" +
        //                                                "<p class='m-0'>(" + "" + ")</p> <img src='../Images/digitally-signed.png' />" +
        //                                            "</div> </div> </div> </div> <hr />";
        //    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Rows[0]["PA_Forward_Remarks"].ToString() + "</p>" +
        //                                           "<p class='m-0'><b>Date:</b> " + dt.Rows[0]["PA_Forward_Date"].ToString() + "</p>" +
        //                                       "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + "" + "</p>" +
        //                                               "<p class='m-0'>(" + "" + ")</p> <img src='../Images/digitally-signed.png' />" +
        //                                           "</div> </div> </div> </div> <hr />";
        //    liremarks.Text = dynamictag;
        //}
        //}
        public void Bindremarks()
        {
            DataSet dt = objbal.GetRemarks(ddlProjectName.SelectedValue.ToString(), ddlappno.SelectedValue.ToString(), ddlpns.SelectedValue.ToString());
            if (dt.Tables[0].Rows.Count > 0)
            {
                string dynamictag = string.Empty;
                dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[0]["Remarks"].ToString() + "</p>" +
                                                          "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[0]["Status_Date"].ToString() + "</p>" +
                                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dt.Tables[0].Rows[0]["Name"].ToString() + "</p>" +
                                                              "<p class='m-0'>(" + dt.Tables[0].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                          "</div> </div> </div> </div> <hr />";
                if (dt.Tables[0].Rows[4]["Remarks"].ToString() != "" && dt.Tables[0].Rows[4]["Status_Flag"].ToString() == "8")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[4]["Remarks"].ToString() + "</p>" +
                                                       "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[4]["Status_Date"].ToString() + "</p>" +
                                                   "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dt.Tables[0].Rows[4]["Name"].ToString() + "</p>" +
                                                           "<p class='m-0'>(" + dt.Tables[0].Rows[4]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                       "</div> </div> </div> </div> <hr />";
                }
                else if (dt.Tables[0].Rows[2]["Remarks"].ToString() != "" && dt.Tables[0].Rows[2]["Status_Flag"].ToString()=="4")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[2]["Remarks"].ToString() + "</p>" +
                                                        "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[2]["Status_Date"].ToString() + "</p>" +
                                                    "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dt.Tables[0].Rows[2]["Name"].ToString() + "</p>" +
                                                            "<p class='m-0'>(" + dt.Tables[0].Rows[2]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                        "</div> </div> </div> </div> <hr />";
                }
                else
                {
                    if (dt.Tables[0].Rows[1]["Remarks"].ToString()!="")
                    {
                        dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[1]["Remarks"].ToString() + "</p>" +
                                                      "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[1]["Status_Date"].ToString() + "</p>" +
                                                  "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dt.Tables[0].Rows[1]["Name"].ToString() + "</p>" +
                                                          "<p class='m-0'>(" + dt.Tables[0].Rows[1]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                      "</div> </div> </div> </div> <hr />";
                    }
                   
                }
                liremarks.Text = dynamictag;
            }
        }
        public void BindUploads()
        {
            Appendix1Bal abal = new Appendix1Bal();
            DataSet dt = objbal.GetSchemePR(ddlProjectName.SelectedValue.ToString(), ddlappno.SelectedValue.ToString(), ddlpns.SelectedValue.ToString());
            if (dt.Tables[0].Rows.Count > 0)
            {
                Bindremarks();
                hdnstatus.Value = dt.Tables[0].Rows[0]["PA_Status"].ToString();
                if (dt.Tables[0].Rows[0]["PA_Status"].ToString() == "5" || dt.Tables[0].Rows[0]["PA_Status"].ToString()=="4")
                {
                    hy_rr_scheme.Visible = true;
                    file_rr_scheme.Visible = false;
                    hy_gram_Resolution.Visible = true;
                    file_gramsabha_Resolution.Visible = false;
                    hy_rr_scheme.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Draft_RR_Scheme_Path"].ToString());
                    hy_gram_Resolution.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Gramasabha_Resolution_Path"].ToString());
                    hyScheme_Tables.Visible = true;
                    hyScheme_Tables.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Scheme_tables"].ToString());
                    hyScheme_Proforma.Visible = true;
                    hyScheme_Proforma.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Scheme_Proforma"].ToString());
                    hyAnnexure_I.Visible = true;
                    hyAnnexure_I.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_1"].ToString());
                    hyAnnexure_II.Visible = true;
                    hyAnnexure_II.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_2"].ToString());
                    hyAnnexure_III.Visible = true;
                    hyAnnexure_III.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_3"].ToString());
                    hyAnnexure_IV.Visible = true;
                    hyAnnexure_IV.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_4"].ToString());
                    hyAnnexure_V.Visible = true;
                    hyAnnexure_V.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_5"].ToString());
                    hyAnnexure_VI.Visible = true;
                    hyAnnexure_VI.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_6"].ToString());
                    hyAnnexure_VII.Visible = true;
                    hyAnnexure_VII.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_7"].ToString());

                    pnlupload.Visible = true;
                    pnlsign.Visible = true;

                    pnlremarks.Visible = true;
                    lnkaddnotes.Visible = false;
                    lnkviewpdf.Visible = true;
                    txtremarks.Visible = false;
                    lblflowstatus.Text = dt.Tables[0].Rows[0]["PA_Status_Name"].ToString();
                    lblflowstatus.Visible = true;
                    pnlcontent.Visible = true;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                }

                else if (dt.Tables[0].Rows[0]["PA_Status"].ToString() == "3")
                {
                    hyScheme_Tables.Visible = true;
                    hyScheme_Tables.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Scheme_tables"].ToString());
                    hyScheme_Proforma.Visible = true;
                    hyScheme_Proforma.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Scheme_Proforma"].ToString());
                    hyAnnexure_I.Visible = true;
                    hyAnnexure_I.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_1"].ToString());
                    hyAnnexure_II.Visible = true;
                    hyAnnexure_II.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_2"].ToString());
                    hyAnnexure_III.Visible = true;
                    hyAnnexure_III.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_3"].ToString());
                    hyAnnexure_IV.Visible = true;
                    hyAnnexure_IV.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_4"].ToString());
                    hyAnnexure_V.Visible = true;
                    hyAnnexure_V.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_5"].ToString());
                    hyAnnexure_VI.Visible = true;
                    hyAnnexure_VI.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_6"].ToString());
                    hyAnnexure_VII.Visible = true;
                    hyAnnexure_VII.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_7"].ToString());

                    pnlupload.Visible = true;
                    pnlsign.Visible = true;
                    pnlremarks.Visible = true;

                    lnkaddnotes.Visible = true;
                    lnkviewpdf.Visible = true;
                    txtremarks.Visible = false;
                
                    lblflowstatus.Visible = false;
                    pnlcontent.Visible = true;
                }
            }
            
            //if (dt.Tables[0].Rows.Count > 0)
            //{

            //    string dynamictag = string.Empty;
            //    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[0]["Remarks"].ToString() + "</p>" +
            //                                              "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[0]["CreatedDate"].ToString() + "</p>" +
            //                                          "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + hfname.Value + "</p>" +
            //                                                  "<p class='m-0'>(" + hfdesignation.Value + ")</p> <img src='../Images/digitally-signed.png' />" +
            //                                              "</div> </div> </div> </div> <hr />";
            //    liremarks.Text = dynamictag;
              
            //    hyScheme_Tables.Visible = true;
            //    hyScheme_Tables.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Scheme_tables"].ToString());
            //    hyScheme_Proforma.Visible = true;
            //    hyScheme_Proforma.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Scheme_Proforma"].ToString());
            //    hyAnnexure_I.Visible = true;
            //    hyAnnexure_I.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_1"].ToString());
            //    hyAnnexure_II.Visible = true;
            //    hyAnnexure_II.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_2"].ToString());
            //    hyAnnexure_III.Visible = true;
            //    hyAnnexure_III.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_3"].ToString());
            //    hyAnnexure_IV.Visible = true;
            //    hyAnnexure_IV.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_4"].ToString());
            //    hyAnnexure_V.Visible = true;
            //    hyAnnexure_V.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_5"].ToString());
            //    hyAnnexure_VI.Visible = true;
            //    hyAnnexure_VI.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_6"].ToString());
            //    hyAnnexure_VII.Visible = true;
            //    hyAnnexure_VII.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Annexure_7"].ToString());

            //    pnlupload.Visible = true;
            //    pnlsign.Visible = true;

            //    pnlremarks.Visible = true;
            //    lnkaddnotes.Visible = false;
            //    lnkviewpdf.Visible = true;
            //    txtremarks.Visible = false;
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
            //}
            //else
            //{


              
            //    hyScheme_Tables.Visible = false;
            //    hyScheme_Proforma.Visible = false;
            //    hyAnnexure_I.Visible = false;
            //    hyAnnexure_II.Visible = false;
            //    hyAnnexure_III.Visible = false;
            //    hyAnnexure_IV.Visible = false;
            //    hyAnnexure_V.Visible = false;
            //    hyAnnexure_VI.Visible = false;
            //    hyAnnexure_VII.Visible = false;
            //    pnlupload.Visible = true;
            //    pnlsign.Visible = false;
            //    pnlremarks.Visible = true;

            //    lnkaddnotes.Visible = true;
            //    lnkviewpdf.Visible = false;
            //    txtremarks.Visible = true;
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
            //}

        }


        public string savefile(FileUpload file, string filety)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRSchemaDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + ddlappno.SelectedValue.ToString() + "\\" + ddlpns.SelectedValue.ToString() + "\\";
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


                pathsave = path + "\\" + filety + "_" + ret + dt + ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }

        public void clear()
        {
            ddlProjectName.ClearSelection();
            ddlappno.Items.Clear();
            ddlpns.Items.Clear();
            file_gramsabha_Resolution.Dispose();
            file_rr_scheme.Dispose();
            txtremarks.Text = "";
            pnlupload.Visible = false;
            pnlsign.Visible = false;
            pnlremarks.Visible = false;

        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {

            Updatestatus("5");
        }
        public void Updatestatus(string Status)
        {
            RequestsBAL rbal = new RequestsBAL();
            try
            {
                SchemaDocs sd = new SchemaDocs();
                sd.DraftRR_Scheme = savefile(file_rr_scheme, "Draft_RR_Scheme");
                sd.Gramsabharesolution = savefile(file_gramsabha_Resolution, "Gramsabha_Resolution");

                sd.Status = Status;
                sd.Remarks = txtremarks.Text;
                sd.Created_by = hfuserid.Value;
                sd.ProjectID = ddlProjectName.SelectedValue.ToString();
                sd.RequisitionNo = ddlappno.SelectedValue.ToString();
                sd.PNID = ddlpns.SelectedValue.ToString();
                bool res = objbal.UpdateSchemePR(sd);
                if (res)
                {
                    if (Status=="5")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to Collector Successfully','success');", true);
                        clear();
                    }
                    if (Status == "4")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to RRO Successfully','success');", true);
                        clear();
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Request Failed to Process','error');", true);
                    clear();
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        protected void lnkback_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindRequesition();
                pnlupload.Visible = false;
                pnlsign.Visible = false;
                pnlremarks.Visible = false;
                pnlcontent.Visible = false;
            }

        }

        protected void ddlappno_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlappno.SelectedValue.ToString() != "00")
            {
                BindPNs();
                pnlupload.Visible = false;
                pnlsign.Visible = false;
                pnlremarks.Visible = false;
                pnlcontent.Visible = false;
            }
        }

        protected void ddlpns_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlappno.SelectedValue != "00" && ddlpns.SelectedValue.ToString() != "00")
            {
                BindUploads();

            }
        }

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;
            //  ipdf.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
           
              
                if (hdnstatus.Value == "3")
                {
                txtremarks.Visible = true;
                pnlsign.Visible = false;
                //ipdf.Visible = false;
                txtremarks.Focus();
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                }
            
        }

        protected void btnreturntorro_Click(object sender, EventArgs e)
        {
            Updatestatus("4");
        }
    }
}