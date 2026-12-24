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
    public partial class RRColApproval : System.Web.UI.Page
    {
        SchemeAprrovalBAL aprrovalBAL = new SchemeAprrovalBAL();
        UsersBAL objbal = new UsersBAL();
        RequestsBAL rbal = new RequestsBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                string userId = "", distid = "", mandalid = "", villageid = "";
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

                            distid = portalUser.District_ID.ToString();
                           
                        }
                        Bindtoken();
                        Binddistricts();
                        ddlDistrict.Items.FindByValue(distid).Selected = true;
                        Bindmandals();
                    }

                }
            }
            catch (Exception ex)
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
                ddlDistrict.Items.Insert(0, new ListItem("---Select---", "0"));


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
                ddlMandal.Items.Insert(0, new ListItem("---Select---", "0"));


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
        public void Bindremarks()
        {
            string dynamictag = string.Empty;
            DataSet dt = aprrovalBAL.GetCOLRemarks(ddlDistrict.SelectedValue.ToString(),ddlMandal.SelectedValue.ToString(),ddlVillage.SelectedValue.ToString(),ddlHabitation.SelectedValue.ToString());
            if (dt.Tables[0].Rows.Count > 0)
            {
                if (hdnstatus.Value =="7")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[0]["Remarks"].ToString() + "</p>" +
                                                         "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[0]["Status_Date"].ToString() + "</p>" +
                                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dt.Tables[0].Rows[0]["Name"].ToString() + "</p>" +
                                                             "<p class='m-0'>(" + dt.Tables[0].Rows[0]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                         "</div> </div> </div> </div> <hr />";
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[1]["Remarks"].ToString() + "</p>" +
                                                             "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[1]["Status_Date"].ToString() + "</p>" +
                                                         "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dt.Tables[0].Rows[1]["Name"].ToString() + "</p>" +
                                                                 "<p class='m-0'>(" + dt.Tables[0].Rows[1]["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                             "</div> </div> </div> </div> <hr />";
                }
                else if (hdnstatus.Value == "39")
                {
                    foreach (DataRow dr in dt.Tables[0].Rows)
                    {
                        if (dr["Remarks"].ToString() != "")
                        {


                            if (dr["Role"].ToString() == "COL")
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
                else if (hdnstatus.Value == "40" || hdnstatus.Value == "9")
                 {
                    foreach (DataRow dr in dt.Tables[0].Rows)
                    {
                        if (dr["Remarks"].ToString() != "")
                        {


                            if (dr["Role"].ToString() == "COL-Return")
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
                else if (hdnstatus.Value == "8")
                {
                    foreach (DataRow dr in dt.Tables[0].Rows)
                    {
                        if (dr["Remarks"].ToString() != "")
                        {


                            if (dr["Role"].ToString() == "COL-reject")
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
            DataSet dt = aprrovalBAL.GetScheme(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlHabitation.SelectedValue.ToString());
            if (dt.Tables[0].Rows.Count > 0)
            {
              
                hdnstatus.Value = dt.Tables[0].Rows[0]["COL_Status"].ToString();
                if (dt.Tables[0].Rows[0]["COL_Status"].ToString() == "9" || dt.Tables[0].Rows[0]["COL_Status"].ToString() == "8" || dt.Tables[0].Rows[0]["COL_Status"].ToString() == "39")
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
                    lblflowstatus.Text = dt.Tables[0].Rows[0]["COL_Status_Name"].ToString();
                    lblflowstatus.Visible = true;
                    pnlcontent.Visible = true;
                    Bindremarks();
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('9');", true);
                }
                else if (dt.Tables[0].Rows[0]["COL_Status"].ToString() == "7")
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
                    Bindremarks();
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('7');", true);
                }
                else if (dt.Tables[0].Rows[0]["COL_Status"].ToString() == "40")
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

                    lblflowstatus.Text = dt.Tables[0].Rows[0]["COL_Status_Name"].ToString();
                    lblflowstatus.Visible = true;
                    pnlcontent.Visible = true;
                    Bindremarks();
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('40');", true);
                }
            }
          
        }


      

        public void clear()
        {
          
        
            txtremarks.Text = "";
            pnlupload.Visible = false;
            pnlsign.Visible = false;
            pnlremarks.Visible = false;
            ddlMandal.ClearSelection();
            ddlVillage.Items.Clear();
            ddlHabitation.Items.Clear();
            pnlcontent.Visible = false;
        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {

            Updatestatus("39",txtremarks.Text);
        }
        public void Updatestatus(string Status, string remarks)
        {
            RequestsBAL rbal = new RequestsBAL();
            try
            {
                SchemeAprrovalBAL objbal = new SchemeAprrovalBAL();

                string user = hfuserid.Value;

                string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                bool res = objbal.UpdateSchemeCOL(Status, remarks, ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlHabitation.SelectedValue.ToString(), user);
                SignBAL signBAL = new SignBAL();
                signBAL.Insert_Sign_Details_scheme(user, hfrole.Value, ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString(), ddlHabitation.SelectedValue.ToString(), remarks, hdnsignedData.Value, user);

                if (res)
                {
                    if (Status == "9")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Recommended to Commissioner Successfully','success');", true);
                        clear();
                    }
                    if (Status == "8")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to PA Successfully','success');", true);
                        clear();
                    }
                    if (Status == "39")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to DRO Successfully','success');", true);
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
            if (hdnstatus.Value == "7")
            {
                txtremarks.Visible = true;
                pnlsign.Visible = false;
                //ipdf.Visible = false;
                txtremarks.Focus();
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('7');", true);
            }
            else if (hdnstatus.Value == "40")
            {
                txtremarks.Visible = true;
                pnlsign.Visible = false;
                //ipdf.Visible = false;
                txtremarks.Focus();
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('40');", true);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('9');", true);
            }
        }

        protected void btnreturntorro_Click(object sender, EventArgs e)
        {
            Updatestatus("8", txtremarks.Text);
        }

        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue.ToString()!="00" && ddlMandal.SelectedValue.ToString()!="00")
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
            if (ddlDistrict.SelectedValue.ToString() != "00" && ddlMandal.SelectedValue.ToString() != "00" && ddlVillage.SelectedValue.ToString()!="00")
            {
                BindHabitations();
            }
            else
            {
                ddlHabitation.Items.Clear();
                clear();
            }
            }

        protected void btnforwardcomm_Click(object sender, EventArgs e)
        {
            Updatestatus("9", txtremarks.Text);
        }

        protected void ddlHabitation_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue.ToString()!="00" && ddlMandal.SelectedValue.ToString()!="00" && ddlVillage.SelectedValue.ToString()!="00" && ddlHabitation.SelectedValue.ToString()!="00")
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
