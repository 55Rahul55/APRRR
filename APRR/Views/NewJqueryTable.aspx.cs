using BAL;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Script.Serialization;
using System.Data.SqlClient;
using DAL;
namespace APRR.Views
{
    public partial class NewJqueryTable : System.Web.UI.Page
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
                        //5   Agriculture CRR00001    202212000002    PN202212280002 DD202212280002

                        string DistID = "15", ProjectID = "CRR00003", RequisitionNo = "202212000001", PNID = "PN202212280001", DDID = "DD202212280001";
                        //string DistID = "5", ProjectID = "CRR00048", RequisitionNo = "202212000073", PNID = "PN202212120095", DDID = "DD202212120020";
                        //string DistID = "5", ProjectID = "CRR00069", RequisitionNo = "202212000108", PNID = "PN202212260140", DDID = "DD202212260078";
                        //5   Agriculture CRR00069    202212000108    PN202212260140 DD202212260078
                        //string DistID = "21", ProjectID = "CRR00060", RequisitionNo = "202212000107", PNID = "PN202212240139", DDID = "DD202212260077";
                        //21 CRR00060 202212000107 PN202212240139 DD202212260077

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


                        //BindLandParcelFinalValuation(DistID, ProjectID, RequisitionNo, PNID, DDID);
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        [WebMethod]
        public static string GetMVCurentDetails(Appendix1Dal.FinalClass inputparamJSON)
        {
            string jsonResult = "";

            try
            {
                

                JavaScriptSerializer js = new JavaScriptSerializer();
                string json = js.Serialize(inputparamJSON);
                Appendix1Dal.FinalClass sesdetails = new System.Web.Script.Serialization.JavaScriptSerializer().Deserialize<Appendix1Dal.FinalClass>(json);

                //sesDropdownBal objbal = new sesDropdownBal();
                Appendix1Bal objbal = new Appendix1Bal();

                
                DataTable dtMV = new DataTable();
                dtMV = objbal.GetMVDetails(sesdetails);
                //dt_sesdetailsupdate = objbal.updateSESdetails(RowId, sesdetails.ColumnID, sesdetails.Value, Userid);
                if (dtMV.Rows.Count > 0)
                {

                    //string msg = dt_sesdetailsupdate.Rows[0]["Msg"].ToString().Trim();

                    jsonResult = JsonConvert.SerializeObject(dtMV);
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

        //[WebMethod]
        //public static List<FinalValutionParams> GetFinalValDetails(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID)
        //{
        //    List<FinalValutionParams> lst = new List<FinalValutionParams>();
        //    string jsonResult = "";
        //    try
        //    {
        //        MenuBAL obj = new MenuBAL();
        //        DataTable dtValution = new DataTable();
        //        Appendix1Bal objbal = new Appendix1Bal();
        //        DataTable dtMV = new DataTable();
        //        dtMV = objbal.GetLandParcelWiseFinalMVValuation(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID);

        //        if (dtMV.Rows.Count > 0)
        //        {
        //            foreach (DataRow row in dtMV.Rows)
        //            {

        //                FinalValutionParams lstparams = new FinalValutionParams();
        //                //lstparams.Sno = dtMV.Rows[0]["IDK"].ToString();
        //                lstparams.RSNo = row["RSNo"].ToString();
        //                lstparams.Name_Address_IntrstedPersion = row["Name_Address_IntrstedPersion"].ToString();
        //                lstparams.Extent_Under_LA_Accress = row["Extent_Under_LA_Accress"].ToString();
        //                lstparams.Market_Value_Acre = row["Market_Value_Acre"].ToString();
        //                lstparams.Total_Market_Value = row["Total_Market_Value"].ToString();
        //                lstparams.Factor_Value = row["Factor_Value"].ToString();
        //                lstparams.Amount_Allowed_Trees = row["Amount_Allowed_Trees"].ToString();
        //                lstparams.Amount_Allowed_Structure = row["Amount_Allowed_Structure"].ToString();
        //                lstparams.Amount_Allowed_Crops = row["Amount_Allowed_Crops"].ToString();
        //                lstparams.Amount_Damages = row["Amount_Damages"].ToString();
        //                lstparams.Amount_Tenant = row["Amount_Tenant"].ToString();
        //                lstparams.Compensition_Property = row["Compensition_Property"].ToString();
        //                lstparams.Solatium = row["Solatium"].ToString();
        //                lstparams.Additional_Market_Values_12_Percentage = row["Additional_Market_Values_12_Percentage"].ToString();
        //                lstparams.Total_Compensition = row["Total_Compensition"].ToString();

        //                lst.Add(lstparams);
        //            }
        //        }
        //    }

        //    catch (Exception ex)
        //    {

        //        throw ex;
        //    }
        //    return lst;

        //}
    }

    //[WebMethod]
    //public static List<FinalValutionParams> GetFinalValDetails(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID)
    //{

    //    List<FinalValutionParams> lst = new List<FinalValutionParams>();
    //    string jsonResult = "";
    //    try
    //    {
    //        MenuBAL obj = new MenuBAL();
    //        DataTable dtValution = new DataTable();
    //        Appendix1Bal objbal = new Appendix1Bal();
    //        DataTable dtMV = new DataTable();
    //        dtMV = objbal.GetLandParcelWiseFinalMVValuation(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID);

    //        if (dtMV.Rows.Count > 0)
    //        {
    //            foreach (DataRow row in dtMV.Rows)
    //            {

    //                FinalValutionParams lstparams = new FinalValutionParams();
    //                lstparams.Sno = dtMV.Rows[0]["IDK"].ToString();
    //                lstparams.RSNo = row["RSNo"].ToString();
    //                lstparams.Name_Address_IntrstedPersion = row["Name_Address_IntrstedPersion"].ToString();
    //                lstparams.Extent_Under_LA_Accress = row["Extent_Under_LA_Accress"].ToString();
    //                lstparams.Market_Value_Acre = row["Market_Value_Acre"].ToString();
    //                lstparams.Total_Market_Value = row["Total_Market_Value"].ToString();
    //                lstparams.Factor_Value = row["Factor_Value"].ToString();
    //                lstparams.Amount_Allowed_Trees = row["Amount_Allowed_Trees"].ToString();
    //                lstparams.Amount_Allowed_Structure = row["Amount_Allowed_Structure"].ToString();
    //                lstparams.Amount_Allowed_Crops = row["Amount_Allowed_Crops"].ToString();
    //                lstparams.Amount_Damages = row["Amount_Damages"].ToString();
    //                lstparams.Amount_Tenant = row["Amount_Tenant"].ToString();
    //                lstparams.Compensition_Property = row["Compensition_Property"].ToString();
    //                lstparams.Solatium = row["Solatium"].ToString();
    //                lstparams.Additional_Market_Values_12_Percentage = row["Additional_Market_Values_12_Percentage"].ToString();
    //                lstparams.Total_Compensition = row["Total_Compensition"].ToString();

    //                lst.Add(lstparams);
    //                JavaScriptSerializer js = new JavaScriptSerializer();
    //                return js.Serialize(lst);
    //            }

    //        }

    //    }

    //    catch (Exception ex)
    //    {

    //        throw ex;
    //    }
    //    return lst;

    //}

    public class FinalClass
    {
        public string DistID { get; set; }
        public string ProjectID { get; set; }
        public string RequisitionNo { get; set; }
        public string PINID { get; set; }

        public string DDID { get; set; }
    }
    //[WebMethod]
    //public static string GetFinalValDetails(Appendix1Dal.FinalClass objFinal)
    //{
    //    List<FinalValutionParams> lst = new List<FinalValutionParams>();
    //    string jsonResult = "";
    //    try
    //    {
    //        //MenuBAL obj = new MenuBAL();
    //        DataTable dtValution = new DataTable();
    //        Appendix1Bal objbal = new Appendix1Bal();
    //        JavaScriptSerializer js = new JavaScriptSerializer();
    //        string json = js.Serialize(objFinal);
    //        Appendix1Dal.FinalClass objclass = new System.Web.Script.Serialization.JavaScriptSerializer().Deserialize<Appendix1Dal.FinalClass>(json);
    //        DataTable dtMV = new DataTable();
    //        dtMV = objbal.GetMVDetails(objFinal);

    //        if (dtMV.Rows.Count > 0)
    //        {
    //            //foreach (DataRow row in dtMV.Rows)
    //            //{

    //            //    FinalValutionParams lstparams = new FinalValutionParams();
    //            //    //lstparams.Sno = dtMV.Rows[0]["IDK"].ToString();
    //            //    lstparams.RSNo = row["RSNo"].ToString();
    //            //    lstparams.Name_Address_IntrstedPersion = row["Name_Address_IntrstedPersion"].ToString();
    //            //    lstparams.Extent_Under_LA_Accress = row["Extent_Under_LA_Accress"].ToString();
    //            //    lstparams.Market_Value_Acre = row["Market_Value_Acre"].ToString();
    //            //    lstparams.Total_Market_Value = row["Total_Market_Value"].ToString();
    //            //    lstparams.Factor_Value = row["Factor_Value"].ToString();
    //            //    lstparams.Amount_Allowed_Trees = row["Amount_Allowed_Trees"].ToString();
    //            //    lstparams.Amount_Allowed_Structure = row["Amount_Allowed_Structure"].ToString();
    //            //    lstparams.Amount_Allowed_Crops = row["Amount_Allowed_Crops"].ToString();
    //            //    lstparams.Amount_Damages = row["Amount_Damages"].ToString();
    //            //    lstparams.Amount_Tenant = row["Amount_Tenant"].ToString();
    //            //    lstparams.Compensition_Property = row["Compensition_Property"].ToString();
    //            //    lstparams.Solatium = row["Solatium"].ToString();
    //            //    lstparams.Additional_Market_Values_12_Percentage = row["Additional_Market_Values_12_Percentage"].ToString();
    //            //    lstparams.Total_Compensition = row["Total_Compensition"].ToString();

    //            //    lst.Add(lstparams);

    //            //}
    //            jsonResult = JsonConvert.SerializeObject(dtMV);

    //        }
    //        //JavaScriptSerializer js = new JavaScriptSerializer();
    //        //return js.Serialize(lst);


    //    }

    //    catch (Exception ex)
    //    {

    //        throw ex;
    //    }
    //    return jsonResult;
    //    //return lst;

    //}
    //[WebMethod]
    //public static string GetFinalValDetails(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID)
    //{
    //    List<FinalValutionParams> lst = new List<FinalValutionParams>();
    //    string jsonResult = "";
    //    try
    //    {
    //        //MenuBAL obj = new MenuBAL();
    //        DataTable dtValution = new DataTable();
    //        Appendix1Bal objbal = new Appendix1Bal();
    //        DataTable dtMV = new DataTable();
    //        dtMV = objbal.GetLandParcelWiseFinalMVValuation( DistID,  ProjectID,  RequisitionNo,  PINID,  DDID);
    //        if (dtMV.Rows.Count > 0)
    //        {
    //            foreach (DataRow row in dtMV.Rows)
    //            {

    //                FinalValutionParams lstparams = new FinalValutionParams();
    //                //lstparams.Sno = dtMV.Rows[0]["IDK"].ToString();
    //                lstparams.RSNo = row["RSNo"].ToString();
    //                lstparams.Name_Address_IntrstedPersion = row["Name_Address_IntrstedPersion"].ToString();
    //                lstparams.Extent_Under_LA_Accress = row["Extent_Under_LA_Accress"].ToString();
    //                lstparams.Market_Value_Acre = row["Market_Value_Acre"].ToString();
    //                lstparams.Total_Market_Value = row["Total_Market_Value"].ToString();
    //                lstparams.Factor_Value = row["Factor_Value"].ToString();
    //                lstparams.Amount_Allowed_Trees = row["Amount_Allowed_Trees"].ToString();
    //                lstparams.Amount_Allowed_Structure = row["Amount_Allowed_Structure"].ToString();
    //                lstparams.Amount_Allowed_Crops = row["Amount_Allowed_Crops"].ToString();
    //                lstparams.Amount_Damages = row["Amount_Damages"].ToString();
    //                lstparams.Amount_Tenant = row["Amount_Tenant"].ToString();
    //                lstparams.Compensition_Property = row["Compensition_Property"].ToString();
    //                lstparams.Solatium = row["Solatium"].ToString();
    //                lstparams.Additional_Market_Values_12_Percentage = row["Additional_Market_Values_12_Percentage"].ToString();
    //                lstparams.Total_Compensition = row["Total_Compensition"].ToString();

    //                lst.Add(lstparams);

    //            }

    //        }
    //        JavaScriptSerializer js = new JavaScriptSerializer();
    //        return js.Serialize(lst);
    //    }

    //    catch (Exception ex)
    //    {

    //        throw ex;
    //    }

    //    //return lst;

    //}

    //[WebMethod]
    //public static string GetFinalValDetails(string DistID, string ProjectID, string RequisitionNo, string PNID, string DDID)
    //{
    //    List<FinalValutionParams> lst = new List<FinalValutionParams>();
    //    string jsonResult = "";
    //    try
    //    {
    //        MenuBAL obj = new MenuBAL();
    //        DataTable dtValution = new DataTable();
    //        Appendix1Bal objbal = new Appendix1Bal();
    //        DataTable dtMV = new DataTable();
    //        dtMV = objbal.GetLandParcelWiseFinalMVValuation(DistID, ProjectID, RequisitionNo, PNID, DDID);

    //        if (dtMV.Rows.Count > 0)
    //        {
    //            foreach (DataRow row in dtMV.Rows)
    //            {

    //                FinalValutionParams lstparams = new FinalValutionParams();
    //                //lstparams.Sno = dtMV.Rows[0]["IDK"].ToString();
    //                lstparams.RSNo = row["RSNo"].ToString();
    //                lstparams.Name_Address_IntrstedPersion = row["Name_Address_IntrstedPersion"].ToString();
    //                lstparams.Extent_Under_LA_Accress = row["Extent_Under_LA_Accress"].ToString();
    //                lstparams.Market_Value_Acre = row["Market_Value_Acre"].ToString();
    //                lstparams.Total_Market_Value = row["Total_Market_Value"].ToString();
    //                lstparams.Factor_Value = row["Factor_Value"].ToString();
    //                lstparams.Amount_Allowed_Trees = row["Amount_Allowed_Trees"].ToString();
    //                lstparams.Amount_Allowed_Structure = row["Amount_Allowed_Structure"].ToString();
    //                lstparams.Amount_Allowed_Crops = row["Amount_Allowed_Crops"].ToString();
    //                lstparams.Amount_Damages = row["Amount_Damages"].ToString();
    //                lstparams.Amount_Tenant = row["Amount_Tenant"].ToString();
    //                lstparams.Compensition_Property = row["Compensition_Property"].ToString();
    //                lstparams.Solatium = row["Solatium"].ToString();
    //                lstparams.Additional_Market_Values_12_Percentage = row["Additional_Market_Values_12_Percentage"].ToString();
    //                lstparams.Total_Compensition = row["Total_Compensition"].ToString();

    //                lst.Add(lstparams);

    //            }

    //        }
    //        JavaScriptSerializer js = new JavaScriptSerializer();
    //        return js.Serialize(lst);
    //    }

    //    catch (Exception ex)
    //    {

    //        throw ex;
    //    }

    //    //return lst;

    //}
}


