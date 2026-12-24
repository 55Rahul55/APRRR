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
    public partial class Testsample : System.Web.UI.Page
    {
        //string did = "00";
        //string Projectid = "00";
        protected void Page_Load(object sender, EventArgs e)
        {

            try
            {

                // Page.MaintainScrollPositionOnPostBack = true;
                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //  string ProjectID = portalUser.ProjectID;
                        //string DistID = portalUser.District_ID;
                        //BindDistricts();
                        //  BindProjects(did);
                        //Bindgrid("0", "0");
                    }


                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }

        }

        public void BindDistricts()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();

                DataTable dtDist = new DataTable();
                //ddlDistrict.Items.Clear();

                //dtDist = objbal.GetDistricts();
                //if (dtDist.Rows.Count > 0)
                //{
                //    ddlDistrict.DataSource = dtDist;
                //    ddlDistrict.DataTextField = "DistName"; // DistID	DistName
                //    ddlDistrict.DataValueField = "DistID";
                //    ddlDistrict.DataBind();
                //}
                //ddlDistrict.Items.Insert(0, new ListItem("-- ALL --", "0"));
                //ddlProject.Items.Insert(0, new ListItem("-- ALL --", "0"));

            }
            catch (Exception)
            {

                throw;
            }
        }

        [WebMethod]
        public static string Get_Districts()
        {
            string jsonResult = "";

            try
            {
                MenuBAL obj = new MenuBAL();
                string Userid = string.Empty;
                UsersBAL objbal = new UsersBAL();
                DataTable dtDist = new DataTable();
                dtDist = objbal.GetDistricts();

                if (dtDist.Rows.Count > 0)
                {
                    jsonResult = JsonConvert.SerializeObject(dtDist);
                    jsonResult.Replace(@"\", string.Empty);


                }


            }
            catch (Exception ex)
            {
                jsonResult = JsonConvert.SerializeObject(ex);
                jsonResult.Replace(@"\", string.Empty);
            }
            return jsonResult;
        }

        [WebMethod]
        public static string GetProjects(string Singleparam)
        {
            string jsonResult = "";
            try
            {
                string Userid = string.Empty;
                UsersBAL objbal = new UsersBAL();
                DataTable dtdivision = objbal.GetProjectsMenu(Singleparam);

                if (dtdivision.Rows.Count > 0)
                {
                    jsonResult = JsonConvert.SerializeObject(dtdivision);
                    jsonResult.Replace(@"\", string.Empty);
                }
            }
            catch (Exception ex)
            {
            }
            return jsonResult;
        }
        public void BindProjects(string did)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();

                DataTable dtPro = new DataTable();
                //ddlProject.Items.Clear();

                //dtPro = objbal.GetProjectsMenu(did);
                //if (dtPro.Rows.Count > 0)
                //{
                //    ddlProject.DataSource = dtPro;
                //    ddlProject.DataTextField = "Project_Name"; //ProjectID	Project_Name
                //    ddlProject.DataValueField = "ProjectID";
                //    ddlProject.DataBind();
                //}
                //// ddlProject.Items.Insert(0, new ListItem("Select Project ", ""));
                //ddlProject.Items.Insert(0, new ListItem("-- ALL --", "0"));

            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        MenuDAL obj = new MenuDAL();
        MenuBAL objs = new MenuBAL();
        [WebMethod]
        public static string GetDashboardDetails(DashboardParams inputparamJSON)
        {
            string jsonResult = "";
            try
            {
                DataSet dsBoard = new DataSet();
                JavaScriptSerializer js = new JavaScriptSerializer();
                string json = js.Serialize(inputparamJSON);
                DashboardParams objparams = new System.Web.Script.Serialization.JavaScriptSerializer().Deserialize<DashboardParams>(json);
                MenuBAL obj = new MenuBAL();
                dsBoard = obj.GetRequestsPage(objparams);
                if (dsBoard.Tables[2].Rows.Count > 0)
                {
                    jsonResult = JsonConvert.SerializeObject(dsBoard.Tables[2]);
                    jsonResult.Replace(@"\", string.Empty);


                }
                if (dsBoard.Tables[2].Rows.Count > 0)
                {
                    jsonResult = JsonConvert.SerializeObject(dsBoard.Tables[2]);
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


        [WebMethod]
        public static List<DashboardLabelParams> GetDashboardLabels(string Distid, string ProjectID)
        {
            List<DashboardLabelParams> lst = new List<DashboardLabelParams>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                //JavaScriptSerializer js = new JavaScriptSerializer();
                //string json = js.Serialize(inputparamJSON);
                //DashboardLabelParams objparams = new System.Web.Script.Serialization.JavaScriptSerializer().Deserialize<DashboardLabelParams>(json);
                dsBoard = obj.GetRequests(Distid, ProjectID);
                if (dsBoard.Tables[0].Rows.Count > 0)
                {
                    foreach(DataRow row in dsBoard.Tables[0].Rows)
                    {
                        DashboardLabelParams lstparams = new DashboardLabelParams();
                        lstparams.NoofProjects = row["TotalProjects"].ToString();
                        lstparams.Approved = row["ApprovedCount"].ToString();
                        lstparams.Pending = row["PendingCount"].ToString();
                        lst.Add(lstparams);
                    }
                    
                }
                if (dsBoard.Tables[1].Rows.Count > 0)
                {
                   
                    foreach (DataRow row in dsBoard.Tables[1].Rows)
                    {
                        DashboardLabelParams lstparams = new DashboardLabelParams();

                        lstparams.RequisitionsSubmitted = row["SubmittedCount"].ToString();
                        lst.Add(lstparams);
                    }
                }

            }
          
            catch (Exception ex)
            {

                throw ex;
            }
            return lst;

        }




        //protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    BindProjects(ddlDistrict.SelectedItem.Value);

        //    Bindgrid(ddlDistrict.SelectedItem.Value, ddlProject.SelectedItem.Value);

        //}

        //public void Bindgrid(string Distid, string Projectid)
        //{
        //    try
        //    {
        //        DataSet ds = new DataSet();
        //        ds = obj.GetRequests(Distid, Projectid);
        //        if (ds.Tables[0].Rows.Count > 0)
        //        {
        //            //TotalProjects ApprovedCount   PendingCount
        //            lblNoofProjects.Text = ds.Tables[0].Rows[0]["TotalProjects"].ToString();
        //            lblApproved.Text = ds.Tables[0].Rows[0]["ApprovedCount"].ToString();
        //            lblPending.Text = ds.Tables[0].Rows[0]["PendingCount"].ToString();
        //            lblReqSubmitted.Text = ds.Tables[1].Rows[0]["SubmittedCount"].ToString();
        //            //lnkRejected.Text = ds.Tables[0].Rows[0]["Rejected"].ToString();
        //            //lnkapproved1.Visible = true;

        //            //  

        //        }
        //        if (ds.Tables[2].Rows.Count > 0)
        //        {
        //            grdReqReport.DataSource = ds.Tables[2];
        //            grdReqReport.DataBind();

        //        }
        //        else
        //        {
        //            grdReqReport.DataSource = ds.Tables[2];
        //            grdReqReport.DataBind();
        //            grdReqReport.UseAccessibleHeader = true;
        //            grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
        //            grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        ex.Message.ToString();
        //    }
        //}

        //protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    Bindgrid(ddlDistrict.SelectedItem.Value, ddlProject.SelectedItem.Value);
        //}

        //protected void grdReqReport_PreRender(object sender, EventArgs e)
        //{
        //    if (grdReqReport.Rows.Count > 0)
        //    {
        //        grdReqReport.UseAccessibleHeader = true;
        //        grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
        //        grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
        //    }
        //}

        //protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)
        //{

        //}

        //protected void grdReqReport_RowDataBound(object sender, GridViewRowEventArgs e)
        //{

        //}
    }
}