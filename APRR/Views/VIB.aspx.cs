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
    public partial class VIB : System.Web.UI.Page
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

                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }
                        BindTime();
                        BindProjects();
                        //BindLandParcel();
                        txtLandParcel.Visible = false;
                        ddlLandParcel.Visible = false;
                        lstLandPacel.Visible = false;
                        lblsurvery.Visible = false;
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }

        }
        #region DropDown Binding
        public void BindProjects()
        {
            try
            {

                DataTable dtDist = new DataTable();
                ddlprojectname.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlprojectname.DataSource = dtDist;
                        ddlprojectname.DataTextField = "Project_Name"; // ProjectID	Project_Name
                        ddlprojectname.DataValueField = "ProjectID";
                        ddlprojectname.DataBind();
                    }
                }
                ddlprojectname.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindRequisitionID()
        {
            try
            {

                DataTable dtDist = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.GET_DRAFTPN_APPNO(ddlprojectname.SelectedItem.Value, hfuserid.Value.Trim(), hdndistid.Value.Trim()).Tables[0];
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlreqNo.DataSource = dtDist;
                        ddlreqNo.DataTextField = "Registration_ID"; // ProjectID	Project_Name
                        ddlreqNo.DataValueField = "Registration_ID";
                        ddlreqNo.DataBind();
                    }
                }
                ddlreqNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindTime()
        {
            try
            {
                DataTable dtLocality = new DataTable();
                UsersBAL objBal = new UsersBAL();
                ddlTime.Items.Clear();
                dtLocality = objBal.GetTimeType();
                if (dtLocality.Rows.Count > 0)
                {
                    ddlTime.DataSource = dtLocality;
                    ddlTime.DataTextField = "Time_Type"; // Time_Id,Time_Type
                    ddlTime.DataValueField = "Time_Id";
                    ddlTime.DataBind();
                }

                ddlTime.Items.Insert(0, new ListItem("Select", "0"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindLandParcel()
        {
            try
            {
                DataTable dtLandParcel = new DataTable();
                UsersBAL objBal = new UsersBAL();
                ddlLandParcel.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {

                    dtLandParcel = objBal.GetSurveyNo_Form6B(portalUser.District_ID.Trim(), ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(),
                                                        ddlpnid.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                    //if (dtDist.Rows.Count > 0)
                    //{
                    if (ddlMV.SelectedValue == "1")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                    {
                        ddlLandParcel.DataSource = dtLandParcel;
                        ddlLandParcel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                        ddlLandParcel.DataValueField = "RSR_SurveyNo";
                        ddlLandParcel.DataBind();

                        ddlLandParcel.Items.Insert(0, new ListItem("Select", "00"));



                    }
                    if (ddlMV.SelectedValue == "2")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                    {
                        lstLandPacel.DataSource = dtLandParcel;
                        lstLandPacel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                        lstLandPacel.DataValueField = "RSR_SurveyNo";
                        lstLandPacel.DataBind();
                    }
                }



            }
            catch (Exception)
            {

                throw;
            }
        }
        #endregion

        #region Drop SelectionIndexChanged
        protected void ddlprojectname_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlprojectname.SelectedValue.ToString() != "00")
                {
                    BindRequisitionID();
                }
            }
            catch (Exception)
            {

                throw;
            }

        }
        protected void ddlpnid_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlpnid.SelectedValue.ToString() != "00")
                {
                    lstAdd.Items.Clear();
                    lstAdd.Visible = false;
                    ddlMV.SelectedIndex = 0;
                    //ddlMV.ClearSelection();
                    lstLandPacel.Items.Clear();
                    ////ddlMV.Items.Insert(0, new ListItem("Select", "0"));
                    txtLandParcel.Visible = false;
                    ddlLandParcel.Visible = false;
                    lstLandPacel.Visible = false;
                    lblsurvery.Visible = false;
                    ddlTime.SelectedIndex = 0;
                    txtplace.Text = "";

                    NewBind_Form6BDetails(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(), ddlpnid.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                }
                else
                {
                    btngeneratenotice.Enabled = true;
                    lblCountDays.Text = "";
                    lbldate.Text = "";
                    lblextent.Text = "";
                    txtenquirydate.Text = "";
                    txtplace.Text = "";
                    ddlMV.SelectedIndex = 0;
                    lstAdd.Items.Clear();
                    //ddlMV.Items.Insert(0, new ListItem("Select", "0"));
                    lstAdd.Visible = false;
                    txtLandParcel.Visible = false;
                    ddlLandParcel.Visible = false;
                    lstLandPacel.Visible = false;
                    lblsurvery.Visible = false;
                    ddlTime.SelectedIndex = 0;
                }



            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        protected void ddlreqNo_SelectedIndexChanged(object sender, EventArgs e)
        {

            if (ddlreqNo.SelectedValue.ToString() != "00" && ddlpnid.SelectedValue.ToString() != "00")
            {
                ddlpnid.Items.Clear();
                NewBindPNID(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim());

            }
            else
            {
                btngeneratenotice.Enabled = true;
                lblCountDays.Text = "";
                ddlpnid.Items.Clear();
                lbldate.Text = "";
                lblextent.Text = "";
                txtenquirydate.Text = "";
                txtplace.Text = "";
                lstAdd.Items.Clear();
                lstAdd.Visible = false;
                ddlTime.SelectedIndex = 0;
            }

        }
        protected void ddlMV_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {

                ddlLandParcel.Visible = false;
                lstLandPacel.Visible = false;
                ddlLandParcel.ClearSelection();
                lstLandPacel.ClearSelection();
                lblsurvery.Visible = false;
                ddlLandParcel.Items.Clear();
                DataTable dtLandParcel = new DataTable();
                UsersBAL objBal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {

                    dtLandParcel = objBal.GetSurveyNo_Form6B(portalUser.District_ID.Trim(), ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(),
                                                        ddlpnid.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());

                    //if (dtLandParcel.Rows.Count > 0)
                    //{
                    if (ddlMV.SelectedValue == "1")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                    {
                        lblsurvery.Visible = true;
                        ddlLandParcel.Visible = true;
                        ddlLandParcel.DataSource = dtLandParcel;
                        ddlLandParcel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                        ddlLandParcel.DataValueField = "RSR_SurveyNo";
                        ddlLandParcel.DataBind();
                        ddlLandParcel.Items.Insert(0, new ListItem("Select", "00"));
                    }
                    else if (ddlMV.SelectedValue == "1")
                    {

                        //ddlLandParcel.Items.Insert(0, new ListItem("Select", "0"));
                        lblsurvery.Visible = true;
                        ddlLandParcel.Visible = true;
                    }
                    if (ddlMV.SelectedValue == "2")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                    {
                        ddlLandParcel.Visible = false;
                        lstLandPacel.Items.Clear();
                        lblsurvery.Visible = true;
                        lstLandPacel.Visible = true;
                        lstLandPacel.DataSource = dtLandParcel;
                        lstLandPacel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                        lstLandPacel.DataValueField = "RSR_SurveyNo";
                        lstLandPacel.DataBind();
                    }
                    else if (ddlMV.SelectedValue == "2")
                    {
                        //lstLandPacel.Items.Insert(0, new ListItem("Select", "0"));
                        lstLandPacel.Visible = true;
                        lblsurvery.Visible = true;
                    }
                }
                // }
            }
            catch (Exception)
            {
                throw;
            }
        }
        #endregion
        public void NewBindPNID(string ProjectID, string ReqNo)
        {
            try
            {

                DataTable dtpin = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtpin = objbal.Get_PnID_By_Requisition(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedItem.Value.Trim());
                    ddlpnid.Items.Clear();
                    if (dtpin.Rows.Count > 0)
                    {
                        string PNId = dtpin.Rows[0]["PNID"].ToString();
                        ddlpnid.DataSource = dtpin;
                        Session["PNData"] = dtpin;
                        ddlpnid.DataTextField = "PNID"; // PNID
                        ddlpnid.DataValueField = "PNID";
                        ddlpnid.DataBind();
                    }
                }
                ddlpnid.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        #region ClearMethods
        public void ClearControls()
        {
            ddlprojectname.ClearSelection();
            ddlreqNo.ClearSelection();
            ddlpnid.ClearSelection();
            ddlprojectname.SelectedIndex = 0;
            ddlreqNo.SelectedIndex = 0;
            ddlpnid.SelectedIndex = 0;
            lbldate.Text = "";
            lblextent.Text = "";
            ddlTime.ClearSelection();
            ddlTime.SelectedIndex = 0;
            txtenquirydate.Text = "";
            // txttime.Text = "";
            txtplace.Text = "";
        }
        public void ClearItems()
        {
            txtenquirydate.Text = "";
            txtplace.Text = "";
            //ddlTime.ClearSelection();
            ddlTime.SelectedIndex = 0;
            //ddlTime.Items.Insert(0, new ListItem("Select", "0"));
        }
        #endregion




        protected void NewBind_Form6BDetails(string ProjectID, string ReqNo, string PNID, string LandType)
        {
            try
            {

                DataTable dtPub = new DataTable();
                DataSet dspub = new DataSet();
                UsersBAL objBal = new UsersBAL();

                dspub = objBal.New_Get_Form_6BPN(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(), ddlpnid.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                if (dspub.Tables[0].Rows.Count > 0)
                {
                    lblextent.Text = dspub.Tables[0].Rows[0]["PN_Extent"].ToString();
                    lbldate.Text = dspub.Tables[0].Rows[0]["DateOf_PN"].ToString();
                    lblCountDays.Text = dspub.Tables[0].Rows[0]["No_of_Days"].ToString();
                    hfDatePN.Value = dspub.Tables[0].Rows[0]["DateOf_PN"].ToString();
                    if (Convert.ToInt32(lblCountDays.Text) > 60)
                    {
                        btngeneratenotice.Enabled = true;
                    }
                    else
                    {
                        btngeneratenotice.Enabled = false;
                    }


                    #region BindDetails Code
                    //    txtenquirydate.Text = dspub.Tables[0].Rows[0]["Enquiry_Date"].ToString();
                    //    //rbtnlstAGNonAG.ClearSelection();
                    //    //rbtnlstAGNonAG.SelectedValue = dspub.Tables[0].Rows[0]["LandType"].ToString();
                    //    string DeterminationofMarketValue = dspub.Tables[0].Rows[0]["DeterminationOfMarketValueBy"].ToString();
                    //    ddlMV.ClearSelection();
                    //    ddlMV.Items.FindByValue(Convert.ToString(dspub.Tables[0].Rows[0]["DeterminationOfMarketValueBy"])).Selected = true;
                    //    ddlLandParcel.Items.Clear();
                    //    if (DeterminationofMarketValue != null || DeterminationofMarketValue != "")
                    //    {
                    //        if (DeterminationofMarketValue == "1")
                    //        {
                    //            ddlLandParcel.Visible = true;
                    //            lstLandPacel.Visible = false;
                    //            lstLandPacel.ClearSelection();
                    //            lblsurvery.Visible = true;
                    //            BindLandParcel();

                    //            if (dspub.Tables[0].Rows[0]["Land_Parcel_SurveyNo"] != null && Convert.ToString(dspub.Tables[0].Rows[0]["Land_Parcel_SurveyNo"]) != "")
                    //            {
                    //                ddlLandParcel.ClearSelection();
                    //                ddlLandParcel.DataSource = dspub.Tables[0];
                    //                ddlLandParcel.DataTextField = "Land_Parcel_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                    //                ddlLandParcel.DataValueField = "Land_Parcel_SurveyNo";
                    //                ddlLandParcel.DataBind();
                    //                string LandParcel = dspub.Tables[0].Rows[0]["Land_Parcel_SurveyNo"].ToString();
                    //                ddlLandParcel.Items.FindByValue(LandParcel).Selected = true;
                    //            }

                    //        }
                    //        else if (DeterminationofMarketValue == "2")
                    //        {
                    //            ddlLandParcel.Visible = false;
                    //            lstLandPacel.Visible = true;
                    //            lstLandPacel.ClearSelection();
                    //            lblsurvery.Visible = true;
                    //            if (dspub.Tables[0].Rows[0]["Land_Parcel_SurveyNo"] != null && Convert.ToString(dspub.Tables[0].Rows[0]["Land_Parcel_SurveyNo"]) != "")
                    //            {
                    //                lstLandPacel.DataSource = dspub.Tables[0];
                    //                lstLandPacel.DataTextField = "Land_Parcel_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                    //                lstLandPacel.DataValueField = "Land_Parcel_SurveyNo";
                    //                lstLandPacel.DataBind();
                    //                string LandList = dspub.Tables[0].Rows[0]["Land_Parcel_SurveyNo"].ToString();
                    //                lstLandPacel.Items.FindByValue(LandList).Selected = true;
                    //            }
                    //        }
                    //    }


                    //    BindTime();

                    //    if (!string.IsNullOrEmpty(dspub.Tables[0].Rows[0]["Enquiry_Time"].ToString().Trim()))
                    //    {
                    //        ddlTime.ClearSelection();
                    //        ddlTime.Items.FindByText(dspub.Tables[0].Rows[0]["Enquiry_Time"].ToString().Trim()).Selected = true;
                    //    }
                    //    txtplace.Text = dspub.Tables[0].Rows[0]["Enquirt_Place"].ToString(); //Enquiry_Time

                    //}
                    //if (dspub.Tables[1].Rows.Count > 0)
                    //{
                    //    lstAdd.Visible = true;
                    //    if (!string.IsNullOrEmpty(dspub.Tables[1].Rows[0]["Copy_Name"].ToString()) && !string.IsNullOrEmpty(dspub.Tables[1].Rows[0]["Copy_ID"].ToString()))
                    //    {
                    //        lstAdd.DataSource = dspub.Tables[1];
                    //        lstAdd.DataTextField = "Copy_Name";
                    //        lstAdd.DataValueField = "Copy_ID";
                    //        lstAdd.DataBind();
                    //    }
                    //    ViewState["BindCopy"] = dspub.Tables[1];

                    //}
                    //else
                    //{
                    //    btnAdd.Visible = true;
                    //    txtCopy.Enabled = true;
                    //}
                    #endregion

                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }


        }

        #region ClickEvents
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                if (ViewState["CopyV"] == null)
                {
                    DataTable dtCopyName = new DataTable();
                    dtCopyName.Columns.AddRange(new DataColumn[2] {
                                  new DataColumn("CopyID", typeof(string)),
                                    new DataColumn("CopyName", typeof(string)) });
                    dtCopyName.Columns["CopyID"].AutoIncrement = true;
                    dtCopyName.Columns["CopyID"].AutoIncrementSeed = 1;
                    dtCopyName.Columns["CopyID"].AutoIncrementStep = 1;
                    ViewState["CopyV"] = dtCopyName;
                }
                DataTable dtCopies = (DataTable)ViewState["CopyV"];
                lstAdd.Visible = true;
                dtCopies.Rows.Add();
                dtCopies.Rows[dtCopies.Rows.Count - 1]["CopyName"] = txtCopy.Text.Trim();
                txtCopy.Text = string.Empty;
                ViewState["CopyV"] = dtCopies;

                lstAdd.DataSource = dtCopies;
                lstAdd.DataTextField = "CopyName";
                lstAdd.DataValueField = "CopyID";
                lstAdd.DataBind();
                //lstAdd.Items.Insert(0, new ListItem("Select", "00")); 
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        protected void btngeneratenotice_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dtList = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                FormParamsB fparams = new FormParamsB();
                fparams.DistId = hdndistid.Value.Trim();
                fparams.ProjectID = ddlprojectname.SelectedValue.Trim();
                fparams.ProjectName = ddlprojectname.SelectedItem.Text.Trim();
                fparams.RequisitionId = ddlreqNo.SelectedValue.Trim();
                fparams.PnID = ddlpnid.SelectedValue.Trim();
                fparams.PnExtent = lblextent.Text.Trim();

                fparams.LandParcel = rbtnlstAGNonAG.SelectedValue.Trim();
                fparams.DeterminationOfMarketValueby = ddlMV.SelectedValue.Trim();
                //string[] surveysplit = null;
                string LandParcelID = "";
                string LandParcelSurveyNo = "";

                if (ddlMV.SelectedValue.Trim() == "1")
                {
                    LandParcelID = ddlLandParcel.SelectedValue.Trim();
                    LandParcelSurveyNo = ddlLandParcel.SelectedItem.Text.Trim();
                }
                else if (ddlMV.SelectedValue.Trim() == "2")
                {
                    foreach (ListItem item in lstLandPacel.Items)
                    {
                        if (item.Selected)
                        {
                            if (LandParcelID != "")
                            {
                                LandParcelID += "," + item.Value;
                                LandParcelSurveyNo += "," + item.Text;
                            }
                            else
                            {
                                LandParcelID = item.Value;
                                LandParcelSurveyNo = item.Text;
                            }
                        }
                    }
                }


                string[] EnquiryDateSplit = txtenquirydate.Text.Split('/');
                string EnquiryDate = "", pn = "";
                if (EnquiryDateSplit != null && EnquiryDateSplit.Length > 0)
                {
                    EnquiryDate = EnquiryDateSplit[2] + "-" + EnquiryDateSplit[1] + "-" + EnquiryDateSplit[0];
                }
                fparams.EnquiryDateofObjection = EnquiryDate;
                string[] PNDateSplit = lbldate.Text.Split('/');
                if (PNDateSplit != null && PNDateSplit.Length > 0)
                {
                    pn = PNDateSplit[2] + "-" + PNDateSplit[1] + "-" + PNDateSplit[0];
                }
                // fparams.PnDate = DateTime.ParseExact(lbldate.Text, "yyyy-MM-dd", null).ToString();
                fparams.PnDate = pn;
                fparams.Time = ddlTime.SelectedItem.Text.Trim();
                fparams.Place = txtplace.Text.Trim();
                fparams.CreatedBy = portalUser.UserID.Trim();
                if (ViewState["CopyV"] != null)
                {
                    dtList = (DataTable)ViewState["CopyV"];
                    fparams.Form6BTable = dtList;
                }
                else if (ViewState["BindCopy"] != null)
                {
                    dtList = (DataTable)ViewState["BindCopy"];
                    fparams.Form6BTable = dtList;
                }

                fparams.LandParcelSurveyNo = LandParcelSurveyNo;// ddlLandParcel.SelectedItem.Text.Trim();
                DataTable result = objbal.Save_Form_6B(fparams);
                if (result.Rows.Count > 0)
                {
                    if (result.Rows[0].ItemArray[0].ToString() == "1")
                    {
                        //#region Navigation AnotherPage Using Querystring
                        //string url = QStringEncDecrypt.Encrypt("ProjectID=" + ddlprojectname.SelectedValue.Trim() + "&RequisitionNo=" + ddlreqNo.SelectedValue.Trim() + "&PNID=" + ddlpnid.SelectedValue.Trim()+ "&SurveyNo=" + LandParcelSurveyNo.Trim() + "&LandType" + rbtnlstAGNonAG.SelectedValue.Trim());
                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                        //    title: 'Alert!',
                        //    text: 'Details already submitted',
                        //    icon: 'success'

                        //}).then((value) => {
                        //    window.location ='/APRR/Views/VIB.aspx',window.open('SixBNoticeProfarma.aspx?" + url + "')});", true);
                        //#endregion
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/VIB.aspx';
                        });", true);

                    }
                    //else
                    //{
                    //    //string url = QStringEncDecrypt.Encrypt("ProjectID=" + ddlprojectname.SelectedValue.Trim() + "&RequisitionNo=" + ddlreqNo.SelectedValue.Trim() + "&PNID=" + ddlpnid.SelectedValue.Trim() + "&SurveyNo=" + LandParcelSurveyNo.Trim() + "&LandType" + rbtnlstAGNonAG.SelectedValue.Trim());
                    //    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //    //    title: 'Success!',
                    //    //    text: 'Saved Successfully',
                    //    //    icon: 'success'

                    //    //}).then((value) => {
                    //    //     window.location ='/APRR/Views/VIB.aspx',window.open('SixBNoticeProfarma.aspx?" + url + "')});", true);

                    //    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //        title: 'Success!',
                    //        text: 'Saved Successfully',
                    //        icon: 'success'

                    //    }).then((value) => {
                    //        window.location ='/APRR/Views/VIB.aspx';
                    //    });", true);

                    //}
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                        return;
                    }


                }

            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }


        }


        #endregion

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblCountDays.Text = "";
            btngeneratenotice.Enabled = true;
            ddlprojectname.SelectedIndex = 0;
            ddlreqNo.Items.Clear();
            ddlpnid.Items.Clear();
            ddlMV.ClearSelection();
            txtLandParcel.Visible = false;
            lstAdd.Items.Clear();
            lstAdd.Visible = false;
            ddlLandParcel.Visible = false;
            lstLandPacel.Visible = false;
            lblsurvery.Visible = false;
            txtenquirydate.Text = "";
            txtplace.Text = "";
            lbldate.Text = "";
            lblextent.Text = "";
            ddlTime.SelectedIndex = 0;
            txtCopy.Text = "";
            lstAdd.Items.Clear();
        }
    }
}