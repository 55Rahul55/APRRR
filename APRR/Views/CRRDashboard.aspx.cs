using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class CRRDashboard : System.Web.UI.Page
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
                        hdnDistrict.Value = portalUser.District_ID.Trim();
                        hdnProject.Value = portalUser.ProjectID.ToString().Trim();

                    }

                    BindDashboardLabels(hdnDistrict.Value.Trim());
                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }


        public void BindDashboardLabels(string DistId)
        {
            try
            {
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetDashboardRequestsStatelevel();
                if (dsBoard.Tables[0].Rows.Count > 0)
                {
                    lblTotalNoProjects.Text = dsBoard.Tables[0].Rows[0]["TotalProjects"].ToString();
                    lblExtentAcres.Text = dsBoard.Tables[0].Rows[0]["Total_Extent"].ToString();
                }
                if (dsBoard.Tables[1].Rows.Count > 0)
                {
                    lnkReqApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Col_Approved"].ToString();
                    if (lnkReqApprovedCount.Text == "0")
                    {
                        lnkReqApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkReqApprovedCount.Enabled = true;
                    }

                    //lblRequisitionApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Col_Approved"].ToString();
                    lblRequisitionApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Col_Approved_Extent"].ToString();
                    //lblRequisitionPendingCount.Text = dsBoard.Tables[1].Rows[0]["Col_Pending"].ToString();
                    lnkReqPendingCount.Text = dsBoard.Tables[1].Rows[0]["Col_Pending"].ToString();
                    if (lnkReqPendingCount.Text == "0")
                    {
                        lnkReqPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkReqPendingCount.Enabled = true;
                    }

                    lblRequisitionPendingExtent.Text = dsBoard.Tables[1].Rows[0]["Col_Pending_Exten"].ToString();

                    //lblSIAApprovedCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Approved"].ToString();
                    lnkSIAApprovedCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Approved"].ToString();
                    if (lnkSIAApprovedCount.Text == "0")
                    {
                        lnkSIAApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkSIAApprovedCount.Enabled = true;
                    }
                    lblSIAApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["SIA_Approved_Extent"].ToString();
                    lnkSIAPendingCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Pending"].ToString();
                    if (lnkSIAPendingCount.Text == "0")
                    {
                        lnkSIAPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkSIAPendingCount.Enabled = true;
                    }
                    // lblSIAPendingCount.Text = dsBoard.Tables[1].Rows[0]["SIA_Pending"].ToString();
                    lblSIAPendingExtent.Text = dsBoard.Tables[1].Rows[0]["SIA_Pending_Extent"].ToString();

                    //lblPNApprovedCount.Text = dsBoard.Tables[1].Rows[0]["PN_Approved"].ToString();
                    lnkPNApprovedCount.Text = dsBoard.Tables[1].Rows[0]["PN_Approved"].ToString();
                    if (lnkPNApprovedCount.Text == "0")
                    {
                        lnkPNApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkPNApprovedCount.Enabled = true;
                    }
                    lblPNApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Approved_Extent"].ToString();
                    lnkPNPendingCount.Text = dsBoard.Tables[1].Rows[0]["PN_Pending"].ToString();
                    if (lnkPNPendingCount.Text == "0")
                    {
                        lnkPNPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkPNPendingCount.Enabled = true;
                    }
                    //lblPNPendingCount.Text = dsBoard.Tables[1].Rows[0]["PN_Pending"].ToString();
                    lblPNPendingExtent.Text = dsBoard.Tables[1].Rows[0]["PN_Pending_extent"].ToString();

                    //lblDDApprovedCount.Text = dsBoard.Tables[1].Rows[0]["DD_Approved"].ToString();
                    lnkDDApprovedCount.Text = dsBoard.Tables[1].Rows[0]["DD_Approved"].ToString();
                    if (lnkDDApprovedCount.Text == "0")
                    {
                        lnkDDApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkDDApprovedCount.Enabled = true;
                    }
                    lblDDApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Approved_Extent"].ToString();
                    lnkDDPendingCount.Text = dsBoard.Tables[1].Rows[0]["DD_Pending"].ToString();
                    if (lnkDDPendingCount.Text == "0")
                    {
                        lnkDDPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkDDPendingCount.Enabled = true;
                    }
                    // lblDDPendingCount.Text = dsBoard.Tables[1].Rows[0]["DD_Pending"].ToString();
                    lblDDPendingExtent.Text = dsBoard.Tables[1].Rows[0]["DD_Pending_Extent"].ToString();

                    //lblAwardsApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Award_Approved"].ToString();
                    lnkAwardsApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Award_Approved"].ToString();
                    if (lnkAwardsApprovedCount.Text == "0")
                    {
                        lnkAwardsApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkAwardsApprovedCount.Enabled = true;
                    }
                    lblAwardsApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Award_Approved_Extent"].ToString();
                    //lblAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
                    lnkAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
                    if (lnkAwardsPendingCount.Text == "0")
                    {
                        lnkAwardsPendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkAwardsPendingCount.Enabled = true;
                    }
                    lblAwardsPendingExtent.Text = dsBoard.Tables[1].Rows[0]["Award_Pending_Extent"].ToString();
                    //                declare @Form9_Approved varchar(50),@Form9_Approved_Extent decimal(18, 2)   
                    //declare @Form9_Pending varchar(50), @Form9_Pending_Extent decimal(18, 2) 

                    //new
                    lnkForm9ApprovedCount.Text = dsBoard.Tables[1].Rows[0]["Form9_Approved"].ToString();
                    if (lnkForm9ApprovedCount.Text == "0")
                    {
                        lnkForm9ApprovedCount.Enabled = false;
                    }
                    else
                    {
                        lnkForm9ApprovedCount.Enabled = true;
                    }
                    lblForm9ApprovedExtent.Text = dsBoard.Tables[1].Rows[0]["Form9_Approved_Extent"].ToString();
                    //lblAwardsPendingCount.Text = dsBoard.Tables[1].Rows[0]["Award_Pending"].ToString();
                    lnkForm9PendingCount.Text = dsBoard.Tables[1].Rows[0]["Form9_Pending"].ToString();
                    if (lnkForm9PendingCount.Text == "0")
                    {
                        lnkForm9PendingCount.Enabled = false;
                    }
                    else
                    {
                        lnkForm9PendingCount.Enabled = true;
                    }
                    lblForm9PendingExtent.Text = dsBoard.Tables[1].Rows[0]["Form9_Pending_Extent"].ToString();



                }
            }

            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        protected void lnkReqApprovedCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkReqPendingCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkSIAApprovedCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkSIAPendingCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkPNApprovedCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkPNPendingCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkDDApprovedCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkDDPendingCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkAwardsApprovedCount_Click(object sender, EventArgs e)
        {

        }

        protected void lnkAwardsPendingCount_Click(object sender, EventArgs e)
        {

        }
    }
}