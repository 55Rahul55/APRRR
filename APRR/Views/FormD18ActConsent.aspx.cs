using APRR.Utillities;
using BAL;
using DAL;
using Microsoft.Reporting.WebForms;
using QRCoder;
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
    public partial class FormD18ActConsent : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();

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
                        hfuserid.Value = portalUser.UserID.ToString();
                        if (portalUser != null)
                        {

                        }
                        BindProject();
                        BindDistrict();
                        BindMandal();
                        BindVillage();
                        // BindExtent();
                        BindTime();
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
        #region DropDown Binding
        public void BindReq()
        {
            try
            {
                DataTable dtReq = new DataTable();
                ddlRequisition.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_RegNoConsent(ddlProject.SelectedValue, hfuserid.Value, ddlDistrict.SelectedValue);
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlRequisition.DataSource = dtReq;
                        ddlRequisition.DataTextField = "Registration_ID"; // ProjectID	Project_Name
                        ddlRequisition.DataValueField = "Registration_ID";
                        ddlRequisition.DataBind();
                    }
                }
                ddlRequisition.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindProject()
        {
            try
            {
                DataTable dtProj = new DataTable();
                ddlProject.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    //  [Project_Name_Get_LAO_PN_FormD]   @did @UserID
                    //ProjectID	Project_Name   (@did @UserID
                    dtProj = objbal.Get_ProjectName_From_DConsent(ddlDistrict.SelectedValue.Trim(), hfuserid.Value);
                    if (dtProj.Rows.Count > 0)
                    {
                        ddlProject.DataSource = dtProj;
                        ddlProject.DataTextField = "Project_Name"; // ProjectID	Project_Name 	Project_Name  ProjectID	Project_Name
                        ddlProject.DataValueField = "ProjectID";
                        ddlProject.DataBind();
                    }

                }
                ddlProject.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindFromC()
        {
            try
            {
                DataTable dtFromC = new DataTable();
                ddlFormC.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtFromC = objbal.Get_ProjectName_Form_C_Consent(ddlProject.SelectedValue, ddlRequisition.SelectedValue);
                    if (dtFromC.Rows.Count > 0)
                    {
                        ddlFormC.DataSource = dtFromC;
                        ddlFormC.DataTextField = "PNID"; // ProjectID	Project_Name
                        ddlFormC.DataValueField = "PNID";
                        ddlFormC.DataBind();
                    }
                }
                ddlFormC.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDistrict()
        {
            try
            {
                DataTable dtDist = new DataTable();
                ddlDistrict.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    // dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlDistrict.DataSource = dtDist;
                        ddlDistrict.DataTextField = "Project_Name"; // ProjectID	Project_Name
                        ddlDistrict.DataValueField = "ProjectID";
                        ddlDistrict.DataBind();
                    }
                }
                ddlDistrict.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindMandal()
        {
            try
            {
                DataTable dtMandal = new DataTable();
                ddlMandal.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    // dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                    if (dtMandal.Rows.Count > 0)
                    {
                        ddlMandal.DataSource = dtMandal;
                        ddlMandal.DataTextField = "Project_Name"; // ProjectID	Project_Name
                        ddlMandal.DataValueField = "ProjectID";
                        ddlMandal.DataBind();
                    }
                }
                ddlMandal.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindVillage()
        {
            try
            {
                DataTable dtVilage = new DataTable();
                ddlVillage.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    // dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                    if (dtVilage.Rows.Count > 0)
                    {
                        ddlVillage.DataSource = dtVilage;
                        ddlVillage.DataTextField = "Project_Name"; // ProjectID	Project_Name
                        ddlVillage.DataValueField = "ProjectID";
                        ddlVillage.DataBind();
                    }
                }
                ddlVillage.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        //public void BindExtent()
        //{
        //    try
        //    {
        //        DataTable dtExt = new DataTable();
        //        ddlExtent.Items.Clear();
        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //        if (portalUser != null)
        //        {
        //            // dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
        //            if (dtExt.Rows.Count > 0)
        //            {
        //                ddlExtent.DataSource = dtExt;
        //                ddlExtent.DataTextField = "Project_Name"; // ProjectID	Project_Name
        //                ddlExtent.DataValueField = "ProjectID";
        //                ddlExtent.DataBind();
        //            }
        //        }
        //        ddlExtent.Items.Insert(0, new ListItem("Select", "00"));


        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
        public void BindTime()
        {
            try
            {
                DataTable dtTimet = new DataTable();
                // ddlExtent.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {//Get_Time_Master  Time_Id	Time_Type
                    dtTimet = objbal.GetTimeType();
                    if (dtTimet.Rows.Count > 0)
                    {
                        ddlTime.DataSource = dtTimet;
                        ddlTime.DataTextField = "Time_Type"; // ProjectID	Project_Name
                        ddlTime.DataValueField = "Time_Id";
                        ddlTime.DataBind();
                    }
                }
                ddlTime.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindExtent()
        {
            try
            {
                // PN_Extent
                //Get_FormD_PNID_Extent   @ProjectID ,@RegNo ,@Pnid ,@LandType
                //DataTable dtExtent = new DataTable();
                // ddlExtent.Items.Clear();
                // UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                // if (portalUser != null)
                // {
                //     dtExtent = objbal.Get_Bind_ExtentFormC(ddlProject.SelectedValue, ddlRequisition.SelectedValue.Trim(), ddlFormC.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                //     if (dtExtent.Rows.Count > 0)
                //     {
                //         txtExtend.DataSource = dtExtent;
                //         txtExtend.DataTextField = "PN_Extent"; // ProjectID	Project_Name
                //         txtExtend.DataValueField = "PN_Extent";
                //         txtExtend.DataBind();
                //     }
                // }
                // txtExtend.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception ex)
            {

                throw ex;
            }
        }



        #endregion

        public void Getdata()
        {

            try
            {


                DataTable dtGet = new DataTable();
                dtGet = objbal.Get_Details_From_D_Consent(ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), ddlFormC.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.ToString());
                if (dtGet.Rows.Count > 0)
                {
                    //rbtnlstAGNonAG.SelectedValue = dtGet.Rows[0]["Agriculture_Type"].ToString();
                    //if (dtGet.Rows[0]["Project_Name"] != null && Convert.ToString(dtGet.Rows[0]["Project_Name"]) != "")
                    //{
                    //    ddlProject.ClearSelection();
                    //    BindProject();
                    //    ddlProject.Items.FindByValue(dtGet.Rows[0]["Project_Name"].ToString()).Selected = true;
                    //}
                    //else
                    //{
                    //    ddlProject.SelectedValue = "00";
                    //}
                    //if (dtGet.Rows[0]["Requisition_Number"] != null && Convert.ToString(dtGet.Rows[0]["Requisition_Number"]) != "")
                    //{
                    //    ddlRequisition.ClearSelection();
                    //    BindReq();
                    //    ddlRequisition.Items.FindByValue(dtGet.Rows[0]["Requisition_Number"].ToString()).Selected = true;
                    //}
                    //else
                    //{
                    //    ddlRequisition.SelectedValue = "00";
                    //}
                    //if (dtGet.Rows[0]["Form_C_Number"] != null && Convert.ToString(dtGet.Rows[0]["Form_C_Number"]) != "")
                    //{
                    //    ddlFormC.ClearSelection();
                    //    BindFromC();
                    //    ddlFormC.Items.FindByValue(dtGet.Rows[0]["Form_C_Number"].ToString()).Selected = true;
                    //}
                    //else
                    //{
                    //    ddlFormC.SelectedValue = "00";
                    //}
                    pnlform.Visible = true;
                    pnlremarks.Visible = true;
                    lnkaddnotes.Visible = false;
                    lnkviewpdf.Visible = true;
                    txtremarks.Visible = false;
                    pnlsign.Visible = true;
                    hyformd.Visible = true;
                    hyformd.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dtGet.Rows[0]["FormDDoc_Filepath"].ToString());
                    txtExtend.Text = dtGet.Rows[0]["Extent_Under_FormC"].ToString();
                    txtExtend.Enabled = false;
                    txtenquirydate.Text = dtGet.Rows[0]["PublishedDate_Gazette"].ToString();
                    txtenquirydate.Enabled = false;
                    txtGazette.Text = dtGet.Rows[0]["Gazette_PageNo"].ToString();
                    txtGazette.Enabled = false;

                    txtCallingDtate.Text = dtGet.Rows[0]["Calling_ClaimDate"].ToString();
                    txtCallingDtate.Enabled = false;
                    if (dtGet.Rows[0]["calling_ClaimTime"] != null && Convert.ToString(dtGet.Rows[0]["calling_ClaimTime"]) != "")
                    {
                        ddlTime.ClearSelection();
                        BindTime();
                        ddlTime.Items.FindByValue(dtGet.Rows[0]["calling_ClaimTime"].ToString()).Selected = true;
                        ddlTime.Enabled = false;
                    }
                    else
                    {
                        ddlTime.SelectedValue = "00";
                    }
                    txtplace.Text = dtGet.Rows[0]["Calling_ClaimPlace"].ToString();
                    txtplace.Enabled = false;
                    //                 
                    if (dtGet.Rows[0]["District_ID"] != null && Convert.ToString(dtGet.Rows[0]["District_ID"]) != "")
                    {
                        ddlDistrict.ClearSelection();
                        BindDistrict();
                        ddlDistrict.Items.FindByValue(dtGet.Rows[0]["District_ID"].ToString()).Selected = true;
                    }
                    else
                    {
                        ddlDistrict.SelectedValue = "00";
                    }
                    if (dtGet.Rows[0]["Mandal_ID"] != null && Convert.ToString(dtGet.Rows[0]["Mandal_ID"]) != "")
                    {
                        ddlMandal.ClearSelection();
                        BindMandal();
                        ddlMandal.Items.FindByValue(dtGet.Rows[0]["Mandal_ID"].ToString()).Selected = true;
                    }
                    else
                    {
                        ddlMandal.SelectedValue = "00";
                    }
                    if (dtGet.Rows[0]["Village_ID"] != null && Convert.ToString(dtGet.Rows[0]["Village_ID"]) != "")
                    {
                        ddlVillage.ClearSelection();
                        BindVillage();
                        ddlVillage.Items.FindByValue(dtGet.Rows[0]["Village_ID"].ToString()).Selected = true;
                    }
                    else
                    {
                        ddlVillage.SelectedValue = "00";
                    }
                    Bindremarks(dtGet.Rows[0]["LAO_Remarks"].ToString(), dtGet.Rows[0]["Created_Date"].ToString());
                    DataSet ads = objbal.Chk_Splc_Flag(ddlProject.SelectedValue.ToString());
                    if (ads.Tables[0].Rows.Count > 0)
                    {
                        if (ads.Tables[0].Rows[0]["SPLFLAG"].ToString() == "Y")
                        {
                            hdnsplflag.Value = "Y";
                        }
                        else
                        {
                            hdnsplflag.Value = "N";
                        }
                    }
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);


                }
                else
                {
                    pnlform.Visible = true;
                    pnlremarks.Visible = true;
                    lnkaddnotes.Visible = true;
                    txtremarks.Visible = true;
                    pnlsign.Visible = false;
                    hyformd.Visible = false;
                    txtExtend.Enabled = true;
                    txtenquirydate.Enabled = true;
                    txtGazette.Enabled = true;
                    txtCallingDtate.Enabled = true;
                    ddlTime.Enabled = true;
                    txtplace.Enabled = true;
                    DataTable dtExtent = new DataTable();
                    txtExtend.Text = "";
                    lnkviewpdf.Visible = false;
                    txtCallingDtate.Text = "";
                    txtenquirydate.Text = "";
                    txtExtend.Text = "";
                    txtGazette.Text = "";
                    txtplace.Text = "";
                    dtExtent = objbal.Get_Bind_ExtentFormCConsent(ddlProject.SelectedValue, ddlRequisition.SelectedValue.Trim(), ddlFormC.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                    if (dtExtent.Rows.Count > 0)
                    {
                        txtExtend.Text = dtExtent.Rows[0]["PN_Extent"].ToString();
                    }
                    DataSet ads = objbal.Chk_Splc_Flag(ddlProject.SelectedValue.ToString());
                    if (ads.Tables[0].Rows.Count > 0)
                    {
                        if (ads.Tables[0].Rows[0]["SPLFLAG"].ToString() == "Y")
                        {
                            hdnsplflag.Value = "Y";
                        }
                        else
                        {
                            hdnsplflag.Value = "N";
                        }
                    }
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);

                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public void Bindremarks(string remarks, string date)
        {
            RequestsBAL rbal = new RequestsBAL();
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + remarks + "</p>" +
                                                     "<p class='m-0'><b>Date:</b> " + date + "</p>" +
                                                 "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + portalUser.UserName + "</p>" +
                                                         "<p class='m-0'>(" + portalUser.Designation + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                     "</div> </div> </div> </div> <hr />";
            liremarks.Text = dynamictag;

        }
        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlRequisition.ClearSelection();
            ddlFormC.ClearSelection();
            pnlform.Visible = false;
            BindReq();
        }
        protected void ddlRequisition_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlFormC.ClearSelection();
            pnlform.Visible = false;
            BindFromC();
        }

        protected void btngenerate_Click(object sender, EventArgs e)
        {
            //    @Agriculture_Type @Project_Name  @Requisition_Number @Form_C_Number @District_ID @Mandal_ID, @Village_ID,
            //@Extent_Under_FormC, @PublishedDate_Gazette, @Gazette_PageNo, @Calling_ClaimDate, @calling_ClaimTime, @Calling_ClaimPlace
            //Form_D_Notice_Claims_Insert  FormParams_D

            try
            {
                DataTable dtList = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                // FormParamsB fparams = new FormParamsB();

                FormParamsD paramss = new FormParamsD();

                paramss.Agriculture_Type = rbtnlstAGNonAG.SelectedValue.Trim();
                paramss.Project_Name = ddlProject.SelectedValue.Trim();
                paramss.Requisition_Number = ddlRequisition.SelectedValue.Trim();
                paramss.Form_C_Number = ddlFormC.SelectedValue.Trim();
                paramss.District_ID = ddlDistrict.SelectedValue.Trim();
                paramss.Mandal_ID = ddlMandal.SelectedValue.Trim();
                paramss.Village_ID = ddlVillage.SelectedValue.Trim();
                paramss.Extent_Under_FormC = txtExtend.Text;
                if (txtenquirydate.Text != "")
                {
                    string ExDate = txtenquirydate.Text;
                    string[] ExtentDate = ExDate.Split('/');
                    string ExtDate1 = ExtentDate[2] + "-" + ExtentDate[1] + "-" + ExtentDate[0];
                    paramss.PublishedDate_Gazette = ExtDate1;
                }
                else
                {
                    paramss.PublishedDate_Gazette = DBNull.Value.ToString();
                }

                // paramss.PublishedDate_Gazette = ddlVillage.SelectedValue.Trim();

                paramss.Gazette_PageNo = txtGazette.Text;

                // paramss.Calling_ClaimDate = ddlVillage.SelectedValue.Trim();
                if (txtCallingDtate.Text != "")
                {
                    string ClaimDate = txtCallingDtate.Text;
                    string[] ClaimDate1 = ClaimDate.Split('/');
                    string ClaimDate2 = ClaimDate1[2] + "-" + ClaimDate1[1] + "-" + ClaimDate1[0];
                    paramss.Calling_ClaimDate = ClaimDate2;
                }
                else
                {
                    paramss.Calling_ClaimDate = DBNull.Value.ToString();
                }
                paramss.calling_ClaimTime = ddlTime.SelectedValue.Trim();
                paramss.Calling_ClaimPlace = txtplace.Text;
                //Created_By
                paramss.Created_By = portalUser.UserID;
                paramss.LAORemarks = txtremarks.Text;

                DataTable result = objbal.Save_Form_D_Consent(paramss);
                if (result.Rows.Count > 0)
                {
                    if (result.Rows[0].ItemArray[0].ToString() == "0")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                        return;

                    }

                    else
                    {
                        string ID = result.Rows[0].ItemArray[0].ToString();
                        string path = GenerateFormDPdfsSSRS(ddlFormC.SelectedValue.ToString());

                        DataTable result1 = objbal.UpdateFormDPAThConsent(ID, path);
                        if (result1.Rows[0].ItemArray[0].ToString() == "1")
                        {
                            if (hdnsplflag.Value == "Y")
                            {
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                    title: 'Success!',
                                    text: 'Form D Forwarded to Special Collector Successfully',
                                    icon: 'success'

                                }).then((value) => {
                                    window.location ='/APRR/Views/FormD18ActConsent.aspx';
                                });", true);
                                //  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','PN Forwarded to Special Collector Successfully','success');", true);

                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                    title: 'Success!',
                                    text: 'Form D Forwarded to Collector Successfully',
                                    icon: 'success'

                                }).then((value) => {
                                    window.location ='/APRR/Views/FormD18ActConsent.aspx';
                                });", true);
                                //  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','PN Forwarded to Collector Successfully','success');", true);

                            }
                            ////    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            ////    title: 'Success!',
                            ////    text: 'Saved Successfully',
                            ////    icon: 'success'

                            ////}).then((value) => {
                            ////    window.location ='/APRR/Views/FormD18Act.aspx';
                            ////});", true);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                            return;

                        }

                    }


                }

            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }

        }
        public string GenerateFormDPdfs(string pid)
        {
            string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pid.Trim() + "&ty=FormD");
            Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"]+"\\"+ddlProject.SelectedValue.ToString()+"\\"+ddlRequisition.SelectedValue.ToString() + "\\" + ddlFormC.SelectedValue.ToString() + "\\" + "FormD" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + ddlFormC.SelectedValue.ToString() + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + ddlFormC.SelectedValue.ToString() + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/FormDDocConsent.aspx?pnid=" + ddlFormC.SelectedValue.ToString() + "&pid=" + ddlProject.SelectedValue.ToString() + "&reqid=" + ddlRequisition.SelectedValue.ToString() + "&type=" + rbtnlstAGNonAG.SelectedValue.ToString() + "&url=" + gen.ToString();
                    //string strappno = "?RequestId=" + lblAppNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    //if (report == "Requisitions")
                    //{
                    //    url = "http://localhost/Views/Form1.aspx";
                    //}
                    //else if (report == "Appendix-I")
                    //{
                    //    url = "http://localhost/Views/AppendixIReport.aspx";
                    //}
                    //else if (report == "Appendix-II")
                    //{
                    //    url = "http://localhost/Views/AppendixIIReport.aspx";
                    //}
                    //else if (report == "Appendix-III")
                    //{
                    //    url = "http://localhost/Views/AppendixIIIReport.aspx";

                    //}



                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + pid + "\\";


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvert_pagenumbers.ConvertHtmlToPdf(url, fpath);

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

        public string GenerateFormDPdfsSSRS(string pid)
        {
            try
            {
                string[] streamids;
                string minetype;
                string encod;
                string fextension;
                Warning[] warnings = null;
                string[] streamIds = null;
                string mimeType = string.Empty;
                string encoding = string.Empty;
                string extension = string.Empty;
                string filetype = string.Empty;
                string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + pid.Trim() + "&ty=FormD");
                Uri gen = new Uri(websiteurl);
                RequestsBAL rbal = new RequestsBAL();
                //DataSet ds = rbal.GetRequestsByCOLid(id);
                //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
                string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\" + "FormD" + dt + ".pdf";
                bool result = false;
                string url = string.Empty;
                if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\"))
                {
                    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\");
                }

                string qrpath = QRCodeGeneration(ddlFormC.SelectedValue.ToString(), gen.ToString(), ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString());
                string strReportName = ""; strReportName = "FormD_C"; //strReportName = "test1"; 
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                ReportParameter[] parms = new ReportParameter[5];

                parms[0] = new ReportParameter("ProjectID", ddlProject.SelectedValue.ToString());
                parms[1] = new ReportParameter("RequisitionNo", ddlRequisition.SelectedValue.ToString());
                parms[2] = new ReportParameter("Form_C_Number", ddlFormC.SelectedValue.ToString());
                parms[3] = new ReportParameter("type", rbtnlstAGNonAG.SelectedValue.ToString());
                parms[4] = new ReportParameter("QRimg", "file:///" + qrpath);

                this.ReportViewer1.ServerReport.SetParameters(parms);
                this.ReportViewer1.ServerReport.Refresh();
                ReportViewer1.AsyncRendering = false;
                byte[] rpbybe = ReportViewer1.ServerReport.Render("PDF", null, out minetype, out encod, out fextension, out streamids,
                      out warnings);
                using (FileStream fs = new FileStream(fpath, FileMode.Create))
                {
                    fs.Write(rpbybe, 0, rpbybe.Length);
                }
                return fpath;
            }
            catch (Exception ex)
            {

                throw ex;
            }

           
        }
        private string QRCodeGeneration(string PNID, string url, string pid, string appid, string type)
        {
            string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\" + "FormDQR.jpeg";
            try
            {
                if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\"))
                {
                    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.ToString() + "\\" + ddlRequisition.SelectedValue.ToString() + "\\" + pid + "\\");
                }

                DataSet dtData = new DataSet();
                dtData = objbal.Get_Form6A18ACT_Consent(appid);

                //string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + PNID.Trim() + "&ty=FormD");
                // Uri gen = new Uri(websiteurl);
                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);


                ObjQR = ObjMain.CreateQrCode("Form-C No :" + PNID.Trim() + "\n" + "District Name :" + dtData.Tables[0].Rows[0]["DistName"].ToString().ToUpper() + "\n" + "Click Below URL" + "\n" + url, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                using (MemoryStream stream = new MemoryStream())
                {
                    //  imgqr.
                    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                    // imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                    if (File.Exists(path))
                    {
                        File.Delete(path);
                    }

                    imgBit.Save(path);
                    stream.Close();
                    return path;
                }
                return path;


            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlFormC_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (rbtnlstAGNonAG.SelectedValue.ToString() != "")
            {
                Getdata();
            }
            else
            {
                pnlform.Visible = false;
            }

            // BindExtent();


        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            //ddlProject  ddlRequisition ddlFormC  txtExtend
            ddlProject.ClearSelection();
            ddlRequisition.ClearSelection();
            ddlFormC.ClearSelection();
            txtExtend.Text = "";
            pnlform.Visible = false;
        }

        protected void lnkback_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {

        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {

        }
    }
}