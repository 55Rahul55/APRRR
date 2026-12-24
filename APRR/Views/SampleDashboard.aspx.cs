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
    public partial class SampleDashboard : System.Web.UI.Page
    {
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
                        //BindDistricts();
                    }


                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        //public void BindDistricts()
        //{
        //    try
        //    {
        //        UsersBAL objbal = new UsersBAL();

        //        DataTable dtDist = new DataTable();
        //        ddlDistrict.Items.Clear();

        //        dtDist = objbal.GetDistricts();
        //        if (dtDist.Rows.Count > 0)
        //        {
        //            ddlDistrict.DataSource = dtDist;
        //            ddlDistrict.DataTextField = "DistName"; // DistID	DistName
        //            ddlDistrict.DataValueField = "DistID";
        //            ddlDistrict.DataBind();
        //        }
        //        // ddlDistrict.Items.Insert(0, new ListItem("Select District", ""));
        //        ddlDistrict.Items.Insert(0, new ListItem("-- ALL --", "0"));

        //        //ddlProject.Items.Insert(0, new ListItem("Select Project ", ""));
        //        ddlProject.Items.Insert(0, new ListItem("-- ALL --", "0"));

        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        //public void BindProjects(string did)
        //{
        //    try
        //    {
        //        UsersBAL objbal = new UsersBAL();

        //        DataTable dtPro = new DataTable();
        //        ddlProject.Items.Clear();

        //        dtPro = objbal.GetProjectsMenu(did);
        //        if (dtPro.Rows.Count > 0)
        //        {
        //            ddlProject.DataSource = dtPro;
        //            ddlProject.DataTextField = "Project_Name"; //ProjectID	Project_Name
        //            ddlProject.DataValueField = "ProjectID";
        //            ddlProject.DataBind();
        //        }
        //        // ddlProject.Items.Insert(0, new ListItem("Select Project ", ""));
        //        ddlProject.Items.Insert(0, new ListItem("-- ALL --", "0"));

        //    }
        //    catch (Exception ex)
        //    {

        //        ex.Message.ToString();
        //    }
        //}
        //protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    BindProjects(ddlDistrict.SelectedItem.Value);

          

        //}

        [WebMethod]
        public static List<DashboardLabelParams> GetDashboardLabels(string Distid, string ProjectID)
        {
            List<DashboardLabelParams> lst = new List<DashboardLabelParams>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetRequests(Distid, ProjectID);
                if (dsBoard.Tables[0].Rows.Count > 0)
                {
                    foreach (DataRow row in dsBoard.Tables[0].Rows)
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
                //if (dsBoard.Tables[2].Rows.Count > 0)
                //{

                //    foreach (DataRow row in dsBoard.Tables[2].Rows)
                //    {
                //        DashboardLabelParams lstparams = new DashboardLabelParams();
                //        //Project_Name Agent_Dept_Name  DepartmentName EstimatedCostOfProject  Area_Agri_Land Area_NonAgri_Land     Date Status
                //        lstparams.ProjectName = row["Project_Name"].ToString();
                //        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                //        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                //        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                //        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                //        lstparams.Date = row["Date"].ToString();
                //        lstparams.Status = row["Status"].ToString();

                //        lst.Add(lstparams);
                //    }
                //}

            }

            catch (Exception ex)
            {

                throw ex;
            }
            return lst;
           

        }

        [WebMethod]
        public static List<DashboardColumns> GetDashboardTable(string DistID, string ProjectID)
        {
            List<DashboardColumns> lst = new List<DashboardColumns>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetRequests(DistID, ProjectID);

                if (dsBoard.Tables[2].Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Tables[2].Rows)
                    {
                        DashboardColumns lstparams = new DashboardColumns();

                        //SNo Project_Name Agent_Dept_Name  DepartmentName EstimatedCostOfProject  Area_Agri_Land Area_NonAgri_Land     Date Status
                        lstparams.SNO = row["SNo"].ToString();
                        lstparams.ProjectName = row["Project_Name"].ToString();
                        lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
                        lstparams.DepartmentName = row["DepartmentName"].ToString();
                        lstparams.EstimatedCostOfProject = row["EstimatedCostOfProject"].ToString();
                        lstparams.AreaAgriLand = row["Area_Agri_Land"].ToString();
                        lstparams.AreaNonAgriLand = row["Area_NonAgri_Land"].ToString();
                        lstparams.Date = row["Date"].ToString();
                        lstparams.Status = row["Status"].ToString();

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


        //jsBinding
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

    }
}
