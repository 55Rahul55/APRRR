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
    public partial class BenfDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                    //txtAadhaarNo.Text = "325358968851";
                    divPDetails.Visible = false;
                    divLDetails.Visible = false;
                    divRRDetails.Visible = false;
                    divDocDetils.Visible = false;

                    divPersonalbtn.Visible = false;
                    divLandbtn.Visible = false;
                    divRRbtn.Visible = false;
                    divHousetn.Visible = false;
                }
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

                divPersonalbtn.Visible = true;
                divLandbtn.Visible = true;
                divRRbtn.Visible = true;
                divHousetn.Visible = true;


                divPDetails.Visible = true;
                divLDetails.Visible = true;
                divRRDetails.Visible = true;
                divDocDetils.Visible = true;


                Appendix1Bal objbal = new Appendix1Bal();
                DataSet dsDetails = new DataSet();
                //CFMS_ID

                dsDetails = objbal.GetBenDashboardData(hdnOriginalNo.Value.Trim());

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
                        lblRRColonyName.Text = dtRR.Rows[0]["Colony_Name"].ToString();
                        lblRRPlotNo.Text = dtRR.Rows[0]["Plot_no"].ToString();
                        lblRRDistrict.Text = dtRR.Rows[0]["District"].ToString();
                        lblRRMandal.Text = dtRR.Rows[0]["Mandal"].ToString();
                        lblRRVillage.Text = dtRR.Rows[0]["Village"].ToString();
                        lblRRSy.Text = dtRR.Rows[0]["Sy_No"].ToString();
                        lblRRPlotSize.Text = dtRR.Rows[0]["Plot_Size"].ToString();
                        //lblRROccupiedType.Text = dtRR.Rows[0]["OccupiedTye"].ToString();

                        #endregion
                        
                    }
                    else
                    {
                        divPDetails.Visible = false;
                        divLDetails.Visible = false;
                        divRRDetails.Visible = false;
                        divDocDetils.Visible = false;

                        divPersonalbtn.Visible = false;
                        divLandbtn.Visible = false;
                        divRRbtn.Visible = false;
                        divHousetn.Visible = false;
                        txtAadhaarNo.Text = "";
                        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('No Data Found');", true);
                        return;

                    }
                }
                else
                {
                    divPDetails.Visible = false;
                    divLDetails.Visible = false;
                    divRRDetails.Visible = false;
                    divDocDetils.Visible = false;

                    divPersonalbtn.Visible = false;
                    divLandbtn.Visible = false;
                    divRRbtn.Visible = false;
                    divHousetn.Visible = false;
                    txtAadhaarNo.Text = "";
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('No Data Found');", true);
                    return;

                }




            }
            catch (Exception ex)
            {

                ex.Message.ToString();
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
                    hdnOriginalNo.Value = txtAadhaarNo.Text.Trim();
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
                        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "alert('Please enter valid Aadhaar Number');", true);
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

        protected void btnPatta_Click(object sender, EventArgs e)
        {
            try
            {
                //Session["societyregno"] = "SP" + txtsRegNo.Text;
                string url = "/APRR/Views/DownloadDashboard.aspx?" + QStringEncDecrypt.Encrypt("AadhaarNo=" + hdnOriginalNo.Value.Trim());
                System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "openModal", "window.open('" + url + "' ,'_blank');", true);
                //Response.Redirect("/APRR/Views/DownloadDashboard.aspx?" + QStringEncDecrypt.Encrypt("AadhaarNo=" + hdnOriginalNo.Value.Trim()));
                //string path = DownloadDashboard(hdnOriginalNo.Value.Trim());


                //if (path != string.Empty)
                //{
                //    string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                //    WebClient req = new WebClient();
                //    HttpResponse response = HttpContext.Current.Response;
                //    string filePath = path;
                //    response.Clear();
                //    response.ClearContent();
                //    response.ClearHeaders();
                //    response.Buffer = true;
                //    response.AddHeader("Content-Disposition", "attachment;filename=FormGIII_" + dt + ".pdf");
                //    byte[] data = req.DownloadData(filePath);
                //    //response.BinaryWrite(data);
                //    response.End();
                //}

            }
            catch (Exception ex)
            {

                throw ex;
            }

        }
        public string DownloadDashboard(string AadhaarNo)
        {
            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + AadhaarNo + ".pdf";

            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");

            bool result = false;
            string url = string.Empty;
            //if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + AadhaarNo +  "\\"))
            //{
            //    Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + AadhaarNo +  "\\");
            //}
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/DownloadBenDashboard.aspx?AadhaarNo=" + AadhaarNo;

                    string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs18ACT"] + "\\" + AadhaarNo + "\\" + dt;


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvert.ConvertHtmlToPdf(url, fpath);

                }
                catch (Exception ex)
                {
                    //InsertStatus(lblAppNo.Text.Trim(), servicetype, pdfcretaedDate, service_id, 'N', ex.Message.ToString());
                    ex.Message.ToString();
                    result = false;
                }
            }

            return fpath;
        }

        protected void imgDownload_Click(object sender, ImageClickEventArgs e)
        {
            try
            {
                //Session["societyregno"] = "SP" + txtsRegNo.Text;
                string url = "/APRR/Views/DownloadDashboard.aspx?" + QStringEncDecrypt.Encrypt("AadhaarNo=" + hdnOriginalNo.Value.Trim());
                System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "openModal", "window.open('" + url + "' ,'_blank');", true);
            }
            catch (Exception ex)
            {
                throw ex;
            }


        }
    }
}