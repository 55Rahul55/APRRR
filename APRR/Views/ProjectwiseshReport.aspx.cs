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
    public partial class ProjectwiseshReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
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
                        //BindDistricts();
                        hdnDistrict.Value = portalUser.District_ID.Trim();
                        hdnProject.Value = portalUser.ProjectID.ToString().Trim();

                    }
                    //BindDashboardLabels(hdnDistrict.Value.Trim());
                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        [WebMethod]
        public static List<ListItem> GetProjects()
        {
            List<ListItem> lstProjects = new List<ListItem>();

            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtprojects = objbal.GetProjectsNew();
                try
                {
                    if (dtprojects.Rows.Count > 0)
                    {
                        foreach (DataRow dr in dtprojects.Rows)
                        {
                            lstProjects.Add(new ListItem { Value = dr["ProjectID"].ToString(), Text = dr["Project_Name"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {
                    ex.Message.ToString();
                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }
            return (lstProjects);
        }
        //public class ProjectwiseSHReportParams
        //{
        //    //Project ID	Project Name	Requisition No.	Officer Name	Designation	Phone No.	Email ID	User ID	Appointed by	Appointed Date
        //    public string SNO { get; set; }
        //    public string ProjectID { get; set; }
        //    public string ProjectName { get; set; }
        //    public string RequisitionNo { get; set; }
        //    public string OfficerName { get; set; }
        //    public string Designation { get; set; }
        //    public string PhoneNo { get; set; }
        //    public string EmailID { get; set; }
        //    public string UserID { get; set; }
        //    public string Appointedby { get; set; }
        //    public string AppointedDate { get; set; }
        //}

        [WebMethod]
        public static List<ProjectwiseSHParams> GetProjectwiseSHTable(string ProjectID)
        {
            List<ProjectwiseSHParams> lst = new List<ProjectwiseSHParams>();
            string jsonResult = "";
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dsBoard = new DataTable();
                dsBoard = objbal.GetProjectwiseSHReport(ProjectID);

                if (dsBoard.Rows.Count > 0)
                {

                    foreach (DataRow row in dsBoard.Rows)
                    {
                        ProjectwiseSHParams lstshparams = new ProjectwiseSHParams();

                        //Project ID	Project Name	Requisition No.	Officer Name	Designation	Phone No.
                        //Email ID	User ID	Appointed by	Appointed Date
                        lstshparams.SNO = row["IDK"].ToString();
                        lstshparams.ProjectID = row["Project ID"].ToString();
                        lstshparams.ProjectName = row["Project Name"].ToString();
                        lstshparams.RequisitionNo = row["Requisition No"].ToString();
                        lstshparams.OfficerName = row["Officer Name"].ToString();
                        lstshparams.Designation = row["Designation"].ToString();
                        lstshparams.PhoneNo = row["Phone No"].ToString();
                        lstshparams.EmailID = row["Email ID"].ToString();
                        lstshparams.UserID = row["User ID"].ToString();
                        lstshparams.Appointedby = row["Appointed by"].ToString();
                        lstshparams.AppointedDate = row["Appointed Date"].ToString();

                        lst.Add(lstshparams);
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