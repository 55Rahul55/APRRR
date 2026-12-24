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
    public partial class AwardEnquiryNotice : System.Web.UI.Page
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
                        //string ProjectID = "", DistID = "";



                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }

                        BindTime();
                        BindProjects();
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
        public void BindProjects()
        {
            try
            {

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name"; // ProjectID	Project_Name
                        ddlProjectName.DataValueField = "ProjectID";
                        ddlProjectName.DataBind();
                    }
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));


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
                    dtDist = objbal.Get_RequisitionId_6B(ddlProjectName.SelectedItem.Value, hfuserid.Value.Trim(), hdndistid.Value.Trim());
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
        public void NewBindPNID(string ProjectID, string ReqNo)
        {
            try
            {

                DataTable dtpin = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtpin = objbal.Get_PnID_By_Requisition(ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedItem.Value.Trim());
                    ddlPNID.Items.Clear();
                    if (dtpin.Rows.Count > 0)
                    {
                        string PNId = dtpin.Rows[0]["PNID"].ToString();
                        ddlPNID.DataSource = dtpin;
                        Session["PNData"] = dtpin;
                        ddlPNID.DataTextField = "PNID"; // PNID
                        ddlPNID.DataValueField = "PNID";
                        ddlPNID.DataBind();
                    }
                }
                ddlPNID.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception ex)
            {

                ex.Message.ToString();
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
        public void BindDDID()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlDDID.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetDDAwardFormIX(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(),
                                                        ddlPNID.SelectedValue.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlDDID.DataSource = dtDist;
                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlDDID.DataValueField = "DDID";
                        ddlDDID.DataBind();
                    }
                }
                ddlDDID.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00")
                {
                    BindRequisitionID();
                    ddlPNID.Items.Clear();
                    ddlDDID.Items.Clear();
                }
                else
                {
                    ddlreqNo.Items.Clear();
                    ddlPNID.Items.Clear();
                    ddlDDID.Items.Clear();
                    ClearItems();

                }
            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        protected void ddlreqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00")
            {
                NewBindPNID(ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim());
                ddlDDID.Items.Clear();
            }
            else
            {
                ddlPNID.Items.Clear();
                ddlDDID.Items.Clear();
                ClearItems();
            }
        }

        protected void ddlPNID_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00")
            {
                ddlDDID.Items.Clear();
                ClearItems();
                lstAdd.Visible = false;
                lstAdd.Items.Clear();
                BindDDID();
                lblsurvery.Visible = false;
                ddlMV.SelectedIndex = 0;
                ddlLandParcel.Visible = false;
                lstLandPacel.Visible = false;
                lstLandPacel.Items.Clear();

            }
            else
            {
                ddlMV.SelectedIndex = 0;
                ddlLandParcel.Visible = false;
                lstLandPacel.Visible = false;
                lstLandPacel.Items.Clear();
                ClearItems();
                lblsurvery.Visible = false;
                lstAdd.Visible = false;
                ddlDDID.Items.Clear();
                lstAdd.Items.Clear();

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


                dtLandParcel = objBal.GetSurveyNo_AwardEnquiryNotice(hdndistid.Value.Trim(), ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(),
                                                    ddlPNID.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());


                if (ddlMV.SelectedValue == "1")  // 1 -- Land Parcel , 2 -- Group of Land Parcels
                {
                    lblsurvery.Visible = true;
                    ddlLandParcel.Visible = true;
                    lstLandPacel.Visible = false;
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
                    lblsurvery.Visible = true;
                    lstLandPacel.Visible = true;
                    lstLandPacel.DataSource = dtLandParcel;
                    lstLandPacel.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                    lstLandPacel.DataValueField = "RSR_SurveyNo";
                    lstLandPacel.DataBind();
                }
                else if (ddlMV.SelectedValue == "2")
                {
                    lblsurvery.Visible = true;
                    lstLandPacel.Visible = true;
                }


            }
            catch (Exception)
            {
                throw;
            }
        }
        public void ClearItems()
        {
            txtenquirydate.Text = "";
            txtplace.Text = "";
            lblDDDate.Text = "";
            lblDDExtent.Text = "";
            ddlTime.SelectedIndex = 0;
            txtCopy.Text = "";
            lstAdd.Items.Clear();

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

                    dtLandParcel = objBal.GetSurveyNo_AwardEnquiryNotice(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(),
                                                         ddlPNID.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                    if (dtLandParcel.Rows.Count > 0)
                    {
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



            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                if (ViewState["CopyV"] == null)
                {
                    DataTable dtCopyName = new DataTable();
                    dtCopyName.Columns.AddRange(new DataColumn[2] {
                                  //new DataColumn("CopyID", typeof(string)),
                                  //  new DataColumn("CopyName", typeof(string)) });
                                     new DataColumn("CopyID"),
                                    new DataColumn("CopyName")});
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

                throw ex;
            }
        }

        protected void btnGenerateNotice_Click(object sender, EventArgs e)
        {
            //try
            //{
            DataTable dtList = new DataTable();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            AwardEnquiryNoticeParams fparams = new AwardEnquiryNoticeParams();
            fparams.ProjectID = ddlProjectName.SelectedValue.Trim();
            fparams.DistrictID = hdndistid.Value.Trim();
            fparams.RequisitionId = ddlreqNo.SelectedValue.Trim();
            fparams.PNID = ddlPNID.SelectedValue.Trim();
            fparams.DDID = ddlDDID.SelectedValue.Trim();
            fparams.ProjectName = ddlProjectName.SelectedItem.Text.Trim();
            fparams.DDExtent = lblDDExtent.Text.Trim();
            fparams.DDDate = DateTime.ParseExact(lblDDDate.Text, "dd/MM/yyyy", null).ToString();
            fparams.LandParcel = rbtnlstAGNonAG.SelectedValue.Trim();
            fparams.DeterminationOfMarketValueby = ddlMV.SelectedValue.Trim();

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
            //fparams.LandParcel = LandParcelID;// ddlLandParcel.SelectedValue.Trim();
            fparams.LandParcelSurveyNo = LandParcelSurveyNo;// ddlLandParcel.SelectedItem.Text.Trim();
            string[] EnquiryDateSplit = txtenquirydate.Text.Split('/');
            string EnquiryDate = "";
            if (EnquiryDateSplit != null && EnquiryDateSplit.Length > 0)
            {
                EnquiryDate = EnquiryDateSplit[2] + "-" + EnquiryDateSplit[1] + "-" + EnquiryDateSplit[0];
            }
            fparams.EnquiryDateofObjection = EnquiryDate;
            fparams.EnquiryTime = ddlTime.SelectedItem.Text.Trim();
            fparams.EnquiryPlace = txtplace.Text.Trim();


            //#region GetDB       Values
            //DataTable dtBind = new DataTable();

            //if (ViewState["BindCopy"] != null)
            //{
            //    DataTable dtGetChild = ViewState["BindCopy"] as DataTable;
            //    if (dtGetChild.Rows.Count > 0)
            //    {
            //        dtBind.Columns.AddRange(new DataColumn[2] {
            //                new DataColumn("Copy_ID"), new DataColumn("Copy_Name")
            //            });

            //        for (int i = 0; i < dtGetChild.Rows.Count; i++)
            //        {
            //            //lstAdd.DataTextField = "Copy_Name";
            //            //lstAdd.DataValueField = "Copy_ID";
            //            string CopyID = "";
            //            string CopyName = "";
            //            CopyID = dtGetChild.Rows[i]["Copy_ID"].ToString();
            //            CopyName = dtGetChild.Rows[i]["Copy_Name"].ToString();

            //            dtBind.Rows.Add(CopyID, CopyName);

            //        }
            //    }
            //}
            //#endregion
            if (ViewState["CopyV"] != null)
            {
                dtList = (DataTable)ViewState["CopyV"];
                fparams.AwardEnquiryNoticeTable = dtList;
            }
            else if (ViewState["BindCopy"] != null)
            {
                dtList = (DataTable)ViewState["BindCopy"];
                fparams.AwardEnquiryNoticeTable = dtList;
            }

            //fparams.AwardEnquiryNoticeTable = dtList;
            fparams.CreatedBy = portalUser.UserID.Trim();

            DataTable result = objbal.Save_AwardEnquiryNotice(fparams);
            if (result.Rows.Count > 0)
            {
                if (result.Rows[0].ItemArray[0].ToString() == "1")
                {
                    //string Navigateurl = QStringEncDecrypt.Encrypt("ProjectID=" + ddlProjectName.SelectedValue.Trim() + "&RequisitionNo=" + ddlreqNo.SelectedValue.Trim() + "&PNID=" + ddlPNID.SelectedValue.Trim() + "&DDID=" + ddlDDID.SelectedValue.Trim() + "&LandParcelSurveyNo=" + LandParcelSurveyNo.Trim() + "&LandType=" + rbtnlstAGNonAG.SelectedValue.Trim());
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //        title: 'Alert!',
                    //        text: 'Details already submitted',
                    //        icon: 'success'

                    //    }).then((value) => {
                    //        window.location ='/APRR/Views/AwardEnquiryNotice.aspx',window.open('AwardEnquiryNoticeProfarma.aspx?" + Navigateurl + "')});", true);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/AwardEnquiryNotice.aspx';
                        });", true);

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                    return;
                }
                //else
                //{
                //    //string Navigateurl = QStringEncDecrypt.Encrypt("ProjectID=" + ddlProjectName.SelectedValue.Trim() + "&RequisitionNo=" + ddlreqNo.SelectedValue.Trim() + "&PNID=" + ddlPNID.SelectedValue.Trim() + "&DDID=" + ddlDDID.SelectedValue.Trim() + "&LandParcelSurveyNo=" + LandParcelSurveyNo.Trim() + "&LandType=" + rbtnlstAGNonAG.SelectedValue.Trim());
                //    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                //    //        title: 'Success!',
                //    //        text: 'Saved Successfully',
                //    //        icon: 'success'

                //    //    }).then((value) => {
                //    //        window.location ='/APRR/Views/AwardEnquiryNotice.aspx',window.open('AwardEnquiryNoticeProfarma.aspx?" + Navigateurl + "')});", true);

                //    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                //            title: 'Success!',
                //            text: 'Saved Successfully',
                //            icon: 'success'

                //        }).then((value) => {
                //            window.location ='/APRR/Views/AwardEnquiryNotice.aspx';
                //        });", true);
                //}

            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                return;
            }



        }

        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00")
                {

                    //////ddlMV.SelectedIndex = 0;
                    ////ddlMV.ClearSelection();
                    ////lstLandPacel.Items.Clear();
                    ////////ddlMV.Items.Insert(0, new ListItem("Select", "0"));
                    txtLandParcel.Visible = false;
                    ddlLandParcel.Visible = false;
                    lstLandPacel.Visible = false;
                    lblsurvery.Visible = false;
                    lstAdd.Items.Clear();
                    lstAdd.Visible = false;
                    //ddlTime.SelectedIndex = 0;
                    txtplace.Text = "";
                    GetAwardEnquiryNoticeDetails(ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(), ddlPNID.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                }
                else
                {
                    ddlMV.ClearSelection();
                    lstAdd.DataSource = null;
                    lblDDDate.Text = "";
                    lblDDExtent.Text = "";
                    txtenquirydate.Text = "";
                    txtplace.Text = "";
                    ddlTime.SelectedIndex = 0;
                    lstAdd.Visible = false;
                    lstAdd.Items.Clear();

                }

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        protected void GetAwardEnquiryNoticeDetails(string ProjectID, string ReqNo, string PNID, string DDID, string LandType)
        {
            try
            {
                DataTable dtPub = new DataTable();
                DataSet dspub = new DataSet();
                UsersBAL objBal = new UsersBAL();
                dspub = objBal.Get_AwardEnquiryNoticeDetails(ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(), ddlPNID.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim());
                if (dspub.Tables[0].Rows.Count > 0)
                {
                    btnAdd.Visible = true;
                    //PN_Extent DateOf_PN   Enquiry_Date Enquiry_Time    Enquirt_Place
                    //,DeterminationOfMarketValueBy	Land_Parcel_SurveyNo	LandType

                    lblDDExtent.Text = dspub.Tables[0].Rows[0]["PN_Extent"].ToString();
                    lblDDDate.Text = dspub.Tables[0].Rows[0]["DateOf_PN"].ToString();
                    //txtenquirydate.Text = dspub.Tables[0].Rows[0]["Enquiry_Date"].ToString();
                    #region BindDetailsCode
                    //    rbtnlstAGNonAG.ClearSelection();
                    //    rbtnlstAGNonAG.SelectedValue = dspub.Tables[0].Rows[0]["LandType"].ToString();
                    //    string LandTypevalue = dspub.Tables[0].Rows[0]["LandType"].ToString();
                    //    //rbtnlstAGNonAG.ClearSelection();
                    //    rbtnlstAGNonAG.Items.FindByValue(LandTypevalue.ToString().Trim()).Selected = true;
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
                    //    ddlTime.ClearSelection();
                    //    BindTime();
                    //    if (!string.IsNullOrEmpty(dspub.Tables[0].Rows[0]["Enquiry_Time"].ToString().Trim()))
                    //    {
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

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlProjectName.SelectedIndex = 0;
            ddlreqNo.Items.Clear();
            ddlPNID.Items.Clear();
            ddlDDID.Items.Clear();
            ddlMV.ClearSelection();
            txtLandParcel.Visible = false;
            lstAdd.Items.Clear();
            lstAdd.Visible = false;
            ddlLandParcel.Visible = false;
            lstLandPacel.Visible = false;
            lblsurvery.Visible = false;
            ddlProjectName.SelectedIndex = 0;
            txtenquirydate.Text = "";
            txtplace.Text = "";
            lblDDDate.Text = "";
            lblDDExtent.Text = "";
            ddlTime.SelectedIndex = 0;
            txtCopy.Text = "";
            lstAdd.Items.Clear();
        }

    }
}












