using APRR.Utillities;
using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class BenDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                    txtAadhaarNo.Text = "325358968851";
                    divPDetails.Visible = false;
                    divLDetails.Visible = false;
                    divRRDetails.Visible = false;
                    divDocDetils.Visible = false;
                    divGrievanceDetails.Visible = false;

                    divButtons.Visible = false;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnPersonal_Click(object sender, EventArgs e)
        {
            try
            {
                divPDetails.Visible = true;
                divLDetails.Visible = false;
                divRRDetails.Visible = false;
                divDocDetils.Visible = false;
                divGrievanceDetails.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnLA_Click(object sender, EventArgs e)
        {
            try
            {
                divPDetails.Visible = false;
                divLDetails.Visible = true;
                divRRDetails.Visible = false;
                divDocDetils.Visible = false;
                divGrievanceDetails.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnRR_Click(object sender, EventArgs e)
        {
            try
            {
                divPDetails.Visible = false;
                divLDetails.Visible = false;
                divRRDetails.Visible = true;
                divDocDetils.Visible = false;
                divGrievanceDetails.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnDocuments_Click(object sender, EventArgs e)
        {
            try
            {
                divPDetails.Visible = false;
                divLDetails.Visible = false;
                divRRDetails.Visible = false;
                divDocDetils.Visible = true;
                divGrievanceDetails.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnGrievence_Click(object sender, EventArgs e)
        {
            try
            {
                divPDetails.Visible = false;
                divLDetails.Visible = false;
                divRRDetails.Visible = false;
                divDocDetils.Visible = false;
                divGrievanceDetails.Visible = true;
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            try
            {
                divButtons.Visible = false;

                bool isValidnumber = aadharcard.validateVerhoeff(txtAadhaarNo.Text.Trim());
                if (isValidnumber)
                {
                    divButtons.Visible = true;

                    divPDetails.Visible = true;
                    divLDetails.Visible = false;
                    divRRDetails.Visible = false;
                    divDocDetils.Visible = false;
                    divGrievanceDetails.Visible = false;

                    Appendix1Bal objbal = new Appendix1Bal();
                    DataSet dsDetails = new DataSet();
                    dsDetails = objbal.GetBenDashboardData(txtAadhaarNo.Text.Trim());

                    DataTable dtPersonal = new DataTable();
                    DataTable dtLA = new DataTable();
                    DataTable dtRR = new DataTable();
                    DataTable dtDocs = new DataTable();

                    if (dsDetails!=null && dsDetails.Tables.Count>0)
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
                    }

                    #region " Personal Details "

                    //Name	FatherName	Habitation	Gender	AadhaarNo	BankName	DistName	MandalName	CastName	PhoneNo	AccountNo	BranchName
                    lblPName.Text = dtPersonal.Rows[0]["Name"].ToString();
                    lblPFatherName.Text = dtPersonal.Rows[0]["FatherName"].ToString();
                    lblPHabitation.Text = dtPersonal.Rows[0]["Habitation"].ToString();
                    lblPGender.Text = dtPersonal.Rows[0]["Gender"].ToString();
                    lblPAadhaarNo.Text = dtPersonal.Rows[0]["AadhaarNo"].ToString();
                    lblPBank.Text = dtPersonal.Rows[0]["BankName"].ToString();
                    lblPDist.Text = dtPersonal.Rows[0]["DistName"].ToString();
                    lblPMandal.Text = dtPersonal.Rows[0]["MandalName"].ToString();
                    lblPCast.Text = dtPersonal.Rows[0]["CastName"].ToString();
                    lblPPhone.Text = dtPersonal.Rows[0]["PhoneNo"].ToString();
                    lblPAccountNo.Text = dtPersonal.Rows[0]["AccountNo"].ToString();
                    lblPBranch.Text = dtPersonal.Rows[0]["BranchName"].ToString();


                    #endregion

                    #region " LA Details "

                    //ProjectName SurveyNo    ExtentunderLA ExtentunderPN   ExtentunderAward Amount  DistName MandalName  VillageName ExtentUnderDD   PaymentStatus 
                    //PaymentDate
                    lblLAProjectName.Text = dtLA.Rows[0]["ProjectName"].ToString();
                    lblLASyNo.Text = dtLA.Rows[0]["SurveyNo"].ToString();
                    lblLAExtentunderLA.Text = dtLA.Rows[0]["ExtentunderLA"].ToString();
                    lblLAExtentunderPN.Text = dtLA.Rows[0]["ExtentunderPN"].ToString();
                    lblLAExtentunderAward.Text = dtLA.Rows[0]["ExtentunderAward"].ToString();

                    lblLAAmount.Text = dtLA.Rows[0]["Amount"].ToString();
                    lblLADist.Text = dtLA.Rows[0]["DistName"].ToString();
                    lblLAMandal.Text = dtLA.Rows[0]["MandalName"].ToString();
                    lblLAVillage.Text = dtLA.Rows[0]["VillageName"].ToString();
                    lblLAExtentunderDD.Text = dtLA.Rows[0]["ExtentUnderDD"].ToString();
                    lblLAPaymentStatus.Text = dtLA.Rows[0]["PaymentStatus"].ToString();
                    lblLAPaymentDate.Text = dtLA.Rows[0]["PaymentDate"].ToString();

                    #endregion

                    #region " R & R Details "

                    //AssistanceAllowance CattleShed  ResettlementAllowance SpecialProvisions   TransportationAllowance Artisans    Anninuity TotalSanctioned 
                    //ColonyName PlotNo  HouseType HouseStage  ToiletStage Water   Electricity OccupiedTye
                    lblRRProjectName.Text=dtRR.Rows[0]["ProjectName"].ToString();
                    lblRROneTimeassistance.Text = dtRR.Rows[0]["AssistanceAllowance"].ToString();
                    lblRRCattle.Text = dtRR.Rows[0]["CattleShed"].ToString();
                    lblRROnetimeResettlement.Text = dtRR.Rows[0]["ResettlementAllowance"].ToString();
                    lblRRSpecial.Text = dtRR.Rows[0]["SpecialProvisions"].ToString();
                    lblRRTransportation.Text = dtRR.Rows[0]["TransportationAllowance"].ToString();
                    lblRROneTimeAmount.Text = dtRR.Rows[0]["Artisans"].ToString();
                    lblRRChoice.Text = dtRR.Rows[0]["Anninuity"].ToString();
                    lblRRTotal.Text = dtRR.Rows[0]["TotalSanctioned"].ToString();
                    lblRRColonyName.Text = dtRR.Rows[0]["ColonyName"].ToString();
                    lblRRPlotNo.Text = dtRR.Rows[0]["PlotNo"].ToString();
                    lblRRHouseType.Text = dtRR.Rows[0]["HouseType"].ToString();
                    lblRRHouseStage.Text = dtRR.Rows[0]["HouseStage"].ToString();
                    lblRRToiletStage.Text = dtRR.Rows[0]["ToiletStage"].ToString();
                    lblRRWater.Text = dtRR.Rows[0]["Water"].ToString();
                    lblRRElectrification.Text = dtRR.Rows[0]["Electricity"].ToString();
                    lblRROccupiedType.Text = dtRR.Rows[0]["OccupiedTye"].ToString();

                    #endregion

                    #region " Documents "

                    gvDocs.DataSource = dtDocs;
                    gvDocs.DataBind();


                    #endregion

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter valid Aadhaar No');", true);
                    txtAadhaarNo.Text = "";
                    txtAadhaarNo.Focus();
                    return;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void txtAadhaarNo_TextChanged(object sender, EventArgs e)
        {
            try
            {
                hdnOriginalNo.Value = "";

                if (!string.IsNullOrEmpty(txtAadhaarNo.Text))
                {
                    string sAdhaar = txtAadhaarNo.Text.Trim();
                    bool isValidnumber = aadharcard.validateVerhoeff(sAdhaar);
                    if (isValidnumber)
                    {
                        hdnOriginalNo.Value = txtAadhaarNo.Text;
                        string AadharOriginal = "";
                        string MaskAadharNo = "";
                        string last4digits = "";

                        AadharOriginal = txtAadhaarNo.Text;
                        lblAadharno.Text = AadharOriginal;
                        last4digits = txtAadhaarNo.Text.Substring(txtAadhaarNo.Text.Length - 4);
                        MaskAadharNo = "XXXXXXXX" + last4digits;
                        txtAadhaarNo.Text = MaskAadharNo;

                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter valid Aadhaar No');", true);
                        txtAadhaarNo.Focus();
                        txtAadhaarNo.Text = "";
                        return;
                    }
                }

            }
            catch (Exception ex)
            {

                throw;
            }
        }
    }
}