using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class FormD18ActCOLConsent : System.Web.UI.Page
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
                        BindProject(portalUser.District_ID);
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
                    dtReq = objbal.Get_ProjectName_RegNo_COL_Consent(ddlProject.SelectedValue, hfuserid.Value, ddlDistrict.SelectedValue);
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
        public void BindProject(string did)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlProject.Items.Clear();

                dtDist = objbal.GetProjectIDSPLCPN_CoLApprovel18ActConsent(did, portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProject.DataSource = dtDist;
                    ddlProject.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProject.DataValueField = "ProjectID";
                    ddlProject.DataBind();
                }
                ddlProject.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                ddlRequisition.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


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
                    dtFromC = objbal.Get_PN_Form_D_Consent(ddlProject.SelectedValue, ddlRequisition.SelectedValue);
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

        public void Getdata()
        {

            try
            {


                DataSet dtGet = new DataSet();
                dtGet = objbal.Get_Details_From_D_COL_Consent(ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), ddlFormC.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.ToString());
                if (dtGet.Tables[0].Rows.Count > 0)
                {
                    pnlform.Visible = true;
                    txtExtend.Text = dtGet.Tables[0].Rows[0]["Extent_Under_FormC"].ToString();
                    txtenquirydate.Text = dtGet.Tables[0].Rows[0]["PublishedDate_Gazette"].ToString();
                    txtGazette.Text = dtGet.Tables[0].Rows[0]["Gazette_PageNo"].ToString();

                    txtCallingDtate.Text = dtGet.Tables[0].Rows[0]["Calling_ClaimDate"].ToString();
                    ddlTime.ClearSelection();
                    ddlTime.Items.FindByValue(dtGet.Tables[0].Rows[0]["calling_ClaimTime"].ToString()).Selected = true;
                    txtplace.Text = dtGet.Tables[0].Rows[0]["Calling_ClaimPlace"].ToString();
                    hyformd.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dtGet.Tables[0].Rows[0]["FormDDoc_Filepath"].ToString());
                    pnlremarks.Visible = true;
                    if (dtGet.Tables[0].Rows[0]["IS_Col_Apprved"].ToString() == "N")
                    {
                        lnkaddnotes.Visible = true;
                        txtremarks.Visible = true;
                        pnlsign.Visible = false;
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);
                        // lnksubmit.Enabled = true;
                    }
                    else
                    {
                        pnlremarks.Visible = true;
                        lnkaddnotes.Visible = false;
                        txtremarks.Visible = false;

                        pnlsign.Visible = true;

                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);

                    }
                    Bindremarks(dtGet.Tables[1]);
                    //                 
                    //if (dtGet.Rows[0]["District_ID"] != null && Convert.ToString(dtGet.Rows[0]["District_ID"]) != "")
                    //{
                    //    ddlDistrict.ClearSelection();
                    //    BindDistrict();
                    //    ddlDistrict.Items.FindByValue(dtGet.Rows[0]["District_ID"].ToString()).Selected = true;
                    //}
                    //else
                    //{
                    //    ddlDistrict.SelectedValue = "00";
                    //}
                    //if (dtGet.Rows[0]["Mandal_ID"] != null && Convert.ToString(dtGet.Rows[0]["Mandal_ID"]) != "")
                    //{
                    //    ddlMandal.ClearSelection();
                    //    BindMandal();
                    //    ddlMandal.Items.FindByValue(dtGet.Rows[0]["Mandal_ID"].ToString()).Selected = true;
                    //}
                    //else
                    //{
                    //    ddlMandal.SelectedValue = "00";
                    //}
                    //if (dtGet.Rows[0]["Village_ID"] != null && Convert.ToString(dtGet.Rows[0]["Village_ID"]) != "")
                    //{
                    //    ddlVillage.ClearSelection();
                    //    BindVillage();
                    //    ddlVillage.Items.FindByValue(dtGet.Rows[0]["Village_ID"].ToString()).Selected = true;
                    //}
                    //else
                    //{
                    //    ddlVillage.SelectedValue = "00";
                    //}


                }
                else
                {
                    pnlform.Visible = false;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        #endregion
        public void Bindremarks(DataTable dt)
        {
            RequestsBAL rbal = new RequestsBAL();
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

            foreach (DataRow dr in dt.Rows)
            {
                if (dr["Remarks"].ToString() != "")
                {
                    if (dr["Role"].ToString().ToLower() == "col")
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
        protected void btngenerate_Click(object sender, EventArgs e)
        {
            try
            {

            }
            catch (Exception ex)
            {


            }
        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlProject.ClearSelection();
            ddlRequisition.Items.Clear();
            ddlFormC.Items.Clear();
            pnlform.Visible = false;
        }
        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlRequisition.Items.Clear();
            ddlFormC.Items.Clear();
            BindReq();
        }
        protected void ddlRequisition_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlFormC.Items.Clear();
            BindFromC();
        }
        protected void ddlFormC_SelectedIndexChanged(object sender, EventArgs e)
        {
            Getdata();
            // BindExtent();


        }



        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                // FormParamsB fparams = new FormParamsB();

                FormParamsD paramss = new FormParamsD();

                paramss.Agriculture_Type = rbtnlstAGNonAG.SelectedValue.Trim();
                paramss.Project_Name = ddlProject.SelectedValue.Trim();
                paramss.Requisition_Number = ddlRequisition.SelectedValue.Trim();
                paramss.Form_C_Number = ddlFormC.SelectedValue.Trim();
                paramss.COLRemarks = txtremarks.Text;
                paramss.Created_By = portalUser.UserID;
                DataTable result = objbal.Update_Form_D_COL_Consent(paramss);
                if (result.Rows.Count > 0)
                {
                    if (result.Rows[0].ItemArray[0].ToString() == "0")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                        return;

                    }
                    else
                    {
                        if (result.Rows[0].ItemArray[0].ToString() == "1")
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Approved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/FormD18ActCOLConsent.aspx';
                        });", true);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                            return;

                        }
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void lnkback_Click(object sender, EventArgs e)
        {

        }

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = true;

            pnlsign.Visible = false;
            txtremarks.Focus();
        }
    }
}