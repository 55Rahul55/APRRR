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
    public partial class LandParcelwiseMV : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //exec Get_Determinaion_MV '15','CRR00041','202212000056','PN202212080073','20'
            try
            {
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

                        //string DistID = "5", ProjectID = "CRR00041", RequisitionNo = "202212000056", PNID = "PN202212080073", DDID = "20";
                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "",LandParcelSurveyNo="";
                        if (Session["MV"] != null)
                        {
                            string[] ary = Session["MV"].ToString().Split('|');
                            if (ary.Length > 0)
                            {
                                //DistID = portalUser.District_ID;
                                ProjectID = ary[0];
                                hdnProjectID.Value = ProjectID;
                                RequisitionNo = ary[1];
                                PNID = ary[2];
                                DDID = ary[3];
                                lblAGNonAG.Text = ary[4];
                                lblLandParcel.Text = ary[5];
                                LandParcelSurveyNo = ary[6];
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
                            DistID= dtDist.Rows[0]["DistrictID"].ToString().Trim();
                        }

                        #endregion

                        BindDeterminationofMV(DistID, ProjectID, RequisitionNo, PNID, DDID, LandParcelSurveyNo, LandType);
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
        public void BindDeterminationofMV(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID,string Land_Parcel_SurveyNo,string LandType)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsMV = new DataSet();
                DataTable dtMV = new DataTable();
                DataTable dtMVChild = new DataTable();
                dsMV = objbal.GetDeterminationofMVAward(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID, Land_Parcel_SurveyNo, LandType);

                if (dsMV.Tables.Count > 0)
                {
                    dtMV = dsMV.Tables[0]; //MV_Flag1,MV_Flag2 ,MV_Flag3

                    //rdBtnA.ClearSelection();
                    //if (!string.IsNullOrEmpty(dtMV.Rows[0]["MV_Flag1"].ToString()))
                    //{
                    //    rdBtnA.Items.FindByValue(dtMV.Rows[0]["MV_Flag1"].ToString()).Selected = true;
                    //}

                    //rdBtnB.ClearSelection();
                    //if (!string.IsNullOrEmpty(dtMV.Rows[0]["MV_Flag2"].ToString()))
                    //{
                    //    rdBtnB.Items.FindByValue(dtMV.Rows[0]["MV_Flag2"].ToString()).Selected = true;
                    //}

                    //rdBtnC.ClearSelection();
                    //if (!string.IsNullOrEmpty(dtMV.Rows[0]["MV_Flag3"].ToString()))
                    //{
                    //    rdBtnC.Items.FindByValue(dtMV.Rows[0]["MV_Flag3"].ToString()).Selected = true;
                    //}

                }
                if (dsMV.Tables.Count > 1)
                {
                    dtMVChild = dsMV.Tables[1];
                    ViewState["MVChild"] = dtMVChild;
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

                    txtSurveyNo.Text = dtMV.Rows[0]["Land_Parcel_SurveyNo"].ToString();
                    txtExtent.Text = dtMV.Rows[0]["ExtentAccres"].ToString();
                    txtPublicationDate.Text = dtMV.Rows[0]["PN_Date"].ToString();



                }

                grdSale.DataSource = dtMVChild;
                grdSale.DataBind();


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

        protected void grdSale_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {

                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblStatus = e.Row.FindControl("lblStatus") as Label;
                    hdnStatus.Value = lblStatus.ToString();
                    Label IDK = e.Row.FindControl("lblIDK") as Label;
                    hdnIDK.Value = IDK.ToString();

                    if (lblStatus.Text.Trim() == "1")
                    {
                        //e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#ca7eff");
                        //e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#ffad96");
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#2ecc71");
                        //e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#5dcb88");
                        //e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#58adb9");
                        //e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#67bf2");
                    }
                    else if (lblStatus.Text.Trim() == "2")
                    {
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#ff7675");
                        //e.Row.ForeColor = System.Drawing.Color.Red;
                    }
                    else
                    {
                        //e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#964B00");
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#C4A484");
                    }
                }
            }
            catch (Exception)
            {


                throw;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                System.Threading.Thread.Sleep(5000);
                Appendix1Dal.LandParcelMVParams objParams = new Appendix1Dal.LandParcelMVParams();
                Appendix1Dal objDal = new Appendix1Dal();
                Appendix1Bal objbal = new Appendix1Bal();
                #region GetDB       Values
                DataTable dtMVChild = new DataTable();

                if (ViewState["MVChild"] != null)
                {
                    DataTable dtGetChild = ViewState["MVChild"] as DataTable;
                    if (dtGetChild.Rows.Count > 0)
                    {
                        dtMVChild.Columns.AddRange(new DataColumn[2] {
                            new DataColumn("IDK"), new DataColumn("Status")
                        });

                        for (int i = 0; i < dtGetChild.Rows.Count; i++)
                        {
                            string IDK = "";
                            string Status = "";
                            IDK = dtGetChild.Rows[i]["IDK"].ToString();
                            Status = dtGetChild.Rows[i]["Status"].ToString();

                            dtMVChild.Rows.Add(IDK, Status);

                        }
                    }
                }
                #endregion
                objParams.Extent = txtExtent.Text.Trim();

                string PNDate = "";
                if (!string.IsNullOrEmpty(txtPublicationDate.Text))
                {
                    string[] strary = txtPublicationDate.Text.Split('/');
                    if (strary.Length > 0)
                    {
                        PNDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                    }
                }
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('"+ PNDate + "');", true);

                objParams.DateOfPublication = PNDate;// txtPublicationDate.Text.Trim();
                objParams.FlagRadio1 = "";// rdBtnA.SelectedValue.Trim();
                objParams.FlagRadio2 = "";// rdBtnB.SelectedValue.Trim();
                objParams.FlagRadio3 = "";// rdBtnC.SelectedValue.Trim();
                objParams.ProjectID = hdnProjectID.Value.Trim();
                //objParams.ProjectID = ddlProjectName.SelectedValue.Trim();
                objParams.RequisitionNo = ddlReqNo.SelectedValue.Trim();
                objParams.PNID = ddlPN.SelectedValue.Trim();
                objParams.DDID = ddlDDID.SelectedValue.Trim();
                objParams.CreatedBy = hfuserid.Value.Trim();
                objParams.LandParcelDetailsStatusIDK = dtMVChild;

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

                    int result = objDal.UpdateLandParcelMV(objParams);
                    if (result > 0)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Details Saved',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/LandParcelwiseFinalMV.aspx';
                        });", true);
                    }
                }
                else
                {
                    //string MV = ddlProjectName.SelectedValue + "|" + ddlReqNo.SelectedValue + "|" + ddlPN.SelectedValue + "|" + ddlDDID.SelectedValue + "|" + rbtnlstAGNonAG.SelectedItem.Text + "|" + ddlMV.SelectedItem.Text;
                    //Session["MV"] = MV;
                    
                    Response.Redirect("/APRR/Views/LandParcelwiseFinalMV.aspx");
                    
                }

            }
            catch (Exception ex)
            {

                throw ex;
            }

        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            try
            {
                Session["PageFrom"] = "grid";
                string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";
                if (Session["MV"] != null)
                {
                    string[] ary = Session["MV"].ToString().Split('|');
                    if (ary.Length > 0)
                    {
                        
                        ProjectID = ary[0];
                        hdnProjectID.Value = ProjectID;
                        RequisitionNo = ary[1];
                        PNID = ary[2];
                        DDID = ary[3];
                        lblAGNonAG.Text = ary[4];
                        lblLandParcel.Text = ary[5];
                    }
                }

                string values = ProjectID + "|" + RequisitionNo + "|" + PNID + "|" + DDID + "|" + lblLandParcel.Text + "|" +
                    txtSurveyNo.Text.Trim()+"|"+ lblAGNonAG.Text+"|"+"new";
                Response.Redirect("DeterminationofMV.aspx?" + QStringEncDecrypt.Encrypt(values));
                //Response.Redirect("/APRR/Views/DeterminationofMV.aspx?" + QStringEncDecrypt.Encrypt(values));s
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}
//public void StaticLandParcel()
//{
//    //<% --Sl.No  R.S No  Type of land Extent in Acres Reg.Date(pn - 3 Years)  Doc.No / Year Doc.Type(Sale / agreement)  sale extent in Acres sale value Sale value per Acre Accepted/ Discounted    Remarks if it is Discounted--%>
//    DataTable dtParcel = new DataTable();
//    dtParcel.Columns.AddRange(new DataColumn[9] { new DataColumn("RSNo"), new DataColumn("Typeofland"),
//        new DataColumn("ExtentinAcres"), new DataColumn("RegDate"), new DataColumn("DocNo"),
//        new DataColumn("DocType"), new DataColumn("SaleextentinAcres"),
//        new DataColumn("Salevalue"), new DataColumn("SalevalueperAcre") });
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    dtParcel.Rows.Add("Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test", "Test");
//    grdSale.DataSource = dtParcel;
//    grdSale.DataBind();

//}