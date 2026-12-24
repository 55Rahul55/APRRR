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
    public partial class RRCRRApproval : System.Web.UI.Page
    {
        SchemeAprrovalBAL aprrovalBAL = new SchemeAprrovalBAL();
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
                            Binddistricts();
                        }
                    }

                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        public void Binddistricts()
        {
            DataTable dtDistricts = new DataTable();
            try
            {

                dtDistricts = aprrovalBAL.Get_DistrictMaster();
                if (dtDistricts.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDistricts;
                    ddlDistrict.DataTextField = "DistName";
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("---Select---", "00"));


            }
            catch (Exception ex)
            {
                // throw ex;
                ex.Message.ToString();


            }

        }

        public void Bindmandals()
        {
            DataTable dtMandals = new DataTable();
            try
            {

                dtMandals = aprrovalBAL.Get_MandalMaster(ddlDistrict.SelectedValue.ToString());
                ddlMandal.Items.Clear();
                if (dtMandals.Rows.Count > 0)
                {
                    ddlMandal.DataSource = dtMandals;
                    ddlMandal.DataTextField = "MandalName";
                    ddlMandal.DataValueField = "MandalID";
                    ddlMandal.DataBind();
                }
                ddlMandal.Items.Insert(0, new ListItem("---Select---", "00"));


            }
            catch (Exception ex)
            {
                throw ex;


            }

        }
        public void Bindvillages()
        {
            DataTable dtvillages = new DataTable();
            try
            {

                dtvillages = aprrovalBAL.Get_VillageMaster(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString());
                ddlVillage.Items.Clear();
                if (dtvillages.Rows.Count > 0)
                {

                    ddlVillage.DataSource = dtvillages;
                    ddlVillage.DataTextField = "VillageName";
                    ddlVillage.DataValueField = "VillageID";
                    ddlVillage.DataBind();
                }
                ddlVillage.Items.Insert(0, new ListItem("---Select---", "00"));


            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
        public void BindHabitations()
        {
            DataTable dtvillages = new DataTable();
            try
            {

                dtvillages = aprrovalBAL.Get_HabitationMaster(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString());
                ddlHabitation.Items.Clear();
                if (dtvillages.Rows.Count > 0)
                {

                    ddlHabitation.DataSource = dtvillages;
                    ddlHabitation.DataTextField = "HABITATION_NAME";
                    ddlHabitation.DataValueField = "HABITATION_ID";
                    ddlHabitation.DataBind();
                }
                ddlHabitation.Items.Insert(0, new ListItem("---Select---", "00"));

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
        //public void BindProjects()
        //{
        //    UsersBAL objbal = new UsersBAL();
        //    DataTable dtDist = new DataTable();
        //    ddlProjectName.Items.Clear();

        //    dtDist = objbal.GetProjectIDCRR("");
        //    if (dtDist.Rows.Count > 0)
        //    {
        //        ddlProjectName.DataSource = dtDist;
        //        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
        //        ddlProjectName.DataValueField = "ProjectID";
        //        ddlProjectName.DataBind();
        //    }
        //    ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

        //}

        //public void BindRequesition()
        //{
        //    try
        //    {
        //        UsersBAL objbal = new UsersBAL();
        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //        DataTable dtDist = new DataTable();
        //        ddlappno.Items.Clear();
        //        ddlpns.Items.Clear();
        //        dtDist = objbal.Get_Requisiton_RequestsCRR(ddlProjectName.SelectedValue.ToString());
        //        if (dtDist.Rows.Count > 0)
        //        {
        //            ddlappno.DataSource = dtDist;
        //            ddlappno.DataTextField = "RequisitionNo"; //ProjectID,UPPER(Project_Name) AS Project_Name  
        //            ddlappno.DataValueField = "RequisitionNo";
        //            ddlappno.DataBind();
        //        }
        //        ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        //public void BindPNs()
        //{
        //    try
        //    {
        //        if (ddlappno.SelectedValue.ToString() != "00")
        //        {
        //            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //            UsersBAL ub = new UsersBAL();
        //            DataSet ads = ub.GET_PNNO_CRR(ddlappno.SelectedValue.ToString(), ddlProjectName.SelectedValue.ToString());
        //            ddlpns.Items.Clear();
        //            if (ads.Tables[0].Rows.Count > 0)
        //            {
        //                ddlpns.DataSource = ads.Tables[0];
        //                ddlpns.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
        //                ddlpns.DataValueField = "PNID";
        //                ddlpns.DataBind();
        //            }
        //            ddlpns.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

        //        }

        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        public void Bindremarks()
        {
            DataSet dt = objbal.GetRemarks_Comm_Jd_Supt(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlHabitation.SelectedValue.ToString());
            if (dt.Tables[0].Rows.Count > 0)
            {
                string dynamictag = string.Empty;
                //dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[0]["Remarks"].ToString() + "</p>" +
                //                                          "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[0]["Status_Date"].ToString() + "</p>" +
                //                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + "" + "</p>" +
                //                                              "<p class='m-0'>(" + "" + ")</p> <img src='../Images/digitally-signed.png' />" +
                //                                          "</div> </div> </div> </div> <hr />";
                //dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[1]["Remarks"].ToString() + "</p>" +
                //                                         "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[1]["Status_Date"].ToString() + "</p>" +
                //                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + "" + "</p>" +
                //                                             "<p class='m-0'>(" + "" + ")</p> <img src='../Images/digitally-signed.png' />" +
                //                                         "</div> </div> </div> </div> <hr />";
                //dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[3]["Remarks"].ToString() + "</p>" +
                //                                        "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[3]["Status_Date"].ToString() + "</p>" +
                //                                    "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + "" + "</p>" +
                //                                            "<p class='m-0'>(" + "" + ")</p> <img src='../Images/digitally-signed.png' />" +
                //                                        "</div> </div> </div> </div> <hr />";
                if (hdnstatus.Value=="11" || hdnstatus.Value=="13")
                {
                    foreach (DataRow dr in dt.Tables[0].Rows)
                    {
                        if (dr["Remarks"].ToString() != "")
                        {
                            if (dr["Role"].ToString().ToLower() == "comm")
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
                else if (hdnstatus.Value == "14" || hdnstatus.Value == "22")
                {
                    foreach (DataRow dr in dt.Tables[0].Rows)
                    {
                        if (dr["Remarks"].ToString() != "")
                        {
                            if (dr["Role"].ToString().ToLower() == "comm_approval")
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
      
        public void BindUploads()
        {
            Appendix1Bal abal = new Appendix1Bal();
            DataSet dt = objbal.GetSchemePR_comm_jd_supt(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlHabitation.SelectedValue.ToString());
            if (dt.Tables[0].Rows.Count > 0)
            {
                // BindRemarks(dt.Tables[0]);
                hdnstatus.Value = dt.Tables[0].Rows[0]["COMM_Status"].ToString();
                if (dt.Tables[0].Rows[0]["COMM_Status"].ToString() == "13" || dt.Tables[0].Rows[0]["COMM_Status"].ToString() == "22")
                {
                    hy_rr_scheme.Visible = true;

                    hy_gram_Resolution.Visible = true;

                    hy_rr_scheme.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Draft_RR_Scheme_Path"].ToString());
                    hy_gram_Resolution.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Gramasabha_Resolution_Path"].ToString());

                    pnlupload.Visible = true;
                    pnlsign.Visible = true;

                    pnlremarks.Visible = true;
                    lnkaddnotes.Visible = false;
                    lnkviewpdf.Visible = true;
                    txtremarks.Visible = false;
                    lblflowstatus.Text = dt.Tables[0].Rows[0]["COMM_Status_Name"].ToString();
                    lblflowstatus.Visible = true;
                    pnlcontent.Visible = true;
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                }
                else if (dt.Tables[0].Rows[0]["COMM_Status"].ToString() == "14" || dt.Tables[0].Rows[0]["COMM_Status"].ToString() == "11")
                {
                    hy_rr_scheme.Visible = true;

                    hy_gram_Resolution.Visible = true;

                    hy_rr_scheme.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Draft_RR_Scheme_Path"].ToString());
                    hy_gram_Resolution.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Tables[0].Rows[0]["Gramasabha_Resolution_Path"].ToString());

                    pnlupload.Visible = true;
                    pnlsign.Visible = true;
                    pnlremarks.Visible = true;

                    lnkaddnotes.Visible = true;
                    lnkviewpdf.Visible = true;
                    txtremarks.Visible = false;
                 
                    lblflowstatus.Visible = false;
                    pnlcontent.Visible = true;
                   // ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                }
                Bindremarks();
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


      
        public void clear()
        {
            ddlDistrict.ClearSelection();
            ddlMandal.Items.Clear();
            ddlVillage.Items.Clear();
            ddlHabitation.Items.Clear();
            pnlcontent.Visible = false;
            txtremarks.Text = "";
            pnlupload.Visible = false;
            pnlsign.Visible = false;
            pnlremarks.Visible = false;

        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {

            Updatestatus("13");
        }
        public void Updatestatus(string Status)
        {
            RequestsBAL rbal = new RequestsBAL();
            try
            {
                SchemaDocs sd = new SchemaDocs();

                sd.Status = Status;
                sd.Remarks = txtremarks.Text;
                sd.Created_by = hfuserid.Value;
                sd.DistID = ddlDistrict.SelectedValue.ToString();
                sd.MandalID = ddlMandal.SelectedValue.ToString();
                sd.VillageID = ddlVillage.SelectedValue.ToString();
                sd.Habitation = ddlHabitation.SelectedValue.ToString();
                bool res = objbal.UpdateSchemeCRR(sd);
                if (res)
                {
                    if (Status == "13")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Forwarded to JD Successfully','success');", true);
                        clear();
                    }
                    if (Status == "22")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Approved Successfully','success');", true);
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

    
       
        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;
            //  ipdf.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnstatus.Value == "14" || hdnstatus.Value=="11")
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
            Updatestatus("8");
        }

        protected void btnapprove_Click(object sender, EventArgs e)
        {
            Updatestatus("22");
        }

        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue.ToString() != "00")
            {
                Bindmandals();
            }
            else
            {
                txtremarks.Text = "";
                pnlupload.Visible = false;
                pnlsign.Visible = false;
                pnlremarks.Visible = false;
                pnlcontent.Visible = false;
            }
        }
        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue.ToString() != "00" && ddlMandal.SelectedValue.ToString() != "00")
            {
                Bindvillages();
            }
            else
            {
                ddlHabitation.Items.Clear();
                clear();
            }
        }

        protected void ddlVillage_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue.ToString() != "00" && ddlMandal.SelectedValue.ToString() != "00" && ddlVillage.SelectedValue.ToString() != "00")
            {
                BindHabitations();
            }
            else
            {
                ddlHabitation.Items.Clear();
                clear();
            }
        }
        protected void ddlHabitation_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue.ToString() != "00" && ddlMandal.SelectedValue.ToString() != "00" && ddlVillage.SelectedValue.ToString() != "00" && ddlHabitation.SelectedValue.ToString() != "00")
            {
                BindUploads();
            }
            else
            {
                txtremarks.Text = "";
                pnlupload.Visible = false;
                pnlsign.Visible = false;
                pnlremarks.Visible = false;
            }
        }
    }
}