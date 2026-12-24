using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class ReqDetailsReport : System.Web.UI.Page
    {

        UsersBAL objbal = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
              //  divTbl.Visible = false;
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
                          
                        }
                        BindProjects();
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
                    dtDist = objbal.Get_All_ApprovedProjects();
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name";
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
        public void BindRequisitionID(string ProjectID)
        {
            try
            {
                DataTable dtDist = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                dtDist = objbal.Get_ApprovedProjectwise_ReqNo(ProjectID);
                ddlRequisitonNo.Items.Clear();
                if (dtDist.Rows.Count > 0)
                {
                    ddlRequisitonNo.DataSource = dtDist;
                    ddlRequisitonNo.DataTextField = "Registration_ID"; // ProjectID	Project_Name
                    ddlRequisitonNo.DataValueField = "Registration_ID";
                    ddlRequisitonNo.DataBind();
                }
                ddlRequisitonNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
           // BindRequisitionID(ddlProjectName.Text);

            try
            {
          //  divTbl.Visible = false;
                if (ddlProjectName.SelectedValue != "00")
                {
                  
                    BindRequisitionID(ddlProjectName.SelectedValue.Trim());
                }
                else
                {
                    ddlRequisitonNo.Items.Clear();
                   
                }

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        [WebMethod]
        public static List<ReqDetails> ReqDetailsReport1(string ProjectId, string ReqId)
        {
            //divTbl.Visible = true;
            //string ddlprojectName=ddlprojectName.se
            List<ReqDetails> lst = new List<ReqDetails>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                //Get_DailyBrownData_SubmissionStatus_ByLAO_ForProject

                DataTable dsBoard = new DataTable();
                dsBoard = obj.GetReqDetailsReport(ProjectId, ReqId);

                if (dsBoard.Rows.Count > 0)
                {
                    ReqDetails lstparams = null;

                    foreach (DataRow row in dsBoard.Rows)
                    {
                        lstparams = new ReqDetails()
                        {
//                            SNo          
//          
//        East    West    North   South        
//                           
//           

//        Get_RequisitionDetails_ForProject @ProjectID @RequisitionID

                            SNO = row["SNo"].ToString(),
                            DistName = row["DistName"].ToString(),
                            MandalName = row["MandalName"].ToString(),
                            VillageName = row["VillageName"].ToString(),
                            RSR_SurveyNo = row["RSR_SurveyNo"].ToString(),
                            RSR_TotalExtent = row["RSR_TotalExtent"].ToString(),
                            RSR_SubDivision = row["RSR_SubDivision"].ToString(),
                            RSR_SubDivisionExtent = row["RSR_SubDivisionExtent"].ToString(),
                            ClasificationLand = row["ClasificationLand"].ToString(),
                            Description = row["Description"].ToString(),

                            KhataNo = row["KhataNo"].ToString(),
                            AadharNo = row["AadharNo"].ToString(),
                            NameOfPattadhar = row["NameOfPattadhar"].ToString(),
                            Father_HusbandName = row["Father_HusbandName"].ToString(),
                            PattadharExtent = row["PattadharExtent"].ToString(),
                            ExtentSelection = row["ExtentSelection"].ToString(),
                            AreaUnderRequisition = row["AreaUnderRequisition"].ToString(),
                            Mobile_Number = row["Mobile_Number"].ToString(),
                            LandTypeID = row["LandTypeID"].ToString(),

                            LandType = row["LandType"].ToString(),
                            IsEdited = row["IsEdited"].ToString(),

                            Structure_Type = row["Structure_Type"].ToString(),
                            Structure_Sub_Type = row["Structure_Sub_Type"].ToString(),
                            Structure_Count = row["Structure_Count"].ToString(),
                            Webland_Flag = row["Webland_Flag"].ToString()
                            //Webland_Flag = row["Webland_Flag"].ToString(),
                            //Webland_Flag = row["Webland_Flag"].ToString(),
                            //Webland_Flag = row["Webland_Flag"].ToString()

                        };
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

       
    }
}