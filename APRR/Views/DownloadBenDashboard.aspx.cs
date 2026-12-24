using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class DownloadBenDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                //if (Session["LoginUserName"] == null)
                //{
                //    Response.Redirect("/APRR/Views/Login.aspx");
                //}
                //else
                //{
                if (!IsPostBack)
                {
                    if (Request.QueryString["AadhaarNo"] != "")
                    {
                        string AadhaarNo = Request.QueryString["AadhaarNo"];

                        DownloadDashboard(AadhaarNo);
                    }
                }
            }
            catch (Exception)
            {
                throw;
            }
        }
        public void DownloadDashboard(string AadhaarNo)
        {
            Appendix1Bal objbal = new Appendix1Bal();
            DataSet dsDetails = new DataSet();
            //CFMS_ID
            dsDetails = objbal.GetBenDashboardData(AadhaarNo.Trim());

            DataTable dtPersonal = new DataTable();
            DataTable dtLA = new DataTable();
            DataTable dtRR = new DataTable();
            DataTable dtDocs = new DataTable();

            if (dsDetails != null && dsDetails.Tables.Count > 0)
            {
                if (dsDetails.Tables[0].Rows.Count > 0)
                {
                    dtPersonal = dsDetails.Tables[0];
                    if (dsDetails.Tables.Count > 1)
                    {
                        dtLA = dsDetails.Tables[1];
                    }
                    if (dsDetails.Tables.Count > 2)
                    {
                        dtRR = dsDetails.Tables[2];
                    }
                    if (dsDetails.Tables.Count > 3)
                    {
                        dtDocs = dsDetails.Tables[3];
                    }

                    #region " Personal Details "

                    //Name	FatherName	Habitation	Gender	AadhaarNo	BankName  Entitlement_option	Annuity_Option	DistName	MandalName	CastName	PhoneNo	AccountNo	BranchName
                    lblPName.Text = dtPersonal.Rows[0]["Name"].ToString();
                    lblPAadhaarNo.Text = dtPersonal.Rows[0]["AadhaarNo"].ToString();
                    lblPFatherName.Text = dtPersonal.Rows[0]["FatherName"].ToString();
                    //Doubt
                    lblPCFMS.Text = dtPersonal.Rows[0]["CFMS_ID"].ToString();

                    lblPCaste.Text = dtPersonal.Rows[0]["CastName"].ToString();

                    lblPHousing.Text = dtPersonal.Rows[0]["Entitlement_option"].ToString();
                    lblPBankAccNo.Text = dtPersonal.Rows[0]["AccountNo"].ToString();
                    //Doubt
                    lblPAnunity.Text = dtPersonal.Rows[0]["Annuity_Option"].ToString();

                    lblPBankName.Text = dtPersonal.Rows[0]["BankName"].ToString();
                    lblPBranch.Text = dtPersonal.Rows[0]["BranchName"].ToString();
                    #endregion

                    #region " LA Details "

                    // LA_Extent Total_Amount    Payment_Status Date_of_Payment Amount_for_Trees Amount_for_Structures   Mode_of_Payment Transaction_No

                    //One_Time_Assistance_Allowance Transportation_Allowance    CattleSheds_and_PettyShops One_Time_Amount_to_Traders  Choice_of_Annuity Special_provision_for_SCST  Total_RR_Benefits


                    //Colony_Name District Mandal  Village Plot_Size   Plot_no Sy_No
                    lblLAExtent.Text = dtLA.Rows[0]["LA_Extent"].ToString();
                    lblLAAmountTrees.Text = dtLA.Rows[0]["Amount_for_Trees"].ToString();
                    lblLATotalAmount.Text = dtLA.Rows[0]["Total_Amount"].ToString();
                    lblLAAmountStructures.Text = dtLA.Rows[0]["Amount_for_Structures"].ToString();

                    lblLAPayment.Text = dtLA.Rows[0]["Payment_Status"].ToString();
                    lblLAMode.Text = dtLA.Rows[0]["Mode_of_Payment"].ToString();
                    lblLADatePayment.Text = dtLA.Rows[0]["Date_of_Payment"].ToString();
                    lblLATransaction.Text = dtLA.Rows[0]["Transaction_No"].ToString();

                    #endregion


                    #region " R & R Details "

                    //One_Time_Assistance_Allowance    Transportation_Allowance   
                    //CattleSheds_and_PettyShops One_Time_Amount_to_Traders 
                    //Choice_of_Annuity Special_provision_for_SCST  Total_RR_Benefits
                    lblRROneTimeassistance.Text = dtRR.Rows[0]["One_Time_Assistance_Allowance"].ToString();
                    lblRRCattle.Text = dtRR.Rows[0]["CattleSheds_and_PettyShops"].ToString();
                    lblRROnetimeResettlement.Text = dtRR.Rows[0]["Choice_of_Annuity"].ToString();
                    lblRRSpecial.Text = dtRR.Rows[0]["Total_RR_Benefits"].ToString();
                    lblRRTransportation.Text = dtRR.Rows[0]["Transportation_Allowance"].ToString();
                    lblRROneTimeAmount.Text = dtRR.Rows[0]["One_Time_Amount_to_Traders"].ToString();
                    lblRRChoice.Text = dtRR.Rows[0]["Special_provision_for_SCST"].ToString();
                    #endregion
                    #region " House Allocation Details "
                    ///Colony_Name District Mandal  Village Plot_Size   Plot_no Sy_No
                    lblRRColonyName.Text = dtDocs.Rows[0]["Colony_Name"].ToString();
                    lblRRPlotNo.Text = dtDocs.Rows[0]["Plot_no"].ToString();
                    lblRRDistrict.Text = dtDocs.Rows[0]["District"].ToString();
                    lblRRMandal.Text = dtDocs.Rows[0]["Mandal"].ToString();
                    lblRRVillage.Text = dtDocs.Rows[0]["Village"].ToString();
                    lblRRSy.Text = dtDocs.Rows[0]["Sy_No"].ToString();
                    lblRRPlotSize.Text = dtDocs.Rows[0]["Plot_Size"].ToString();
                    //lblRROccupiedType.Text = dtRR.Rows[0]["OccupiedTye"].ToString();

                    #endregion
                }
            
            }
        }

    }
}