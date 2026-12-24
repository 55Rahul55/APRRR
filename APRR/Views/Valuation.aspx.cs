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
using System.Web.Script.Serialization;
using Newtonsoft.Json;

namespace APRR.Views
{
    public partial class Valuation : System.Web.UI.Page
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

                        string DistID = "5", ProjectID = "CRR00048", RequisitionNo = "202212000073", PNID = "PN202212120095", DDID = "DD202212120020";

                        //string DistID = "7", ProjectID = "CRR00034", RequisitionNo = "202212000049", PNID = "PN202212100075", DDID = "DD202212120006";
                        //string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";
                        if (Session["MV"] != null)
                        {
                            string[] ary = Session["MV"].ToString().Split('|');
                            if (ary.Length > 0)
                            {
                                DistID = portalUser.District_ID;
                                ProjectID = ary[0];
                                hdnProjectID.Value = ProjectID;
                                RequisitionNo = ary[1];
                                PNID = ary[2];
                                DDID = ary[3];
                            }
                        }

                        BindDistricts();

                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(DistID).Selected = true;
                        ddlDistrict.Enabled = false;

                        Appendix1Bal objbal = new Appendix1Bal();

                        #region " Projects "
                        DataTable dtProjects = new DataTable();
                        ddlProjectName.Items.Clear();
                        if (portalUser != null)
                        {
                            dtProjects = objbal.GetProjectsAward(hfuserid.Value.Trim(), portalUser.District_ID.Trim());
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
                            dtRenNo = objbal.GetRequisitionNoAward(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), portalUser.District_ID.Trim());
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
                            dtPN = objbal.GetPNIDAward(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), portalUser.District_ID.Trim());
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
                            dtDD = objbal.GetDDAward(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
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


                        BindLandParcelFinalValuation(DistID, ProjectID, RequisitionNo, PNID, DDID);
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }


        public void BindDistricts()
        {

            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        public void BindLandParcelFinalValuation(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();


                DataTable dtMV = new DataTable();

                dtMV = objbal.GetLandParcelWiseFinalMVValuation(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID);

                if (dtMV.Rows.Count > 0)
                {
                    for (int i = 0; i < dtMV.Rows.Count; i++)
                    {
                        string SurveyNo = "";
                        SurveyNo = dtMV.Rows[i]["RSNo"].ToString();
                        hdnStatus.Value = SurveyNo;
                    }
                    //grdFinalVal.DataSource = dtMV;
                    //grdFinalVal.DataBind();


                }

                DataTable dtSurveyNo = new DataTable();
                ddlSurveyNo.Items.Clear();
                dtSurveyNo = objbal.GetSurveyNoAward(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID.Trim());
                if (dtSurveyNo.Rows.Count > 0)
                {
                    ddlSurveyNo.DataSource = dtSurveyNo;
                    ddlSurveyNo.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                    ddlSurveyNo.DataValueField = "IDK";
                    ddlSurveyNo.DataBind();
                }
                ddlSurveyNo.Items.Insert(0, new ListItem("Select", ""));
                ddlSurveyNo.ClearSelection();
                ddlSurveyNo.Items.FindByText(hdnStatus.Value).Selected = true;
                ddlSurveyNo.Enabled = false;




            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        //protected void grdFinalVal_PreRender(object sender, EventArgs e)
        //{

        //    try
        //    {
        //        if (grdFinalVal.Rows.Count > 0)
        //        {
        //            grdFinalVal.UseAccessibleHeader = true;
        //            grdFinalVal.HeaderRow.TableSection = TableRowSection.TableHeader;
        //            grdFinalVal.FooterRow.TableSection = TableRowSection.TableFooter;

        //        }
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}


        [WebMethod]
        public static string GetValuationDetails(Valuationparams inputparamJSON)
        {
            string jsonResult = "";
            try
            {
                DataTable dtValution = new DataTable();
                JavaScriptSerializer js = new JavaScriptSerializer();
                string json = js.Serialize(inputparamJSON);
                Valuationparams objparam = new System.Web.Script.Serialization.JavaScriptSerializer().Deserialize<Valuationparams>(json);
                UsersBAL obj = new UsersBAL();
                dtValution = obj.GetFinalMVValuation(objparam);

                if (dtValution.Rows.Count > 0)
                {
                    jsonResult = JsonConvert.SerializeObject(dtValution);
                    jsonResult.Replace(@"\", string.Empty);


                }

            }
            catch (Exception ex)
            {

                jsonResult = JsonConvert.SerializeObject(ex.Message.ToString());
                jsonResult.Replace(@"\", string.Empty);
            }
            return jsonResult;
        }
    }
}
