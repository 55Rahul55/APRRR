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
    public partial class FirstLevelProjectDetails : System.Web.UI.Page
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

                   //  GetDashboardFirstLevel();
                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
       


    }
        [WebMethod]
        public static List<DashboardColumnsFirstLevel> GetDashboardFirstLevel()
        {
            List<DashboardColumnsFirstLevel> lst = new List<DashboardColumnsFirstLevel>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            string jsonResult = "";
            try
            {
                MenuBAL obj = new MenuBAL();
                #region old
 //               DataSet dsBoard = new DataSet();
 //               dsBoard = obj.GetDashboardFirstLevel();

 //               if (dsBoard.Tables[0].Rows.Count > 0)
 //               {

 //                   foreach (DataRow row in dsBoard.Tables[0].Rows)
 //                   {
 //                       DashboardColumnsFirstLevel lstparams = new DashboardColumnsFirstLevel();

                       
 ////                       Project_ID Project_Name    Agent_Dept_Name DepartmentName  CategoryName Authorized_Person_Name  Email
 ////Mobile  Status Submitted_Date
 //                    //   lstparams.SNO = row["SNo"].ToString();
 //                       lstparams.ProjectName = row["Project_Name"].ToString();
 //                       lstparams.AgentDeptName = row["Agent_Dept_Name"].ToString();
 //                       lstparams.DepartmentName = row["DepartmentName"].ToString();
 //                       lstparams.CategoryName = row["CategoryName"].ToString();
 //                       lstparams.AuthorizedPersonName = row["Authorized_Person_Name"].ToString();
 //                       lstparams.Email = row["Email"].ToString();
 //                       lstparams.Mobile = row["Mobile"].ToString();
 //                       lstparams.Status = row["Status"].ToString();

 //                       lst.Add(lstparams);
 //                   }
 //               }
                #endregion

                DataTable dsBoard = new DataTable();
                dsBoard = obj.GetDashboardFirstLevelDataTable();

                if (dsBoard.Rows.Count > 0)
                {
                    DashboardColumnsFirstLevel lstparams = null;

                    foreach (DataRow row in dsBoard.Rows)
                    {
                         lstparams = new DashboardColumnsFirstLevel() {


                            //                       Project_ID Project_Name    Agent_Dept_Name DepartmentName  CategoryName Authorized_Person_Name  Email
                            //Mobile  Status Submitted_Date
                            SNO = row["SNo"].ToString(),
                            ProjectName = row["Project_Name"].ToString(),
                        AgentDeptName = row["Agent_Dept_Name"].ToString(),
                        DepartmentName = row["DepartmentName"].ToString(),
                        CategoryName = row["CategoryName"].ToString(),
                        AuthorizedPersonName = row["Authorized_Person_Name"].ToString(),
                        Email = row["Email"].ToString(),
                        Mobile = row["Mobile"].ToString(),
                        Status = row["Status"].ToString()
                         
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
        //public void GetDashboardFirstLevel()
        //{
        //    try
        //    {
        //        MenuBAL obj = new MenuBAL();
        //        DataSet dsBoard = new DataSet();
        //        dsBoard = obj.GetDashboardFirstLevel();
               
        //        if (dsBoard.Tables[1].Rows.Count > 0)
        //        {
                   
        //            // lblRequisitionApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Col_Approved_Extent"].ToString();
        //            //lnkReqPendingCount.Text = dsBoard.Tables[1].Rows[0]["Col_Pending"].ToString();
        //            //if (lnkReqPendingCount.Text == "0")
        //            //{
        //            //    lnkReqPendingCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkReqPendingCount.Enabled = true;
        //            //}

        //            //lblRequisitionPendingExtent.Text = dsBoard.Tables[1].Rows[0]["Col_Pending_Exten"].ToString();

        //            //lnkSIAApprovedCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Approved"].ToString();
        //            //if (lnkSIAApprovedCount.Text == "0")
        //            //{
        //            //    lnkSIAApprovedCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkSIAApprovedCount.Enabled = true;
        //            //}
        //            //lblSIAApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["SIA_Approved_Extent"].ToString();
        //            //lnkSIAPendingCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Pending"].ToString();
        //            //if (lnkSIAPendingCount.Text == "0")
        //            //{
        //            //    lnkSIAPendingCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkSIAPendingCount.Enabled = true;
        //            //}
        //            //lblSIAPendingExtent.Text = dsBoard.Tables[1].Rows[0]["SIA_Pending_Extent"].ToString();

        //            //lnkPNApprovedCount.Text = dsBoard.Tables[1].Rows[0]["PN_Approved"].ToString();
        //            //if (lnkPNApprovedCount.Text == "0")
        //            //{
        //            //    lnkPNApprovedCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkPNApprovedCount.Enabled = true;
        //            //}
        //            //lblPNApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Approved_Extent"].ToString();
        //            //lnkPNPendingCount.Text = dsBoard.Tables[1].Rows[0]["PN_Pending"].ToString();
        //            //if (lnkPNPendingCount.Text == "0")
        //            //{
        //            //    lnkPNPendingCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkPNPendingCount.Enabled = true;
        //            //}
        //            //lblPNPendingExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Pending_extent"].ToString();

        //            //lnkDDApprovedCount.Text = dsBoard.Tables[1].Rows[0]["DD_Approved"].ToString();
        //            //if (lnkDDApprovedCount.Text == "0")
        //            //{
        //            //    lnkDDApprovedCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkDDApprovedCount.Enabled = true;
        //            //}
        //            //lblDDApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Approved_Extent"].ToString();
        //            //lnkDDPendingCount.Text = dsBoard.Tables[1].Rows[0]["DD_Pending"].ToString();
        //            //if (lnkDDPendingCount.Text == "0")
        //            //{
        //            //    lnkDDPendingCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkDDPendingCount.Enabled = true;
        //            //}
        //            //lblDDPendingExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Pending_Extent"].ToString();

        //            //lnkAwardsApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Award_Approved"].ToString();
        //            //if (lnkAwardsApprovedCount.Text == "0")
        //            //{
        //            //    lnkAwardsApprovedCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkAwardsApprovedCount.Enabled = true;
        //            //}
        //            //lblAwardsApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Award_Approved_Extent"].ToString();
        //            //lnkAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
        //            //if (lnkAwardsPendingCount.Text == "0")
        //            //{
        //            //    lnkAwardsPendingCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkAwardsPendingCount.Enabled = true;
        //            //}
        //            //lblAwardsPendingExtent.Text = dsBoard.Tables[1].Rows[0]["Award_Pending_Extent"].ToString();
                   
        //            //lnkForm9ApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Form9_Approved"].ToString();
        //            //if (lnkForm9ApprovedCount.Text == "0")
        //            //{
        //            //    lnkForm9ApprovedCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkForm9ApprovedCount.Enabled = true;
        //            //}
        //            //lblForm9ApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Form9_Approved_Extent"].ToString();
        //            ////lblAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
        //            //lnkForm9PendingCount.Text = dsBoard.Tables[1].Rows[0]["Form9_Pending"].ToString();
        //            //if (lnkForm9PendingCount.Text == "0")
        //            //{
        //            //    lnkForm9PendingCount.Enabled = false;
        //            //}
        //            //else
        //            //{
        //            //    lnkForm9PendingCount.Enabled = true;
        //            //}
        //            //lblForm9PendingExtent.Text = dsBoard.Tables[1].Rows[0]["Form9_Pending_Extent"].ToString();



        //        }
        //    }

        //    catch (Exception ex)
        //    {
        //        ex.Message.ToString();
        //    }
        //}

    }
}