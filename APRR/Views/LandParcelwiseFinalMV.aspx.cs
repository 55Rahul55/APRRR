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
using System.Xml;
using System.Net;
using System.Web.Services;
using BAL;
using DAL;
using System.Diagnostics;
using APRR.Utillities;

namespace APRR.Views
{
    public partial class LandParcelwiseFinalMV : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //exec Get_Determinaion_MV '15','CRR00041','202212000056','PN202212080073','20'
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
                        }

                        //string DistID = "7", ProjectID = "CRR00034", RequisitionNo = "202212000049", PNID = "PN202212100075", DDID = "DD202212120006";
                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";
                        if (Session["MV"] != null)
                        {
                            string[] ary = Session["MV"].ToString().Split('|');
                            if (ary.Length > 0)
                            {
                                //DistID = portalUser.District_ID;
                                ProjectID = ary[0];
                                RequisitionNo = ary[1];
                                PNID = ary[2];
                                DDID = ary[3];
                                lblAGNonAG.Text = ary[4];
                                lblLandParcel.Text = ary[5];
                                txtSurveyNo.Text = ary[6];
                            }
                        }

                        //BindDistricts();
                        Appendix1Bal objbal = new Appendix1Bal();
                        
                        //ddlDistrict.ClearSelection();
                        //ddlDistrict.Items.FindByValue(DistID).Selected = true;
                        //ddlDistrict.Enabled = false;

                        //Appendix1Bal objbal = new Appendix1Bal();

                        #region " Projects "
                        DataTable dtProjects = new DataTable();
                        ddlProjectName.Items.Clear();
                        if (portalUser != null)
                        {
                            dtProjects = objbal.GetProjectsAward(hfuserid.Value.Trim(), "");
                            if (dtProjects.Rows.Count > 0)
                            {
                                ddlProjectName.DataSource = dtProjects;
                                ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                                ddlProjectName.DataValueField = "ProjectID";
                                ddlProjectName.DataBind();
                            }
                        }
                        ddlProjectName.Items.Insert(0, new ListItem("Select", ""));
                        ddlProjectName.ClearSelection();
                        ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                        ddlProjectName.Enabled = false;
                        #endregion

                        #region " Req No "
                        DataTable dtRenNo = new DataTable();
                        ddlReqNo.Items.Clear();
                        if (portalUser != null)
                        {
                            dtRenNo = objbal.GetRequisitionNoAward(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), "");
                            if (dtRenNo.Rows.Count > 0)
                            {
                                ddlReqNo.DataSource = dtRenNo;
                                ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                                ddlReqNo.DataValueField = "Registration_ID";
                                ddlReqNo.DataBind();
                            }
                        }
                        ddlReqNo.Items.Insert(0, new ListItem("Select", ""));
                        ddlReqNo.ClearSelection();
                        ddlReqNo.Items.FindByValue(RequisitionNo).Selected = true;
                        ddlReqNo.Enabled = false;
                        #endregion

                        #region " PN No "
                        DataTable dtPN = new DataTable();
                        ddlPN.Items.Clear();
                        if (portalUser != null)
                        {
                            dtPN = objbal.GetPNIDAward(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), "");
                            if (dtPN.Rows.Count > 0)
                            {
                                ddlPN.DataSource = dtPN;
                                ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                                ddlPN.DataValueField = "PNID";
                                ddlPN.DataBind();
                            }
                        }
                        ddlPN.Items.Insert(0, new ListItem("Select", ""));
                        ddlPN.ClearSelection();
                        ddlPN.Items.FindByValue(PNID).Selected = true;
                        ddlPN.Enabled = false;
                        #endregion

                        #region " DD No "
                        DataTable dtDD = new DataTable();
                        ddlDDID.Items.Clear();
                        if (portalUser != null)
                        {
                            dtDD = objbal.GetDDAward("", ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                        ddlPN.SelectedValue.Trim());
                            if (dtDD.Rows.Count > 0)
                            {
                                ddlDDID.DataSource = dtDD;
                                ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                                ddlDDID.DataValueField = "DDID";
                                ddlDDID.DataBind();
                            }
                        }
                        ddlDDID.Items.Insert(0, new ListItem("Select", ""));
                        ddlDDID.ClearSelection();
                        ddlDDID.Items.FindByValue(DDID).Selected = true;
                        ddlDDID.Enabled = false;
                        #endregion

                        BindMultFactor();

                        string LandType = "1";
                        if (lblAGNonAG.Text.Trim() == "Non Agriculture")
                        {
                            LandType = "2";
                        }

                        #region " DistID "
                        //Appendix1Bal objbal = new Appendix1Bal();
                        DataTable dtDist = new DataTable();
                        dtDist = objbal.GetDistIDByUserID(ddlReqNo.SelectedValue.Trim());
                        ViewState["DistID"] = "";
                        if (dtDist.Rows.Count > 0)
                        {
                            ViewState["DistID"] = dtDist.Rows[0]["DistrictID"].ToString().Trim();
                            DistID = dtDist.Rows[0]["DistrictID"].ToString().Trim();
                        }

                        #endregion

                        BindDeterminationofMV(DistID, ProjectID, RequisitionNo, PNID, DDID,txtSurveyNo.Text.Trim(), LandType);

                        
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        //public void BindDistricts()
        //{
        //    UsersBAL objbal = new UsersBAL();
        //    DataTable dtDist = new DataTable();
        //    ddlDistrict.Items.Clear();
        //    try
        //    {
        //        dtDist = objbal.Get_Districts();
        //        if (dtDist.Rows.Count > 0)
        //        {
        //            ddlDistrict.DataSource = dtDist;
        //            ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
        //            ddlDistrict.DataValueField = "DistID";
        //            ddlDistrict.DataBind();
        //        }
        //        ddlDistrict.Items.Insert(0, new ListItem("Select", ""));

        //    }
        //    catch (Exception ex)
        //    {


        //    }

        //}

        public void BindMultFactor()
        {
            Appendix1Bal objbal = new Appendix1Bal();
            DataTable dtMF = new DataTable();
            ddlMultiplicationFactor.Items.Clear();
            try
            {
                dtMF = objbal.GetMultiplicationFactorAward();
                if (dtMF.Rows.Count > 0)
                {
                    ddlMultiplicationFactor.DataSource = dtMF;
                    ddlMultiplicationFactor.DataTextField = "Name"; //ID, Name, Factor_Value	
                    ddlMultiplicationFactor.DataValueField = "ID";
                    ddlMultiplicationFactor.DataBind();
                }
                ddlMultiplicationFactor.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }
        public void BindDeterminationofMV(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID,string Land_Parcel_SurveyNo,string LandType)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsMV = new DataSet();
                DataTable dtMV = new DataTable();
                DataTable dtMVChild = new DataTable();
                dsMV = objbal.GetDeterminationofFinalMVAward(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID, Land_Parcel_SurveyNo, LandType);

                if (dsMV.Tables.Count > 0)
                {
                    dtMV = dsMV.Tables[0];
                    //AverageSalePrice,MarketValueSpecified,Consent_Flag,Consent_Amount,Finel_Market_Value,Multiplication_Factor 

                    //ddlEnterMV.ClearSelection();
                    //ddlEnterMV.Items.FindByValue(dtMV.Rows[0]["MarketValueSpecified"].ToString()).Selected=true;

                    //txtEnterMV.Text = dtMV.Rows[0]["MarketValueSpecified"].ToString();
                    rbtnlstYesNo.ClearSelection();
                    //rbtnlstYesNo.Items.FindByValue(dtMV.Rows[0]["Consent_Flag"].ToString());
                    rbtnlstYesNo.SelectedValue = dtMV.Rows[0]["Consent_Flag"].ToString().Trim();
                    txtAmount.Text= dtMV.Rows[0]["Consent_Amount"].ToString();
                    lblDeterminedMV.Text = dtMV.Rows[0]["Finel_Market_Value"].ToString();
                    hdnDeterminedMV.Value = dtMV.Rows[0]["Finel_Market_Value"].ToString();

                    //BindMultFactor();

                    ddlMultiplicationFactor.ClearSelection();
                    if (!string.IsNullOrEmpty(dtMV.Rows[0]["Multiplication_Factor"].ToString()))
                    {
                        ddlMultiplicationFactor.Items.FindByValue(dtMV.Rows[0]["Multiplication_Factor"].ToString().Trim()).Selected = true;
                    }

                    //Support_DOC_Filepath
                    //ddlEnterMV.ClearSelection();
                    txtEnterMV.Text = "";
                    if (!string.IsNullOrEmpty(dtMV.Rows[0]["MarketValueSpecified"].ToString()))
                    {
                        string MVValue = dtMV.Rows[0]["MarketValueSpecified"].ToString().Trim();

                        string MV = MVValue.Substring(0, MVValue.Length - 3);
                        txtEnterMV.Text = MV;
                        //ddlEnterMV.Items.FindByValue(MV).Selected = true;
                    }

                    if (!string.IsNullOrEmpty(dtMV.Rows[0]["Support_DOC_Filepath"].ToString()))
                    {
                        hlSupportDoc.Visible = true;
                        txtSupportDocFilepath.Value = dtMV.Rows[0]["Support_DOC_Filepath"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtMV.Rows[0]["Support_DOC_Filepath"].ToString().Trim());

                        hlSupportDoc.NavigateUrl = url1;
                    }

                    if (!string.IsNullOrEmpty(dtMV.Rows[0]["State_Dist_Proceding_Filepath"].ToString()))
                    {
                        hlproceedingsDoc.Visible = true;
                        hdnproceedingsDocFilepath.Value = dtMV.Rows[0]["State_Dist_Proceding_Filepath"].ToString();
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtMV.Rows[0]["State_Dist_Proceding_Filepath"].ToString().Trim());

                        hlproceedingsDoc.NavigateUrl = url1;
                    }

                    //State_Dist_Proceding_Filepath
                }
                if (dsMV.Tables.Count > 1)
                {
                    dtMVChild = dsMV.Tables[1];
                }

                if (dtMV.Rows.Count > 0)
                {
                    //DistrictID	DistName	LandType	Land_Parcel_SurveyNo	ExtentAccres	PN_Date

                    string SurveyNo = "";
                    SurveyNo = dtMV.Rows[0]["Land_Parcel_SurveyNo"].ToString();
                    DataTable dtSurveyNo = new DataTable();
                    //ddlSurveyNo.Items.Clear();
                    //dtSurveyNo = objbal.GetSurveyNoAward(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim());
                    //if (dtSurveyNo.Rows.Count > 0)
                    //{
                    //    ddlSurveyNo.DataSource = dtSurveyNo;
                    //    ddlSurveyNo.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                    //    ddlSurveyNo.DataValueField = "IDK";
                    //    ddlSurveyNo.DataBind();
                    //}
                    //ddlSurveyNo.Items.Insert(0, new ListItem("Select", ""));
                    //ddlSurveyNo.ClearSelection();
                    //ddlSurveyNo.Items.FindByText(SurveyNo).Selected = true;
                    //ddlSurveyNo.Enabled = false;
                    //txtSurveyNo.Text = dtMV.Rows[0]["Land_Parcel_SurveyNo"].ToString();
                    txtExtent.Text = dtMV.Rows[0]["ExtentAccres"].ToString();
                    txtPublicationDate.Text = dtMV.Rows[0]["PN_Date"].ToString();



                }

                grdSale.DataSource = dtMVChild;
                grdSale.DataBind();

                lblSurveyNo.Text = txtSurveyNo.Text;

                //lblAverage.Text = (TotSaleVal / TotSaleExtent).ToString("0.00");// "C").Remove(0, 1).Replace(',',' ').Trim();

                lblAverage.Text = (TotSaleValPerAcre / dtMVChild.Rows.Count).ToString("0.00");
                //
            }
            catch (Exception)
            {

                throw;
            }
        }
        

        protected void grdSale_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (grdSale.Rows.Count > 0)
                {
                    grdSale.UseAccessibleHeader = true;
                    grdSale.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdSale.FooterRow.TableSection = TableRowSection.TableFooter;

                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        

        //protected void txtAmount_TextChanged(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        decimal averageValue = Convert.ToDecimal(lblAverage.Text); //1
        //        decimal MV = Convert.ToDecimal(txtEnterMV.Text); //2
        //        decimal amount = Convert.ToDecimal(txtAmount.Text); //3

        //        decimal DeterminedMV = 0;

        //        if (averageValue>MV)
        //        {
        //            if (averageValue> amount)
        //            {
        //                DeterminedMV = averageValue;

        //            }
        //            else
        //            {
        //                DeterminedMV = amount;
        //            }
        //        }
        //        else if (MV>amount)
        //        {
        //            DeterminedMV = MV;
        //        }
        //        else
        //        {
        //            DeterminedMV = amount;
        //        }

        //        lblDeterminedMV.Text = DeterminedMV.ToString();

        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        

        //protected void rbtnlstYesNo_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        txtAmount.Text = "0";
        //        txtAmount.ReadOnly = true;
        //        lblDeterminedMV.Text = "";
        //        if (rbtnlstYesNo.SelectedValue.Trim()=="Yes")
        //        {
        //            txtAmount.ReadOnly = false;
        //            txtAmount.Text = "";
                    
        //        }
        //        else
        //        {
        //            decimal averageValue = Convert.ToDecimal(lblAverage.Text); //1
        //            decimal MV = Convert.ToDecimal(txtEnterMV.Text); //2

        //            if (averageValue>MV)
        //            {
        //                lblDeterminedMV.Text = averageValue.ToString();
        //            }
        //            else
        //            {
        //                lblDeterminedMV.Text = MV.ToString();
        //            }
        //        }

        //    }
        //    catch (Exception)
        //    {
        //        throw;
        //    }
        //}


        decimal TotSaleExtent = 0, TotSaleVal = 0, TotSaleValPerAcre = 0;
        protected void grdSale_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {

                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    TotSaleExtent += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Sale_Extent_Accres"));
                    TotSaleVal += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Sale_Value"));
                    TotSaleValPerAcre += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Sale_Value_Per_Acre"));
                }

                if (e.Row.RowType == DataControlRowType.Footer)
                {
                    Label lblTotalSale_Extent_Accres = (Label)e.Row.FindControl("lblTotalSale_Extent_Accres");
                    lblTotalSale_Extent_Accres.Text = TotSaleExtent.ToString();

                    Label lblTotalSale_Value = (Label)e.Row.FindControl("lblTotalSale_Value");
                    lblTotalSale_Value.Text = TotSaleVal.ToString();

                    Label lblTotalSale_Value_Per_Acre = (Label)e.Row.FindControl("lblTotalSale_Value_Per_Acre");
                    lblTotalSale_Value_Per_Acre.Text = TotSaleValPerAcre.ToString();
                }
            }
            catch (Exception)
            {


                throw;
            }
        }

        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["AwardDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + filetype + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileNameWithoutExtension(file.FileName);
                String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret + dt + Path.GetExtension(file.FileName);
                file.SaveAs(pathsave);
            }

            return pathsave;

        }
        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            try
            {
                System.Threading.Thread.Sleep(5000);
                Appendix1Dal appendix1 = new Appendix1Dal();

                appendix1.DistrictID = ViewState["DistID"].ToString();// ddlDistrict.SelectedValue.Trim();
                appendix1.ProjectID = ddlProjectName.SelectedValue.Trim();
                appendix1.RequisitionNo = ddlReqNo.SelectedValue.Trim();
                appendix1.PNID = ddlPN.SelectedValue.Trim();
                appendix1.DD_Id = ddlDDID.SelectedValue.Trim();
                appendix1.AverageSalePrice = lblAverage.Text.Trim();
                appendix1.MarketValueSpecified = txtEnterMV.Text;// ddlEnterMV.SelectedValue.Trim();
                //string YesNo = "N";
                //if (rbtnlstYesNo.SelectedValue.Trim() == "Yes")
                //{
                //    YesNo = "Y";
                //}
                appendix1.Consent_Flag = rbtnlstYesNo.SelectedValue.Trim();
                appendix1.Consent_Amount = txtAmount.Text.Trim();
                appendix1.Final_MarketValue = hdnDeterminedMV.Value;// lblDeterminedMV.Text.Trim();
                appendix1.Multiplication_Factor = ddlMultiplicationFactor.SelectedValue;
                appendix1.Create_By = hfuserid.Value.Trim();


                //Support_DOC_Filepath
                if (flSupportDoc.HasFile)
                {
                    appendix1.Support_DOC_Filepath = savefile(lblAGNonAG.Text + "\\FinalMV", flSupportDoc);
                }
                else if (!string.IsNullOrEmpty(txtSupportDocFilepath.Value))
                {
                    appendix1.Support_DOC_Filepath = txtSupportDocFilepath.Value;
                }

                if (flproceedingsDoc.HasFile)
                {
                    appendix1.State_Dist_Proceding_Filepath = savefile(lblAGNonAG.Text + "\\FinalMV", flproceedingsDoc);
                }
                else if (!string.IsNullOrEmpty(hdnproceedingsDocFilepath.Value))
                {
                    appendix1.State_Dist_Proceding_Filepath = hdnproceedingsDocFilepath.Value;
                }

                //

                Appendix1Bal objbal = new Appendix1Bal();

                string SubmissionFlag = "N";
                #region " Check Submission Flag "
                //Appendix1Bal objbal = new Appendix1Bal();

                string LandType = "1";
                if (lblAGNonAG.Text.Trim() == "Non Agriculture")
                {
                    LandType = "2";
                }

                DataTable dtDetails = new DataTable();

                dtDetails = objbal.GetMVSubmissionFlag("", ddlProjectName.SelectedValue.Trim(),
                    ddlReqNo.SelectedValue.Trim(), ddlPN.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim(), txtSurveyNo.Text.Trim(), LandType);


                if (dtDetails.Rows.Count > 0)
                {
                    SubmissionFlag = dtDetails.Rows[0]["Confirmation_Flag"].ToString().Trim();

                }


                #endregion
                if (SubmissionFlag.Trim() == "N")
                {
                    int result = objbal.UpdateLandPacelFinalMV(appendix1);
                    if (result > 0)
                    {
                        //string MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" + ddlDDID.SelectedValue+"|"+ lblAGorNonAG.Text;
                        //Session["MV"] = MV;

                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Details Saved',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/LandParcelwiseFinalValuation.aspx';
                        });", true);



                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Determination of Market value details Saved Successfully','success');", true);


                    }
                }
                else
                {
                    //string MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" + ddlDDID.SelectedValue + "|" + rbtnlstAGNonAG.SelectedItem.Text + "|" + ddlMV.SelectedItem.Text;
                    //Session["MV"] = MV;

                    Response.Redirect("/APRR/Views/LandParcelwiseFinalValuation.aspx");

                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Redirect("LandParcelwiseMV.aspx");
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}