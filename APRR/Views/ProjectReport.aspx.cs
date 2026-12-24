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
    public partial class ProjectReport : System.Web.UI.Page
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
                        //hdnDistrict.Value = portalUser.District_ID.Trim();
                        //hdnProject.Value = portalUser.ProjectID.ToString().Trim();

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
        [WebMethod]
        public static List<ListItem> GetRequisitions(string Pid)
        {
            List<ListItem> lstProjects = new List<ListItem>();

            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtprojects = objbal.Get_ApprovedProjectwise_ReqNo(Pid);
               
                try
                {
                    if (dtprojects.Rows.Count > 0)
                    {
                        foreach (DataRow dr in dtprojects.Rows)
                        {
                            lstProjects.Add(new ListItem { Value = dr["Registration_ID"].ToString(), Text = dr["Registration_ID"].ToString() });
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

        public class Table0Params
        {
            public string UserStatus { get; set; }
            public string SNO { get; set; }
            public string ProjectID { get; set; }
            public string ProjectName { get; set; }
            public string RequisitionNo { get; set; }
            public string OfficerName { get; set; }
            public string Designation { get; set; }
            public string PhoneNo { get; set; }
            public string EmailID { get; set; }
            public string UserID { get; set; }
            public string Appointedby { get; set; }
            public string AppointedDate { get; set; }
        }

        [WebMethod]
        public static List<Table0Params> GetProjectwiseSHTable(string Pid,string Reqno)
        {
            List<Table0Params> lst = new List<Table0Params>();
            try
            {
                DataSet dsBoard = new DataSet();
                UsersBAL objBal = new UsersBAL();
                dsBoard = objBal.GetProjectStatus(Pid, Reqno);
                if (dsBoard.Tables[0].Rows.Count > 0)
                {
                    foreach (DataRow row in dsBoard.Tables[0].Rows)
                    {
                        Table0Params lstshparams = new Table0Params();
                        lstshparams.UserStatus = row["UserStatus"].ToString();
                        lst.Add(lstshparams);
                    }
                }
                if (dsBoard.Tables[1].Rows.Count > 0)
                {
                    foreach (DataRow row in dsBoard.Tables[1].Rows)
                    {
                        Table0Params lstshparams = new Table0Params();
                        //lstshparams.SNO = row["IDK"].ToString();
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