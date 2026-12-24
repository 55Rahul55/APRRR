using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class BrownDataEntryAward_2 : System.Web.UI.Page
    {
        UsersBAL ubal = new UsersBAL();
        CommonUtility commonUtility1 = new CommonUtility();
        protected void Page_Load(object sender, EventArgs e)
        {

            Page.MaintainScrollPositionOnPostBack = true;
            if (Session["LoginUserName"] == null)
            {
                Response.Redirect("/APRR/Views/Login.aspx");
            }
            else
            {
                if (!IsPostBack)
                {

                    BindDistrictsForLandDetailsSection();
                    BindDistricts_OfLandOfLandUnderScheme2();
                    BindDistricts_OfLandBeingAccquiredUnderScheme2();
                    BindDistricts_OfferForDevelopment();
                    BindDistricts_OfferForDevelopmentLand2Land();
                    Bindbanks();
                    BindMultFactor();
                    //if (Session["ShowSuccess"] != null)
                    //{
                    //    string msg = Session["ShowSuccess"].ToString();
                    //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", $"Message('Success','{msg}','success');", true);
                    //    Session["ShowSuccess"] = null;
                    //    return;
                    //}
                    if (!string.IsNullOrEmpty(Request.QueryString["?enc"]))
                    {
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string path = QStringEncDecrypt.Decrypt(encryptedqstring);
                        if (path.Contains("rowid"))
                        {
                            string[] QueryStringparameters = path.Split(new char[] { '&' });
                            if (QueryStringparameters != null)
                            {
                                hdnrowid.Value = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                                hdnawardno.Value = QueryStringparameters[1].Split('=')[1].ToString().Trim();
                                Bindsaveddetails();
                            }
                        }
                    }
                    else
                    {
                        hdnawardno.Value = "";
                    }
                }
                Bindradiodivs();
            }
        }

        public void Bindsaveddetails()
        {
            DataSet ds = ubal.GetBrownDataEntrydetailsbyawardno(hdnawardno.Value);

            DataTable dtMainAward = ds.Tables.Count > 0 ? ds.Tables[0] : null;
            DataTable dtLandDetails = ds.Tables.Count > 1 ? ds.Tables[1] : null;
            DataTable dtRFCT23 = ds.Tables.Count > 2 ? ds.Tables[2] : null;
            DataTable dtRFCT3 = ds.Tables.Count > 3 ? ds.Tables[3] : null;

            // Save in ViewState if needed
            ViewState["ownerdt"] = null;
            ViewState["landtodt"] = null;
            ViewState["devlandtodt"] = null;
            ViewState["ownerdt"] = dtLandDetails;
            if (dtLandDetails.Rows.Count > 0)
            {
                GrdAppro.DataSource = dtLandDetails;
                GrdAppro.DataBind();
                GrdAppro.Visible = true;
                GrdAppro.UseAccessibleHeader = true;
                GrdAppro.HeaderRow.TableSection = TableRowSection.TableHeader;
                calculatetotal(dtLandDetails);
            }
            else
            {
                GrdAppro.DataSource = dtLandDetails;
                GrdAppro.DataBind();
                GrdAppro.Visible = false;

            }



            if (dtMainAward.Rows[0]["Is_Schedule_2_RFCT_LARR_Act"] != DBNull.Value)
            {
                rbtnlstlandtoland.SelectedValue = dtMainAward.Rows[0]["Is_Schedule_2_RFCT_LARR_Act"].ToString();
                if (rbtnlstlandtoland.SelectedValue.ToString() == "Y")
                {
                    divlandtoland.Attributes.Add("style", "display:block;");
                }
                else
                {
                    divlandtoland.Attributes.Add("style", "display:none;");
                }
            }
            else
            {
                divlandtoland.Attributes.Add("style", "display:none;");
            }

            if (dtMainAward.Rows[0]["IS_Schedule_3_RFCT_LARR_Act"] != DBNull.Value)
            {
                rbtnlstdevloped.SelectedValue = dtMainAward.Rows[0]["IS_Schedule_3_RFCT_LARR_Act"].ToString();
                if (rbtnlstdevloped.SelectedValue.ToString() == "Y")
                {
                    divdeveloped.Attributes.Add("style", "display:block;");
                }
                else
                {
                    divdeveloped.Attributes.Add("style", "display:none;");
                }
            }
            else
            {
                divdeveloped.Attributes.Add("style", "display:none;");
            }
            if (dtMainAward.Rows[0]["Req_Accordance"] != DBNull.Value)
            {
                if (dtMainAward.Rows[0]["Req_Accordance"].ToString()== "LA Act 1894")
                {
                    pnl2013.Attributes.Add("style", "display:none;");
                }
                else
                {
                    pnl2013.Attributes.Add("style", "display:block;");
                    ViewState["landtodt"] = dtRFCT23;
                    gvLandtoland.DataSource = dtRFCT23;
                    gvLandtoland.DataBind();
                    ViewState["devlandtodt"] = dtRFCT3;
                    gvdevland.DataSource = dtRFCT3;
                    gvdevland.DataBind();
                }
            }
           
            BindMainAward(dtMainAward);
        }
        private void BindMainAward(DataTable dt)
        {
            if (dt == null || dt.Rows.Count == 0) return;

            DataRow dr = dt.Rows[0];

            txtProjectName.Text = dr["Project_Name"].ToString();
            txtAwardNo.Text = dr["Reg_Award_No"].ToString();
            txtNameOfTheLao.Text = dr["LAO_Name"].ToString();
            //newly added (ahk)
           
            txtTotalExtentnew.Text = dr["Total_Extent"].ToString();
            txtTotalAwardAmountnew.Text = dr["Total_Award_Amount"].ToString();
            //txtDateOfIssue.Text = commonUtility1.FormatDate(dr["Issue_Date"]);
            txtDateOfIssue.Text = commonUtility1.FormatDate(dr["Issue_Date"]);
            txtPnNo.Text = dr["PN_No"].ToString();
            txtPnIssuedDate.Text = commonUtility1.FormatDate(dr["PN_Issued_Date"]);// commonUtility1.FormatDate(dr["PN_Issued_Date"]);
            txtPNPublicationGazetteNo.Text = dr["PN_Publication_Gazette_Number"].ToString();
            txtPNPublicationDate.Text = commonUtility1.FormatDate(dr["PN_Publication_Date"]);
          
            //txtLocalityOfPublication.Text= dr["PN_Locality_Publication"] == DBNull.Value ? "" : dr["PN_Locality_Publication"].ToString();
            //txtPublicationNo.Text = dr["PN_Publication_No"].ToString();
            txtLocalityPublicationDate.Text = commonUtility1.FormatDate(dr["PN_Locality_Publication_Date"]);
            txtPNPublicationNewsPaper.Text = dr["PN_Publication_News_paper"] == DBNull.Value ? "" : dr["PN_Publication_News_paper"].ToString();
            txtdateofpublicationn1.Text = commonUtility1.FormatDate(dr["PN_Publication_News_paper_Date"]);
            txtPNPublicationNewsPaper2.Text = dr["PN_Publication_News_paper2"] == DBNull.Value ? "" : dr["PN_Publication_News_paper2"].ToString();
            txtdateofpublicationn2.Text = commonUtility1.FormatDate(dr["PN_Publication_News_paper2_Date"]);

            txtDDNo.Text = dr["DD_No"] == DBNull.Value ? "" : dr["DD_No"].ToString();
            txtDDIssuedDate.Text = commonUtility1.FormatDate(dr["DD_Issued_Date"]);

            txtDDPublicationGzteNumber.Text = dr["DD_Publication_Gazette_Number"] == DBNull.Value ? "" : dr["DD_Publication_Gazette_Number"].ToString();

            txtDDPublicationDate.Text = commonUtility1.FormatDate(dr["DD_Publication_Date"]);

            //txtDDLocalityOfPublication.Text = dr["DD_Locality_of_Publication"] == DBNull.Value ? "" : dr["DD_Locality_of_Publication"].ToString();

            //txtDDPublicationNo.Text = dr["DD_Publication_No"] == DBNull.Value ? "" : dr["DD_Publication_No"].ToString();

            txtDDLocalityPublicationDate.Text = commonUtility1.FormatDate(dr["DD_Locality_Publication_Date"]);

            txtDDPublicationNewsPaper.Text = dr["DD_Publication_News_paper"] == DBNull.Value ? "" : dr["DD_Publication_News_paper"].ToString();
            txtDDPublicationdateNewsPapern1.Text = commonUtility1.FormatDate(dr["DD_Publication_News_paper_Date"]);
            txtDDPublicationNewsPaper2.Text = dr["DD_Publication_News_paper2"] == DBNull.Value ? "" : dr["DD_Publication_News_paper2"].ToString();
            txtDDPublicationdateNewsPapern2.Text = commonUtility1.FormatDate(dr["DD_Publication_News_paper2_Date"]);
         
            txtMarketValuePerAcre.Text = dr["Market_Value_Per_Acre"] == DBNull.Value ? "" : dr["Market_Value_Per_Acre"].ToString();
           
            if (dr["Req_Accordance"] != DBNull.Value)
            {
                ddlReqTakenWith.SelectedValue = dr["Req_Accordance"].ToString();
            }
            if (ddlReqTakenWith.SelectedValue.ToString() == "LA Act 1894")
            {
                lblnameaddress.InnerText = "Name & Address of the Civil Court";
                lblReferredto.InnerText = "Referred to Civil Court under Section 18 of LA Act 1894";
                lblpaymentcompensation.InnerText = "Payment of Compensation/Deposit of same in Civil Court under Section 18 of LA Act 1894";
            }
            else
            {
                lblnameaddress.InnerText = "Name & Address of the LARR Authority";
                lblReferredto.InnerText = "Referred to LARR Authority under Section 64 of LARR Act";
                lblpaymentcompensation.InnerText = "Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act";
            }
            if (dr["Market_value_land_multiplication"] != DBNull.Value)
            {
                ddlMultiplicationFactor.SelectedValue = dr["Market_value_land_multiplication"].ToString();
            }
            txtAdditionalCompensation.Text = dr["Basic_Additional_compensation_market_value"] == DBNull.Value ? "" : dr["Basic_Additional_compensation_market_value"].ToString();
            //  txtDamages.Text = dr["Basic_Damage_under_sec_23_30"] == DBNull.Value ? "" : dr["Basic_Damage_under_sec_23_30"].ToString();
            txtParticularOfAbatement.Text = dr["Particulars_abatement_Government_Revenue"] == DBNull.Value ? "" : dr["Particulars_abatement_Government_Revenue"].ToString();
            txtApportionmentCmpstn.Text = dr["Apportionment_amount_compensation"] == DBNull.Value ? "" : dr["Apportionment_amount_compensation"].ToString();
            if (dr["Is_Section_64_LARR_Act"] != DBNull.Value)
            {
                rbtnRefferedToLarr.SelectedValue = dr["Is_Section_64_LARR_Act"].ToString();
              
                //if (rbtnRefferedToLarr.SelectedValue.ToString() == "Y")
                //{
                //    txtReferredToLarr.Attributes.Add("style", "display:block;");
                //    txtReferredToLarr.Text = dr["Section_64_LARR_Act"] == DBNull.Value ? "" : dr["Section_64_LARR_Act"].ToString();
                //}
                //else
                //{
                //    txtReferredToLarr.Attributes.Add("style", "display:none;");
                //    txtReferredToLarr.Text = "";
                //}
            }
            //else
            //{
            //    txtReferredToLarr.Attributes.Add("style", "display:none;");
            //    txtReferredToLarr.Text = "";
            //}
            if (dr["Is_Section_77_LARR_Act"] != DBNull.Value)
            {
                rbtnPaymentOfCmpstn.SelectedValue = dr["Is_Section_77_LARR_Act"].ToString();
                if (rbtnPaymentOfCmpstn.SelectedValue.ToString() == "Y")
                {
                    divpayment.Attributes.Add("style", "display:block;");
                    txtPaymentOfCmpstn.Text = dr["Section_77_LARR_Act"] == DBNull.Value ? "" : dr["Section_77_LARR_Act"].ToString();
                    txtNameAddressLARRAuthority.Text = dr["Address_LARR_Authority"] == DBNull.Value ? "" : dr["Address_LARR_Authority"].ToString();
                    txtAmountDepositedRs.Text = dr["Amount_Deposited"] == DBNull.Value ? "" : dr["Amount_Deposited"].ToString();
                    txtReferenceOfDeposit.Text = dr["Reference_deposit"] == DBNull.Value ? "" : dr["Reference_deposit"].ToString();
                }
                else
                {
                    divpayment.Attributes.Add("style", "display:none;");
                    txtPaymentOfCmpstn.Text = "";
                    txtNameAddressLARRAuthority.Text = "";
                    txtAmountDepositedRs.Text = "";
                    txtReferenceOfDeposit.Text = "";
                }
            }
            else
            {
                divpayment.Attributes.Add("style", "display:none;");
                txtPaymentOfCmpstn.Text = "";
                txtNameAddressLARRAuthority.Text = "";
                txtAmountDepositedRs.Text = "";
                txtReferenceOfDeposit.Text = "";
            }

            if (dr["Is_Possession_Taken"] != DBNull.Value)
            {
                rdpossessiontaken.SelectedValue = dr["Is_Possession_Taken"].ToString();
                if (rdpossessiontaken.SelectedValue.ToString() == "Y")
                {
                    divpossession.Attributes.Add("style", "display:block;");
                    txtDatePossessionTaken.Text = commonUtility1.FormatDate(dr["under_Section_38_1_40_1_Act"]);
                    txtDateAuthorityToDoSo.Text = dr["under_Section_40_1_giving_authority"] == DBNull.Value ? "" : dr["under_Section_40_1_giving_authority"].ToString();
                    txtpossessionofficername.Text = dr["Possession_TakenBy"] == DBNull.Value ? "" : dr["Possession_TakenBy"].ToString();
                    if (dr["Possession_Copy_FilePath"].ToString()!="")
                    {
                        hlpossessioncopypath.Visible = true;
                        string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dr["Possession_Copy_FilePath"].ToString().Trim());

                        hlpossessioncopypath.NavigateUrl = url1;
                        hndpossessiondocpath.Value = dr["Possession_Copy_FilePath"].ToString();
                    }
                    else
                    {
                        hndpossessiondocpath.Value = "";
                        hlpossessioncopypath.Visible = false;
                    }
                    if (dr["Panchanama_Copy_FilePath"].ToString() != "")
                    {
                        hlpanchnama.Visible = true;
                        string url2 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dr["Panchanama_Copy_FilePath"].ToString().Trim());

                        hlpanchnama.NavigateUrl = url2;
                        hdnpanchanampath.Value = dr["Panchanama_Copy_FilePath"].ToString();
                    }
                    else
                    {
                        hlpanchnama.Visible = false;
                        hdnpanchanampath.Value = "";
                    }

                 
                }
                else
                {
                    divpossession.Attributes.Add("style", "display:none;");
                    txtDatePossessionTaken.Text = "";
                    txtDateAuthorityToDoSo.Text = "";
                    txtpossessionofficername.Text = "";
                    hndpossessiondocpath.Value = "";
                    hdnpanchanampath.Value = "";

                }
            }
            else
            {
                divpossession.Attributes.Add("style", "display:none;");
                txtDatePossessionTaken.Text = "";
                txtDateAuthorityToDoSo.Text = "";
                txtpossessionofficername.Text = "";
                hndpossessiondocpath.Value = "";
                hdnpanchanampath.Value = "";
            }

            if (dr["Is_Save_Submit"].ToString() == "Y")
            {
                lnksubmit.Visible = false;
                lnksave.Visible = false;
            }
            else
            {
                lnksubmit.Visible = true;
                lnksave.Visible = true;
            }

            if (dr["Proceedings_Copy_FilePath"] != DBNull.Value)
            {
                h1Proceedingscopy.Visible = true;
                string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dr["Proceedings_Copy_FilePath"].ToString().Trim());

                h1Proceedingscopy.NavigateUrl = url1;
                hdnpath.Value = dr["Proceedings_Copy_FilePath"].ToString();
            }
            else
            {
                hdnpath.Value = "";
            }
            if (dr["PN_FilePath"] != DBNull.Value)
            {
                hlpnfile.Visible = true;
                string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dr["PN_FilePath"].ToString().Trim());

                hlpnfile.NavigateUrl = url1;
                hdnuploadpnpath.Value = dr["PN_FilePath"].ToString();
            }
            else
            {
                hdnuploadpnpath.Value ="";
            }
            if (dr["DD_FilePath"] != DBNull.Value)
            {
                hldeclarationFile.Visible = true;
                string url1 = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dr["DD_FilePath"].ToString().Trim());
                hldeclarationFile.NavigateUrl = url1;
                hdnuploadDeclarationPath.Value = dr["DD_FilePath"].ToString();
            }
            else
            {
                hdnuploadDeclarationPath.Value = "";
            }

           
        }

        public void BindMultFactor()
        {
            Appendix1Bal objbal = new Appendix1Bal();
            DataTable dtMF = new DataTable();
            ddlMultiplicationFactor.Items.Clear();
            try
            {
                dtMF = objbal.GetMultiplicationFactorAward();
                if (dtMF.Rows.Count > 0)
                {
                    ddlMultiplicationFactor.DataSource = dtMF;
                    ddlMultiplicationFactor.DataTextField = "Name"; //ID, Name, Factor_Value	
                    ddlMultiplicationFactor.DataValueField = "ID";
                    ddlMultiplicationFactor.DataBind();
                }
                ddlMultiplicationFactor.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }
        public void Bindbanks()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlNameOfTheBank.Items.Clear();

            dtDist = objbal.GetbanksFormIX().Tables[0];
            if (dtDist.Rows.Count > 0)
            {
                ddlNameOfTheBank.DataSource = dtDist;
                ddlNameOfTheBank.DataTextField = "BankName"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                ddlNameOfTheBank.DataValueField = "ID";
                ddlNameOfTheBank.DataBind();
            }
            ddlNameOfTheBank.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));
        }
        public void BindDistrictsForLandDetailsSection()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public void BindMandalForLandDetailsSection()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                ddlMandal.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandal.DataSource = dtMandal;
                    ddlMandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandal.DataValueField = "MandalID";
                    ddlMandal.DataBind();
                }
                ddlMandal.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void BindVillagesForLandDetailsSection()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim());
                ddlVillage.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillage.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillage.DataTextField = "VillageName";
                    ddlVillage.DataValueField = "VillageID";
                    ddlVillage.DataBind();
                }
                ddlVillage.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        #region DetailsOfLand2Land For Scheme 2
        public void BindDistricts_OfLandOfLandUnderScheme2()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict_Land2LandUnderScheme2.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict_Land2LandUnderScheme2.DataSource = dtDist;
                    ddlDistrict_Land2LandUnderScheme2.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict_Land2LandUnderScheme2.DataValueField = "DistID";
                    ddlDistrict_Land2LandUnderScheme2.DataBind();
                }
                ddlDistrict_Land2LandUnderScheme2.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public void BindMandalOfLandOfLandUnderScheme2()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict_Land2LandUnderScheme2.SelectedValue.Trim());
                ddlMandal_Land2LandUnderScheme2.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandal_Land2LandUnderScheme2.DataSource = dtMandal;
                    ddlMandal_Land2LandUnderScheme2.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandal_Land2LandUnderScheme2.DataValueField = "MandalID";
                    ddlMandal_Land2LandUnderScheme2.DataBind();
                }
                ddlMandal_Land2LandUnderScheme2.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void BindVillagesOfLandOfLandUnderScheme2()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict_Land2LandUnderScheme2.SelectedValue.ToString().Trim(),
                    ddlMandal_Land2LandUnderScheme2.SelectedValue.ToString().Trim());
                ddlvillageName_Land2LandUnderScheme2.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlvillageName_Land2LandUnderScheme2.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlvillageName_Land2LandUnderScheme2.DataTextField = "VillageName";
                    ddlvillageName_Land2LandUnderScheme2.DataValueField = "VillageID";
                    ddlvillageName_Land2LandUnderScheme2.DataBind();
                }
                ddlvillageName_Land2LandUnderScheme2.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        #endregion
        #region Details OfLandBeingAccquired Under Scheme 2
        public void BindDistricts_OfLandBeingAccquiredUnderScheme2()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict_LandBeingAccUnderScheme2.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict_LandBeingAccUnderScheme2.DataSource = dtDist;
                    ddlDistrict_LandBeingAccUnderScheme2.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict_LandBeingAccUnderScheme2.DataValueField = "DistID";
                    ddlDistrict_LandBeingAccUnderScheme2.DataBind();
                }
                ddlDistrict_LandBeingAccUnderScheme2.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public void BindMandalOfLandBeingAccquiredUnderScheme2()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict_LandBeingAccUnderScheme2.SelectedValue.Trim());
                ddlMandal_LandBeingAccUnderScheme2.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandal_LandBeingAccUnderScheme2.DataSource = dtMandal;
                    ddlMandal_LandBeingAccUnderScheme2.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandal_LandBeingAccUnderScheme2.DataValueField = "MandalID";
                    ddlMandal_LandBeingAccUnderScheme2.DataBind();
                }
                ddlMandal_LandBeingAccUnderScheme2.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void BindVillagesOfLandBeingAccquiredUnderScheme2()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict_LandBeingAccUnderScheme2.SelectedValue.ToString().Trim(),
                    ddlMandal_LandBeingAccUnderScheme2.SelectedValue.ToString().Trim());
                ddlVillage_LandBeingAccUnderScheme2.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillage_LandBeingAccUnderScheme2.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillage_LandBeingAccUnderScheme2.DataTextField = "VillageName";
                    ddlVillage_LandBeingAccUnderScheme2.DataValueField = "VillageID";
                    ddlVillage_LandBeingAccUnderScheme2.DataBind();
                }
                ddlVillage_LandBeingAccUnderScheme2.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        #endregion

        #region Offer For Development
        public void BindDistricts_OfferForDevelopment()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrictLandBeignAccr.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrictLandBeignAccr.DataSource = dtDist;
                    ddlDistrictLandBeignAccr.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrictLandBeignAccr.DataValueField = "DistID";
                    ddlDistrictLandBeignAccr.DataBind();
                }
                ddlDistrictLandBeignAccr.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public void BindMandal_OfferForDevelopment()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrictLandBeignAccr.SelectedValue.Trim());
                ddlMandalLandBeingAccr.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandalLandBeingAccr.DataSource = dtMandal;
                    ddlMandalLandBeingAccr.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandalLandBeingAccr.DataValueField = "MandalID";
                    ddlMandalLandBeingAccr.DataBind();
                }
                ddlMandalLandBeingAccr.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void BindVillages_OfferForDevelopment()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrictLandBeignAccr.SelectedValue.ToString().Trim(),
                    ddlMandalLandBeingAccr.SelectedValue.ToString().Trim());
                ddlVillageLandBeingAccr.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillageLandBeingAccr.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillageLandBeingAccr.DataTextField = "VillageName";
                    ddlVillageLandBeingAccr.DataValueField = "VillageID";
                    ddlVillageLandBeingAccr.DataBind();
                }
                ddlVillageLandBeingAccr.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        #endregion
        #region OfferForDevelopment Land2Land
        public void BindDistricts_OfferForDevelopmentLand2Land()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict_Land2LandProv4.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict_Land2LandProv4.DataSource = dtDist;
                    ddlDistrict_Land2LandProv4.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict_Land2LandProv4.DataValueField = "DistID";
                    ddlDistrict_Land2LandProv4.DataBind();
                }
                ddlDistrict_Land2LandProv4.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public void BindMandal_OfferForDevelopmentLand2Land()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict_Land2LandProv4.SelectedValue.Trim());
                ddlMandal_Land2LandProv4.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandal_Land2LandProv4.DataSource = dtMandal;
                    ddlMandal_Land2LandProv4.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandal_Land2LandProv4.DataValueField = "MandalID";
                    ddlMandal_Land2LandProv4.DataBind();
                }
                ddlMandal_Land2LandProv4.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void BindVillages_OfferForDevelopmentLand2Land()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict_Land2LandProv4.SelectedValue.ToString().Trim(),
                    ddlMandal_Land2LandProv4.SelectedValue.ToString().Trim());
                ddlvillageName_Land2LandProv4.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlvillageName_Land2LandProv4.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlvillageName_Land2LandProv4.DataTextField = "VillageName";
                    ddlvillageName_Land2LandProv4.DataValueField = "VillageID";
                    ddlvillageName_Land2LandProv4.DataBind();
                }
                ddlvillageName_Land2LandProv4.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        #endregion
        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindMandalForLandDetailsSection();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindVillagesForLandDetailsSection();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        protected void ddlDistrict_LandBeingAccUnderScheme2_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindMandalOfLandBeingAccquiredUnderScheme2();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void ddlMandal_LandBeingAccUnderScheme2_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindVillagesOfLandBeingAccquiredUnderScheme2();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        protected void ddlDistrict_Land2LandUnderScheme2_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindMandalOfLandOfLandUnderScheme2();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void ddlMandal_Land2LandUnderScheme2_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindVillagesOfLandOfLandUnderScheme2();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        protected void ddlDistrictLandBeignAccr_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindMandal_OfferForDevelopment();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void ddlMandalLandBeingAccr_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindVillages_OfferForDevelopment();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void ddlDistrict_Land2LandProv4_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindMandal_OfferForDevelopmentLand2Land();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void ddlMandal_Land2LandProv4_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindVillages_OfferForDevelopmentLand2Land();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        public void clearlanddetails()
        {
            ddlDistrict.ClearSelection();
            ddlMandal.Items.Clear();
            ddlVillage.Items.Clear();
            txtSurveyNoSubDivision.Text = "";
            txtExtentInAcres.Text = "";
            txtBankAccountNo.Text = "";
            ddlNameOfTheBank.ClearSelection();
            txtClassification.Text = "";
            txtLandType.Text = "";
            txtNameOfIntrstPerson.Text = "";

            txtNatureOfIntrest.Text = "";
            txtIFSCCode.Text = "";
            txtBranch.Text = "";
            txtAmountfrTreesImmThings.Text = "";
            txtAmountForCrops.Text = "";
            txtDamages.Text = "";
            txtBasicValue.Text = "";
            txtFinalAwardAmount.Text = "";

        }

        public void Bindradiodivs()
        {
            //if (rbtnRefferedToLarr.SelectedValue.ToString() == "Y")
            //{
            //    txtReferredToLarr.Attributes.Add("style", "display:block;");
            //}
            //else
            //{
            //    txtReferredToLarr.Attributes.Add("style", "display:none;");
            //}
            if (rbtnPaymentOfCmpstn.SelectedValue.ToString() == "Y")
            {
                divpayment.Attributes.Add("style", "display:block;");
            }
            else
            {
                divpayment.Attributes.Add("style", "display:none;");
            }
            if (rbtnlstlandtoland.SelectedValue.ToString() == "Y")
            {
                divlandtoland.Attributes.Add("style", "display:block;");
            }
            else
            {
                divlandtoland.Attributes.Add("style", "display:none;");
            }
            if (rbtnlstdevloped.SelectedValue.ToString() == "Y")
            {
                divdeveloped.Attributes.Add("style", "display:block;");
            }
            else
            {
                divdeveloped.Attributes.Add("style", "display:none;");
            }
            if (rdpossessiontaken.SelectedValue.ToString() == "Y")
            {
                divpossession.Attributes.Add("style", "display:block;");
            }
            else
            {
                divpossession.Attributes.Add("style", "display:none;");
            }
        }

        #region Land details
        protected void lnkadd_Click(object sender, EventArgs e)
        {
            DataTable dtAGbody = new DataTable();
            bool validationflag = false;
            try
            {
                if (ddlDistrict.SelectedIndex == 0)
                {
                    //Message('Error!','Please Select All Feilds','error');
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select District','error');", true);
                    ddlDistrict.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlMandal.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Mandal','error');", true);
                    ddlMandal.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlVillage.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Village','error');", true);
                    ddlVillage.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtSurveyNoSubDivision.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Survey No','error');", true);
                    txtSurveyNoSubDivision.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtExtentInAcres.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter RSR Total Extent in Acres','error');", true);
                    txtExtentInAcres.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtClassification.Text))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Classification of Land','error');", true);
                    txtClassification.Focus();
                    validationflag = true;
                    return;
                }
                //if (ddlLandType.SelectedIndex == 0)
                if (string.IsNullOrEmpty(txtLandType.Text))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Land type','error');", true);
                    txtLandType.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtNameOfIntrstPerson.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Name of the Land Owner','error');", true);
                    txtNameOfIntrstPerson.Focus();
                    validationflag = true;
                    return;
                }
                //if (string.IsNullOrEmpty(txtNatureOfIntrest.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Nature Of Interest','error');", true);
                //    txtNatureOfIntrest.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtBankAccountNo.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Bank Account No.','error');", true);
                //    txtBankAccountNo.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (ddlNameOfTheBank.SelectedValue == "")
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Bank name','error');", true);
                //    ddlNameOfTheBank.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtIFSCCode.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter IFSC Code','error');", true);
                //    txtIFSCCode.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtBranch.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Branch name','error');", true);
                //    txtBranch.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtAmountfrTreesImmThings.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Amount allowed for trees, houses or any other immovable things (Rs.)','error');", true);
                //    txtAmountfrTreesImmThings.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtAmountForCrops.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Amount allowed for crops (Rs.)','error');", true);
                //    txtAmountForCrops.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtBasicValue.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Basic Value','error');", true);
                //    txtBasicValue.Focus();
                //    validationflag = true;
                //    return;
                //}
                //if (string.IsNullOrEmpty(txtFinalAwardAmount.Text.Trim()))
                //{
                //    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Final Award Amount','error');", true);
                //    txtFinalAwardAmount.Focus();
                //    validationflag = true;
                //    return;
                //}
                if (validationflag == false)
                {
                    string bankName = ddlNameOfTheBank.SelectedValue == "" ? "" : ddlNameOfTheBank.SelectedValue;
                    DataTable edt = new DataTable();

                    edt.Columns.Add("Land_District");//

                    edt.Columns.Add("Land_Mandal");

                    edt.Columns.Add("Land_Village");

                    edt.Columns.Add("Land_SurveyNo");
                    edt.Columns.Add("Land_Extent");
                    edt.Columns.Add("Land_Bank_AC_No");
                    edt.Columns.Add("Land_Bank_Name");

                    edt.Columns.Add("Land_Classification");
                    edt.Columns.Add("Land_Type");
                    edt.Columns.Add("Land_Name_Interested_Person");
                    edt.Columns.Add("Land_Nature_Interest");
                    edt.Columns.Add("Land_IFSC_Code");
                    edt.Columns.Add("Land_Branch");
                    edt.Columns.Add("Amount_allowed_trees_houses_other");
                    edt.Columns.Add("Amount_allowed_crops");
                    edt.Columns.Add("Basic_Damage_under_sec_23_30");

                    edt.Columns.Add("Land_District_Name");//

                    edt.Columns.Add("Land_Mandal_Name");

                    edt.Columns.Add("Land_Village_Name");
                    edt.Columns.Add("Land_Bank");
                    edt.Columns.Add("Basic_value");
                    edt.Columns.Add("Finel_Award_Amount");

                    // Added Payment mode radio button (07-05-26)
                    edt.Columns.Add("Payment_Mode");
                    //For Calculation(ahk)

                    if (ViewState["ownerdt"] != null)
                    {
                        dtAGbody = ViewState["ownerdt"] as DataTable;
                        foreach (DataRow edr in dtAGbody.Rows)
                        {

                            edt.Rows.Add(edr["Land_District"], edr["Land_Mandal"], edr["Land_Village"]
                                , edr["Land_SurveyNo"], edr["Land_Extent"], edr["Land_Bank_AC_No"], edr["Land_Bank_Name"], edr["Land_Classification"], edr["Land_Type"], edr["Land_Name_Interested_Person"]
                                , edr["Land_Nature_Interest"], edr["Land_IFSC_Code"], edr["Land_Branch"], edr["Amount_allowed_trees_houses_other"], edr["Amount_allowed_crops"], edr["Basic_Damage_under_sec_23_30"], edr["Land_District_Name"], edr["Land_Mandal_Name"]
                                 , edr["Land_Village_Name"], edr["Land_Bank"], edr["Basic_value"], edr["Finel_Award_Amount"] , edr["Payment_Mode"]
                                );
                        }
                    }

                    // payment mode changes (07-05-26)
                    string PaymentMode = "";

                    if (RadioButton1.Checked)
                    {
                        PaymentMode = "Y";
                    }
                    else if (RadioButton2.Checked)
                    {
                        PaymentMode = "N";
                    }
                    edt.Rows.Add(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString()
                            , txtSurveyNoSubDivision.Text.Trim(), txtExtentInAcres.Text.Trim(), txtBankAccountNo.Text.Trim(), bankName, txtClassification.Text, txtLandType.Text, txtNameOfIntrstPerson.Text
                            , txtNatureOfIntrest.Text.Trim(), txtIFSCCode.Text.Trim(), txtBranch.Text.Trim(), txtAmountfrTreesImmThings.Text.Trim(), txtAmountForCrops.Text.Trim(), string.IsNullOrWhiteSpace(txtDamages.Text) ? null : txtDamages.Text.Trim(), ddlDistrict.SelectedItem.Text, ddlMandal.SelectedItem.Text
                            , ddlVillage.SelectedItem.Text, ddlNameOfTheBank.SelectedItem.Text, txtBasicValue.Text.Trim(), txtFinalAwardAmount.Text.Trim(), PaymentMode
                            );

                    ViewState["ownerdt"] = edt;
                    GrdAppro.Visible = true;
                    GrdAppro.DataSource = edt;
                    GrdAppro.DataBind();
                    calculatetotal(edt);
                    GrdAppro.UseAccessibleHeader = true;
                    GrdAppro.HeaderRow.TableSection = TableRowSection.TableHeader;
                    clearlanddetails();
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void calculatetotal(DataTable edt)
        {
            decimal totalExtent = 0;
            decimal totalAward = 0;
            decimal extent = 0, award = 0, newExtent = 0, newAward = 0;
            foreach (DataRow edr in edt.Rows)
            {
                if (decimal.TryParse(edr["Land_Extent"].ToString(), out extent))
                {
                    totalExtent += extent;
                }

                if (decimal.TryParse(edr["Finel_Award_Amount"].ToString(), out award))
                {
                    totalAward += award;
                }
            }
            txtTotalExtentnew.Text = totalExtent.ToString();
            txtTotalAwardAmountnew.Text = totalAward.ToString();
        }

        protected void DeleteDetails(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["ownerdt"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["ownerdt"] = dt;
               
                calculatetotal(dt);
                if (dt.Rows.Count==0)
                {
                  
                    GrdAppro.Visible = false;
                }
                else
                {
                    GrdAppro.DataSource = dt;
                    GrdAppro.DataBind();
                }
                //gvAGFinal.Visible = true;
                //if (dt.Rows.Count==0)
                //{
                //    gvAGFinal.Visible = false;
                //}

                //BindAGFinalData();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        protected void GrdAppro_PreRender(object sender, EventArgs e)
        {
            if (GrdAppro.Rows.Count > 0)
            {
                GrdAppro.UseAccessibleHeader = true;
                GrdAppro.HeaderRow.TableSection = TableRowSection.TableHeader;
                GrdAppro.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void GrdAppro_RowCreated(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.EmptyDataRow)
            {
                e.Row.Cells.Clear();
                //TableCell cell = new TableCell();
                //cell.ColumnSpan = GrdAppro.Columns.Count;
                //cell.Text = "No Records Found";
                //cell.HorizontalAlign = HorizontalAlign.Center;
                //e.Row.Cells.Add(cell);
            }
        }

        #endregion

        #region Land to Land
        protected void lnkaddlandtoland_Click(object sender, EventArgs e)
        {
            DataTable dtAGbody = new DataTable();
            bool validationflag = false;
            try
            {
                if (ddlDistrict_LandBeingAccUnderScheme2.SelectedIndex == 0)
                {
                    //Message('Error!','Please Select All Feilds','error');
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land being Acquired District','error');", true);
                    ddlDistrict_LandBeingAccUnderScheme2.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlMandal_LandBeingAccUnderScheme2.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land being Acquired Mandal','error');", true);
                    ddlMandal_LandBeingAccUnderScheme2.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlVillage_LandBeingAccUnderScheme2.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land being Acquired Village','error');", true);
                    ddlVillage_LandBeingAccUnderScheme2.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtSyNoacq2.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Details of Land being Acquired Survey No','error');", true);
                    txtSurveyNoSubDivision.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtExtentacq2.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Details of Land being Acquired Extent in Acres','error');", true);
                    txtExtentInAcres.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlDistrict_Land2LandUnderScheme2.SelectedIndex == 0)
                {
                    //Message('Error!','Please Select All Feilds','error');
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land to Land Provided District','error');", true);
                    ddlDistrict_Land2LandUnderScheme2.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlMandal_Land2LandUnderScheme2.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land to Land Provided Mandal','error');", true);
                    ddlMandal_Land2LandUnderScheme2.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlvillageName_Land2LandUnderScheme2.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land to Land Provided Village','error');", true);
                    ddlvillageName_Land2LandUnderScheme2.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtSyNoprov2.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Details of Land to Land Provided Survey No','error');", true);
                    txtSyNoprov2.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtExtentprov2.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Details of Land to Land Provided Extent in Acres','error');", true);
                    txtExtentprov2.Focus();
                    validationflag = true;
                    return;
                }
                if (validationflag == false)
                {
                    DataTable edt = new DataTable();

                    edt.Columns.Add("LBA_2_District");//

                    edt.Columns.Add("LBA_2_Mandal");

                    edt.Columns.Add("LBA_2_Village");

                    edt.Columns.Add("LBA_2_SyNo");
                    edt.Columns.Add("LBA_2_Extent");

                    edt.Columns.Add("LLP_2_District");
                    edt.Columns.Add("LLP_2_Mandal");
                    edt.Columns.Add("LLP_2_Village");
                    edt.Columns.Add("LLP_2_SyNo");
                    edt.Columns.Add("LLP_2_Extent");
                    edt.Columns.Add("LBA_2_District_Name");//

                    edt.Columns.Add("LBA_2_Mandal_Name");

                    edt.Columns.Add("LBA_2_Village_Name");
                    edt.Columns.Add("LLP_2_District_Name");
                    edt.Columns.Add("LLP_2_Mandal_Name");
                    edt.Columns.Add("LLP_2_Village_Name");

                    if (ViewState["landtodt"] != null)
                    {
                        dtAGbody = ViewState["landtodt"] as DataTable;
                        foreach (DataRow edr in dtAGbody.Rows)
                        {
                            edt.Rows.Add(edr["LBA_2_District"], edr["LBA_2_Mandal"], edr["LBA_2_Village"]
                                , edr["LBA_2_SyNo"], edr["LBA_2_Extent"], edr["LLP_2_District"], edr["LLP_2_Mandal"], edr["LLP_2_Village"], edr["LLP_2_SyNo"], edr["LLP_2_Extent"]
                                , edr["LBA_2_District_Name"], edr["LBA_2_Mandal_Name"], edr["LBA_2_Village_Name"], edr["LLP_2_District_Name"], edr["LLP_2_Mandal_Name"], edr["LLP_2_Village_Name"]
                                );
                        }
                    }

                    edt.Rows.Add(ddlDistrict_LandBeingAccUnderScheme2.SelectedValue.ToString(), ddlMandal_LandBeingAccUnderScheme2.SelectedValue.ToString(), ddlVillage_LandBeingAccUnderScheme2.SelectedValue.ToString()
                            , txtSyNoacq2.Text.Trim(), txtExtentacq2.Text.Trim(), ddlDistrict_Land2LandUnderScheme2.SelectedValue.ToString(), ddlMandal_Land2LandUnderScheme2.SelectedValue.ToString(), ddlvillageName_Land2LandUnderScheme2.SelectedValue.ToString(), txtSyNoprov2.Text.Trim(), txtExtentprov2.Text.Trim()
                            , ddlDistrict_LandBeingAccUnderScheme2.SelectedItem.Text, ddlMandal_LandBeingAccUnderScheme2.SelectedItem.Text, ddlVillage_LandBeingAccUnderScheme2.SelectedItem.Text, ddlDistrict_Land2LandUnderScheme2.SelectedItem.Text, ddlMandal_Land2LandUnderScheme2.SelectedItem.Text, ddlvillageName_Land2LandUnderScheme2.SelectedItem.Text);
                    ViewState["landtodt"] = edt;

                    gvLandtoland.DataSource = edt;
                    gvLandtoland.DataBind();
                    clearlandtolanddetails();
                    //gvdevland.UseAccessibleHeader = true;
                    //gvdevland.HeaderRow.TableSection = TableRowSection.TableHeader;
                    // clearlanddetails();
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void gvLandtoland_RowCreated(object sender, GridViewRowEventArgs e)
        {




            if (e.Row.RowType == DataControlRowType.Header)
            {

                GridViewRow headerRow = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);

                // First Group Header:  Details of Land being Acquired (5 columns)
                TableCell acquiredHeader = new TableCell();
                acquiredHeader.Text = "Details of Land being Acquired";
                acquiredHeader.ColumnSpan = 6;
                acquiredHeader.HorizontalAlign = HorizontalAlign.Center;
                acquiredHeader.CssClass = "groupHeader";
                headerRow.Cells.Add(acquiredHeader);

                // Second Group Header: Details of Land to be Provided (5 columns)
                TableCell providedHeader = new TableCell();
                providedHeader.Text = "Details of Land to be Provided";
                providedHeader.ColumnSpan = 7;
                providedHeader.HorizontalAlign = HorizontalAlign.Center;
                providedHeader.CssClass = "groupHeader";
                headerRow.Cells.Add(providedHeader);

                // Add new header row above normal header
                gvLandtoland.Controls[0].Controls.AddAt(0, headerRow);

            }

        }
        protected void lnklandtolandRemove_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["landtodt"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["landtodt"] = dt;
                gvLandtoland.DataSource = dt;
                gvLandtoland.DataBind();
                //gvAGFinal.Visible = true;
                //if (dt.Rows.Count==0)
                //{
                //    gvAGFinal.Visible = false;
                //}

                //BindAGFinalData();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void gvLandtoland_PreRender(object sender, EventArgs e)
        {
            //if (gvLandtoland.Rows.Count > 0)
            //{
            //    gvLandtoland.UseAccessibleHeader = true;
            //    gvLandtoland.HeaderRow.TableSection = TableRowSection.TableHeader;
            //    gvLandtoland.FooterRow.TableSection = TableRowSection.TableFooter;
            //}
        }

        public void clearlandtolanddetails()
        {
            ddlDistrict_LandBeingAccUnderScheme2.ClearSelection();
            ddlMandal_LandBeingAccUnderScheme2.Items.Clear();
            ddlVillage_LandBeingAccUnderScheme2.Items.Clear();
            txtSyNoacq2.Text = "";
            txtExtentacq2.Text = "";
            ddlDistrict_Land2LandUnderScheme2.ClearSelection();
            ddlMandal_Land2LandUnderScheme2.Items.Clear();
            ddlvillageName_Land2LandUnderScheme2.Items.Clear();
            txtSyNoprov2.Text = "";
            txtExtentprov2.Text = "";

        }
        #endregion

        #region Offer of Land
        protected void lnkdevlandadd_Click(object sender, EventArgs e)
        {
            DataTable dtAGbody = new DataTable();
            bool validationflag = false;
            try
            {
                if (ddlDistrictLandBeignAccr.SelectedIndex == 0)
                {
                    //Message('Error!','Please Select All Feilds','error');
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land being Acquired District','error');", true);
                    ddlDistrictLandBeignAccr.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlMandalLandBeingAccr.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land being Acquired Mandal','error');", true);
                    ddlMandalLandBeingAccr.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlVillageLandBeingAccr.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land being Acquired Village','error');", true);
                    ddlVillage_LandBeingAccUnderScheme2.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtSyNoacq3.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Details of Land being Acquired Survey No','error');", true);
                    txtSyNoacq3.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtExtentacq3.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Details of Land being Acquired Extent in Acres','error');", true);
                    txtExtentacq3.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlDistrict_Land2LandProv4.SelectedIndex == 0)
                {
                    //Message('Error!','Please Select All Feilds','error');
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land to Land Provided District','error');", true);
                    ddlDistrict_Land2LandProv4.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlMandal_Land2LandProv4.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land to Land Provided Mandal','error');", true);
                    ddlMandal_Land2LandProv4.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlvillageName_Land2LandProv4.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Details of Land to Land Provided Village','error');", true);
                    ddlvillageName_Land2LandProv4.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtSyNoprov3.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Details of Land to Land Provided Survey No','error');", true);
                    txtSyNoprov3.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtExtentprov3.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Details of Land to Land Provided Extent in Acres','error');", true);
                    txtExtentprov3.Focus();
                    validationflag = true;
                    return;
                }
                if (validationflag == false)
                {
                    DataTable edt = new DataTable();

                    edt.Columns.Add("LBA_3_District");//

                    edt.Columns.Add("LBA_3_Mandal");

                    edt.Columns.Add("LBA_3_Village");

                    edt.Columns.Add("LBA_3_SyNo");
                    edt.Columns.Add("LBA_3_Extent");

                    edt.Columns.Add("LLP_3_District");
                    edt.Columns.Add("LLP_3_Mandal");
                    edt.Columns.Add("LLP_3_Village");
                    edt.Columns.Add("LLP_3_SyNo");
                    edt.Columns.Add("LLP_3_Extent");
                    edt.Columns.Add("LBA_3_District_Name");//

                    edt.Columns.Add("LBA_3_Mandal_Name");

                    edt.Columns.Add("LBA_3_Village_Name");
                    edt.Columns.Add("LLP_3_District_Name");
                    edt.Columns.Add("LLP_3_Mandal_Name");
                    edt.Columns.Add("LLP_3_Village_Name");

                    if (ViewState["devlandtodt"] != null)
                    {
                        dtAGbody = ViewState["devlandtodt"] as DataTable;
                        foreach (DataRow edr in dtAGbody.Rows)
                        {
                            edt.Rows.Add(edr["LBA_3_District"], edr["LBA_3_Mandal"], edr["LBA_3_Village"]
                                , edr["LBA_3_SyNo"], edr["LBA_3_Extent"], edr["LLP_3_District"], edr["LLP_3_Mandal"], edr["LLP_3_Village"], edr["LLP_3_SyNo"], edr["LLP_3_Extent"]
                                , edr["LBA_3_District_Name"], edr["LBA_3_Mandal_Name"], edr["LBA_3_Village_Name"], edr["LLP_3_District_Name"], edr["LLP_3_Mandal_Name"], edr["LLP_3_Village_Name"]
                                );
                        }
                    }

                    edt.Rows.Add(ddlDistrictLandBeignAccr.SelectedValue.ToString(), ddlMandalLandBeingAccr.SelectedValue.ToString(), ddlVillageLandBeingAccr.SelectedValue.ToString()
                            , txtSyNoacq3.Text.Trim(), txtExtentacq3.Text.Trim(), ddlDistrict_Land2LandProv4.SelectedValue.ToString(), ddlMandal_Land2LandProv4.SelectedValue.ToString(), ddlvillageName_Land2LandProv4.SelectedValue.ToString(), txtSyNoprov3.Text.Trim(), txtExtentprov3.Text.Trim()
                            , ddlDistrictLandBeignAccr.SelectedItem.Text, ddlMandalLandBeingAccr.SelectedItem.Text, ddlVillageLandBeingAccr.SelectedItem.Text, ddlDistrict_Land2LandProv4.SelectedItem.Text, ddlMandal_Land2LandProv4.SelectedItem.Text, ddlvillageName_Land2LandProv4.SelectedItem.Text);
                    ViewState["devlandtodt"] = edt;

                    gvdevland.DataSource = edt;
                    gvdevland.DataBind();
                    clearlandprovideddetails();
                    //gvdevland.UseAccessibleHeader = true;
                    //gvdevland.HeaderRow.TableSection = TableRowSection.TableHeader;
                    // clearlanddetails();
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void gvdevland_RowCreated(object sender, GridViewRowEventArgs e)

        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                GridViewRow headerRow = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);

                // First Group Header:  Details of Land being Acquired (5 columns)
                TableCell acquiredHeader = new TableCell();
                acquiredHeader.Text = "Details of Land being Acquired";
                acquiredHeader.ColumnSpan = 6;
                acquiredHeader.HorizontalAlign = HorizontalAlign.Center;
                acquiredHeader.CssClass = "groupHeader";
                headerRow.Cells.Add(acquiredHeader);

                // Second Group Header: Details of Land to be Provided (5 columns)
                TableCell providedHeader = new TableCell();
                providedHeader.Text = "Details of Land to be Provided";
                providedHeader.ColumnSpan = 7;
                providedHeader.HorizontalAlign = HorizontalAlign.Center;
                providedHeader.CssClass = "groupHeader";
                headerRow.Cells.Add(providedHeader);

                // Add new header row above normal header
                gvdevland.Controls[0].Controls.AddAt(0, headerRow);
            }
        }
        protected void gvdevland_PreRender(object sender, EventArgs e)
        {
            //if (gvdevland.Rows.Count > 0)
            //{
            //    gvdevland.UseAccessibleHeader = true;
            //    gvdevland.HeaderRow.TableSection = TableRowSection.TableHeader;
            //    gvdevland.FooterRow.TableSection = TableRowSection.TableFooter;
            //}
        }

        protected void lnklandprovidedremove_Click(object sender, EventArgs e)

        {
            try
            {
                DataTable dt = ViewState["devlandtodt"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["devlandtodt"] = dt;
                gvdevland.DataSource = dt;
                gvdevland.DataBind();
                //gvAGFinal.Visible = true;
                //if (dt.Rows.Count==0)
                //{
                //    gvAGFinal.Visible = false;
                //}

                //BindAGFinalData();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public void clearlandprovideddetails()
        {
            ddlDistrictLandBeignAccr.ClearSelection();
            ddlMandalLandBeingAccr.Items.Clear();
            ddlVillageLandBeingAccr.Items.Clear();
            txtSyNoacq3.Text = "";
            txtExtentacq3.Text = "";
            ddlDistrict_Land2LandProv4.ClearSelection();
            ddlMandal_Land2LandProv4.Items.Clear();
            ddlvillageName_Land2LandProv4.Items.Clear();
            txtSyNoprov3.Text = "";
            txtExtentprov3.Text = "";



        }


        #endregion

        protected void lnksave_Click(object sender, EventArgs e)
        {
            UsersBAL usersBAL = new UsersBAL();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            CommonUtility commonUtility = new CommonUtility();
            string Issue_Date = "", pnissuedate = "", pnpublicationdate = "", LocalityPublicationDate = "";
            try
            {
                BrownDataEntryAwardModal bd = new BrownDataEntryAwardModal();
                bd.Project_Name = string.IsNullOrWhiteSpace(txtProjectName.Text) ? null : txtProjectName.Text;
                bd.Reg_Award_No = string.IsNullOrWhiteSpace(txtAwardNo.Text) ? null : txtAwardNo.Text;
                bd.LAO_Name = string.IsNullOrWhiteSpace(txtNameOfTheLao.Text) ? null : txtNameOfTheLao.Text;
                bd.Issue_Date = commonUtility.ConvertDate(txtDateOfIssue.Text);
                bd.ReqTakenAccordanceWith = string.IsNullOrWhiteSpace(ddlReqTakenWith.SelectedValue.ToString()) ? null : ddlReqTakenWith.SelectedValue.ToString();
                #region PN Details
                bd.PN_Issued_Date = commonUtility.ConvertDate(txtPnIssuedDate.Text);
                bd.PN_Publication_Date = commonUtility.ConvertDate(txtPNPublicationDate.Text);
                bd.PN_Locality_Publication_Date = commonUtility.ConvertDate(txtLocalityPublicationDate.Text);
                bd.PN_No = string.IsNullOrWhiteSpace(txtPnNo.Text) ? null : txtPnNo.Text;

                bd.PN_Publication_Gazette_Number = string.IsNullOrWhiteSpace(txtPNPublicationGazetteNo.Text) ? null : txtPNPublicationGazetteNo.Text;

                //bd.PN_Locality_Publication = string.IsNullOrWhiteSpace(txtLocalityOfPublication.Text) ? null : txtLocalityOfPublication.Text;
                //bd.PN_Publication_No = string.IsNullOrWhiteSpace(txtPublicationNo.Text) ? null : txtPublicationNo.Text;

                bd.PN_Locality_Publication = null;
                bd.PN_Publication_No = null;
                bd.PN_Publication_News_paper = string.IsNullOrWhiteSpace(txtPNPublicationNewsPaper.Text) ? null : txtPNPublicationNewsPaper.Text;
                bd.PN_Publication_News_paper_Date = commonUtility.ConvertDate(txtdateofpublicationn1.Text);
                bd.PN_Publication_News_paper2 = string.IsNullOrWhiteSpace(txtPNPublicationNewsPaper2.Text) ? null : txtPNPublicationNewsPaper2.Text;
                bd.PN_Publication_News_paper2_Date = commonUtility.ConvertDate(txtdateofpublicationn2.Text);
                //newly added (ahk)
                if (fluploadPNFile.HasFile)
                {
                    bd.PNUpload_FilePath = savefile(fluploadPNFile, "Browndatapndoc");
                }
                else
                {
                    bd.PNUpload_FilePath = hdnuploadpnpath.Value;
                }
                #endregion

                #region DD Details
                bd.DD_No = string.IsNullOrWhiteSpace(txtDDNo.Text) ? null : txtDDNo.Text;
                bd.DD_Publication_Gazette_Number = string.IsNullOrWhiteSpace(txtDDPublicationGzteNumber.Text) ? null : txtDDPublicationGzteNumber.Text;
                //bd.DD_Locality_of_Publication = string.IsNullOrWhiteSpace(txtDDLocalityOfPublication.Text) ? null : txtDDLocalityOfPublication.Text;
                //bd.DD_Publication_No = string.IsNullOrWhiteSpace(txtDDPublicationNo.Text) ? null : txtDDPublicationNo.Text;
                bd.DD_Locality_of_Publication = null;
                bd.DD_Publication_No = null;
                bd.DD_Publication_News_paper = string.IsNullOrWhiteSpace(txtDDPublicationNewsPaper.Text) ? null : txtDDPublicationNewsPaper.Text;
                bd.DD_Publication_News_paper_Date = commonUtility.ConvertDate(txtDDPublicationdateNewsPapern1.Text);
                bd.DD_Publication_News_paper2 = string.IsNullOrWhiteSpace(txtDDPublicationNewsPaper2.Text) ? null : txtDDPublicationNewsPaper2.Text;
                bd.DD_Publication_News_paper2_Date = commonUtility.ConvertDate(txtDDPublicationdateNewsPapern2.Text);
                // Dates
                bd.DD_Issued_Date = commonUtility.ConvertDate(txtDDIssuedDate.Text);
                bd.DD_Publication_Date = commonUtility.ConvertDate(txtDDPublicationDate.Text);
                bd.DD_Locality_Publication_Date = commonUtility.ConvertDate(txtDDLocalityPublicationDate.Text);
                //newly added (ahk)
                if (fluploadDeclarationFile.HasFile)
                {
                    bd.DDUpload_FilePath = savefile(fluploadDeclarationFile, "Browndatadeclarationdoc");
                }
                else
                {
                    bd.DDUpload_FilePath = hdnuploadDeclarationPath.Value;
                }
                #endregion
                #region Land details
                DataTable dtLandDetails = new DataTable();

                dtLandDetails.Columns.Add("Land_District");
                dtLandDetails.Columns.Add("Land_Mandal");
                dtLandDetails.Columns.Add("Land_Village");
                dtLandDetails.Columns.Add("Land_SurveyNo");
                dtLandDetails.Columns.Add("Land_Extent");

                dtLandDetails.Columns.Add("Land_Bank_AC_No");
                dtLandDetails.Columns.Add("Land_Bank_Name");
                dtLandDetails.Columns.Add("Land_Classification");
                dtLandDetails.Columns.Add("Land_Type");
                dtLandDetails.Columns.Add("Land_Name_Interested_Person");
                dtLandDetails.Columns.Add("Land_Nature_Interest");
                dtLandDetails.Columns.Add("Land_IFSC_Code");
                dtLandDetails.Columns.Add("Land_Branch");

                dtLandDetails.Columns.Add("Amount_allowed_trees_houses_other");
                dtLandDetails.Columns.Add("Amount_allowed_crops");
                dtLandDetails.Columns.Add("Basic_Damage_under_sec_23_30");
                //newly added (ahk)
                dtLandDetails.Columns.Add("Basic_value");
                dtLandDetails.Columns.Add("Finel_Award_Amount");
                DataTable dtOwner = ViewState["ownerdt"] as DataTable;
                if (dtOwner == null || dtOwner.Rows.Count == 0)
                {
                    // empty table
                }
                else
                {
                    foreach (DataRow row in dtOwner.Rows)
                    {
                        dtLandDetails.Rows.Add(
                            row["Land_District"]?.ToString(),
                            row["Land_Mandal"]?.ToString(),
                            row["Land_Village"]?.ToString(),
                            row["Land_SurveyNo"]?.ToString(),
                            row["Land_Extent"]?.ToString(),

                            row["Land_Bank_AC_No"]?.ToString(),
                            row["Land_Bank_Name"]?.ToString(),
                            row["Land_Classification"]?.ToString(),
                            row["Land_Type"]?.ToString(),
                            row["Land_Name_Interested_Person"]?.ToString(),
                            row["Land_Nature_Interest"]?.ToString(),
                            row["Land_IFSC_Code"]?.ToString(),
                            row["Land_Branch"]?.ToString(),

                           string.IsNullOrWhiteSpace(row["Amount_allowed_trees_houses_other"].ToString()) ? null : row["Amount_allowed_trees_houses_other"]?.ToString(),
                            string.IsNullOrWhiteSpace(row["Amount_allowed_crops"].ToString()) ? null : row["Amount_allowed_crops"]?.ToString(),
                               string.IsNullOrWhiteSpace(row["Basic_Damage_under_sec_23_30"].ToString()) ? null : row["Basic_Damage_under_sec_23_30"]?.ToString(),
                              Convert.ToDecimal(row["Basic_value"]?.ToString()),
                            Convert.ToDecimal(row["Finel_Award_Amount"]?.ToString())
                        );
                    }

                }
                #endregion

                #region MArket value
                bd.Market_Value_Per_Acre = commonUtility.GetStringOrNull(txtMarketValuePerAcre);
                bd.Market_value_land_multiplication = ddlMultiplicationFactor.SelectedValue.ToString();

                // Basis of calculation
                bd.Basic_Additional_compensation_market_value = commonUtility.GetStringOrNull(txtAdditionalCompensation);
                //  bd.Basic_Damage_under_sec_23_30 = commonUtility.GetStringOrNull(txtDamages);

                // Text fields
                bd.Particulars_abatement_Government_Revenue = commonUtility.GetStringOrNull(txtParticularOfAbatement);
                bd.Apportionment_amount_compensation = commonUtility.GetStringOrNull(txtApportionmentCmpstn);
                #endregion
                bd.Is_Section_64_LARR_Act = commonUtility.GetRadioOrNull(rbtnRefferedToLarr);
                if (bd.Is_Section_64_LARR_Act == "Y")
                {
                    bd.Section_64_LARR_Act = "";
                }
                else
                {
                    bd.Section_64_LARR_Act = "";
                }


                bd.Is_Section_77_LARR_Act = commonUtility.GetRadioOrNull(rbtnPaymentOfCmpstn);
                if (bd.Is_Section_77_LARR_Act == "Y")
                {
                    bd.Section_77_LARR_Act = commonUtility.GetStringOrNull(txtPaymentOfCmpstn);
                    bd.Address_LARR_Authority = commonUtility.GetStringOrNull(txtNameAddressLARRAuthority);
                    bd.Amount_Deposited = commonUtility.GetStringOrNull(txtAmountDepositedRs);
                    bd.Referece_Deposited = commonUtility.GetStringOrNull(txtReferenceOfDeposit);

                }
                else
                {
                    bd.Section_77_LARR_Act = null;
                    bd.Address_LARR_Authority = null;
                    bd.Amount_Deposited = null;
                    bd.Referece_Deposited = null;
                }
                bd.TotalExtent = commonUtility.GetStringOrNull(txtTotalExtentnew.Text);

                bd.Total_Award_Amount = commonUtility.GetStringOrNull(txtTotalAwardAmountnew.Text);
              
                #region Land to land
                bd.Is_Schedule_2_RFCT_LARR_Act = commonUtility.GetRadioOrNull(rbtnlstlandtoland);
                DataTable award2dt = new DataTable();

                award2dt.Columns.Add("LBA_2_District");
                award2dt.Columns.Add("LBA_2_Mandal");
                award2dt.Columns.Add("LBA_2_Village");
                award2dt.Columns.Add("LBA_2_SyNo");
                award2dt.Columns.Add("LBA_2_Extent");

                award2dt.Columns.Add("LLP_2_District");
                award2dt.Columns.Add("LLP_2_Mandal");
                award2dt.Columns.Add("LLP_2_Village");
                award2dt.Columns.Add("LLP_2_SyNo");
                award2dt.Columns.Add("LLP_2_Extent");
                if (bd.Is_Schedule_2_RFCT_LARR_Act == "Y")
                {
                    DataTable landdt = ViewState["landtodt"] as DataTable;
                    if (landdt == null || landdt.Rows.Count == 0)
                    {
                        award2dt = null; 
                    }
                    else
                    {
                        foreach (DataRow row in landdt.Rows)
                        {
                            award2dt.Rows.Add(
                                string.IsNullOrWhiteSpace(row["LBA_2_District"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LBA_2_District"]),
                                string.IsNullOrWhiteSpace(row["LBA_2_Mandal"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LBA_2_Mandal"]),
                                string.IsNullOrWhiteSpace(row["LBA_2_Village"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LBA_2_Village"]),
                                row["LBA_2_SyNo"]?.ToString(),
                                string.IsNullOrWhiteSpace(row["LBA_2_Extent"]?.ToString()) ? (object)DBNull.Value : Convert.ToDecimal(row["LBA_2_Extent"]),

                                string.IsNullOrWhiteSpace(row["LLP_2_District"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LLP_2_District"]),
                                string.IsNullOrWhiteSpace(row["LLP_2_Mandal"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LLP_2_Mandal"]),
                                string.IsNullOrWhiteSpace(row["LLP_2_Village"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LLP_2_Village"]),
                                row["LLP_2_SyNo"]?.ToString(),
                                string.IsNullOrWhiteSpace(row["LLP_2_Extent"]?.ToString()) ? (object)DBNull.Value : Convert.ToDecimal(row["LLP_2_Extent"])
                            );
                        }
                    }
                }
                else
                {
                    award2dt = null;
                }

                #endregion

                #region Developed land
                bd.IS_Schedule_3_RFCT_LARR_Act = commonUtility.GetRadioOrNull(rbtnlstdevloped);
                DataTable devlandtodt = ViewState["devlandtodt"] as DataTable;
                DataTable dtAward3 = new DataTable();
                dtAward3.Columns.Add("LBA_3_District");
                dtAward3.Columns.Add("LBA_3_Mandal");
                dtAward3.Columns.Add("LBA_3_Village");
                dtAward3.Columns.Add("LBA_3_SyNo");
                dtAward3.Columns.Add("LBA_3_Extent");
                dtAward3.Columns.Add("LLP_3_District");
                dtAward3.Columns.Add("LLP_3_Mandal");
                dtAward3.Columns.Add("LLP_3_Village");
                dtAward3.Columns.Add("LLP_3_SyNo");
                dtAward3.Columns.Add("LLP_3_Extent");
                if (bd.IS_Schedule_3_RFCT_LARR_Act == "Y")
                {
                    if (devlandtodt != null && devlandtodt.Rows.Count > 0)
                    {
                        foreach (DataRow row in devlandtodt.Rows)
                        {
                            DataRow r = dtAward3.NewRow();

                            r["LBA_3_District"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_District"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LBA_3_District"]);

                            r["LBA_3_Mandal"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_Mandal"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LBA_3_Mandal"]);

                            r["LBA_3_Village"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_Village"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LBA_3_Village"]);

                            r["LBA_3_SyNo"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_SyNo"]?.ToString())
                                    ? (object)DBNull.Value
                                    : row["LBA_3_SyNo"].ToString();

                            r["LBA_3_Extent"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_Extent"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToDecimal(row["LBA_3_Extent"]);

                            r["LLP_3_District"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_District"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LLP_3_District"]);

                            r["LLP_3_Mandal"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_Mandal"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LLP_3_Mandal"]);

                            r["LLP_3_Village"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_Village"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LLP_3_Village"]);

                            r["LLP_3_SyNo"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_SyNo"]?.ToString())
                                    ? (object)DBNull.Value
                                    : row["LLP_3_SyNo"].ToString();

                            r["LLP_3_Extent"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_Extent"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToDecimal(row["LLP_3_Extent"]);

                            dtAward3.Rows.Add(r);
                        }
                    }
                    else
                    {
                        dtAward3 = null; // Pass NULL to SQL
                    }
                }
                else
                {
                    dtAward3 = null;
                }


                #endregion
                if (bd.ReqTakenAccordanceWith == "LA Act 1894")
                {
                    dtAward3 = null;
                    award2dt = null;
                }
                bd.Is_Possession_Taken = commonUtility.GetRadioOrNull(rdpossessiontaken);
                if (bd.Is_Possession_Taken == "Y")
                {
                    bd.under_Section_38_1_40_1_Act_date = commonUtility.ConvertDate(txtDatePossessionTaken.Text);
                    bd.under_Section_40_1_giving_authority = commonUtility.GetStringOrNull(txtDateAuthorityToDoSo);
                    bd.Possession_TakenBy = commonUtility.GetStringOrNull(txtpossessionofficername);
                    if (flpossessiondoc.HasFile)
                    {
                        bd.Possession_Copy_FilePath = savefile(flpossessiondoc, "Browndatapossessiondoc");
                    }
                    else
                    {
                        bd.Possession_Copy_FilePath = hndpossessiondocpath.Value;
                    }
                    if (flpanchanamacopy.HasFile)
                    {
                        bd.Panchanama_Copy_FilePath = savefile(flpanchanamacopy, "Browndatapanchanamadoc");
                    }
                    else
                    {
                        bd.Panchanama_Copy_FilePath = hdnpanchanampath.Value;
                    }
                }
                else
                {
                    bd.under_Section_38_1_40_1_Act_date = null;
                    bd.under_Section_40_1_giving_authority = null;
                    bd.Possession_TakenBy = null;
                    bd.Possession_Copy_FilePath = null;
                    bd.Panchanama_Copy_FilePath = null;

                }
                if (flProceedingsCopy.HasFile)
                {
                    bd.Proceedings_Copy_FilePath = savefile(flProceedingsCopy, "Browndataaward");
                }
                else if (hdnpath.Value != "")
                {
                    bd.Proceedings_Copy_FilePath = hdnpath.Value;
                }
                else
                {
                    bd.Proceedings_Copy_FilePath = null;
                }

                bd.Is_Save_Submit = "N";
                bd.CreatedBy = portalUser.UserID.ToString();
                bd.Gen_Award_No_P = commonUtility.GetStringOrNull(hdnawardno.Value);
                DataTable dt = usersBAL.Insert_BrownDataEntry_Award(bd, dtLandDetails, award2dt, dtAward3);
                if (dt.Rows.Count > 0)
                {
                    string id = dt.Rows[0]["ID"].ToString();

                    if (id == "3")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", $"Message('Success','Award No. Already Existed','success');", true);

                    }
                    else if (id == "2")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", $"Message('Error','An Error Occured while saving the details','error');", true);
                    }
                    //else
                    //{
                    //    bindSaveDetails();
                    //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", $"Message('Success','Details Saved Successfully','success');", true);

                    //}
                    else
                    {

                        //Session["ShowSuccess"] = "Details Saved Successfully";
                        //Response.Redirect(Request.RawUrl);
                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                        //    title: 'Saved!',
                        //    text: 'Details Saved Successfully',
                        //    icon: 'success'

                        //}).then((value) => {
                        //    window.location ='/APRR/Views/BrownDataEntryAward.aspx';
                        //});", true);

                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Saved!',
                            text: 'Details Saved Successfully',
                            icon: 'success'
            
                        }).then((value) => {
                            window.location ='/APRR/Views/BrownDataEntryAwardDashboard_2.aspx';
                        });", true);
                    }

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", "Message('Error','Failed to save the Details','error');", true);
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        public string savefile(FileUpload file, string typ)
        {
            if (file.HasFile)
            {
                string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                string pathsave = string.Empty;
                string award = Regex.Replace(txtAwardNo.Text.Trim(), "[^A-Za-z0-9_. ]+", "");
                string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "Browndataaward" + "\\" + award + "\\";
                if (!Directory.Exists(path))
                {
                    Directory.CreateDirectory(path);
                }

                string fileName = string.Empty;
                if (file.FileName != "")
                {
                    fileName = Path.GetFileName(file.FileName);
                    string ext = Path.GetFileNameWithoutExtension(file.FileName);
                    string ty = Path.GetExtension(file.FileName);
                    String ret = Regex.Replace(ext.Trim(), "[^A-Za-z0-9_. ]+", "");


                    pathsave = path + "\\" + typ + "_" + ret + dt + ty;
                    file.SaveAs(pathsave);
                }

                return pathsave;
            }
            return "";

        }

        protected void lnksubmit_Click(object sender, EventArgs e)
        {
            UsersBAL usersBAL = new UsersBAL();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            CommonUtility commonUtility = new CommonUtility();
            string Issue_Date = "", pnissuedate = "", pnpublicationdate = "", LocalityPublicationDate = "";
            try
            {
                BrownDataEntryAwardModal bd = new BrownDataEntryAwardModal();
                bd.Project_Name = string.IsNullOrWhiteSpace(txtProjectName.Text) ? null : txtProjectName.Text;
                bd.Reg_Award_No = string.IsNullOrWhiteSpace(txtAwardNo.Text) ? null : txtAwardNo.Text;
                bd.LAO_Name = string.IsNullOrWhiteSpace(txtNameOfTheLao.Text) ? null : txtNameOfTheLao.Text;
                bd.Issue_Date = commonUtility.ConvertDate(txtDateOfIssue.Text);
                //added for newly added req (ahk)
                bd.ReqTakenAccordanceWith = string.IsNullOrWhiteSpace(ddlReqTakenWith.SelectedValue.ToString()) ? null : ddlReqTakenWith.SelectedValue.ToString();
                #region PN Details
                bd.PN_Issued_Date = commonUtility.ConvertDate(txtPnIssuedDate.Text);
                bd.PN_Publication_Date = commonUtility.ConvertDate(txtPNPublicationDate.Text);
                bd.PN_Locality_Publication_Date = commonUtility.ConvertDate(txtLocalityPublicationDate.Text);
                bd.PN_No = string.IsNullOrWhiteSpace(txtPnNo.Text) ? null : txtPnNo.Text;

                bd.PN_Publication_Gazette_Number = string.IsNullOrWhiteSpace(txtPNPublicationGazetteNo.Text) ? null : txtPNPublicationGazetteNo.Text;

                //bd.PN_Locality_Publication = string.IsNullOrWhiteSpace(txtLocalityOfPublication.Text) ? null : txtLocalityOfPublication.Text;
                //bd.PN_Publication_No = string.IsNullOrWhiteSpace(txtPublicationNo.Text) ? null : txtPublicationNo.Text;

                bd.PN_Locality_Publication = null;
                bd.PN_Publication_No = null;

                bd.PN_Publication_News_paper = string.IsNullOrWhiteSpace(txtPNPublicationNewsPaper.Text) ? null : txtPNPublicationNewsPaper.Text;
                bd.PN_Publication_News_paper_Date = commonUtility.ConvertDate(txtdateofpublicationn1.Text);
                bd.PN_Publication_News_paper2 = string.IsNullOrWhiteSpace(txtPNPublicationNewsPaper2.Text) ? null : txtPNPublicationNewsPaper2.Text;
                bd.PN_Publication_News_paper2_Date = commonUtility.ConvertDate(txtdateofpublicationn2.Text);
                //newly added (ahk)
                if (fluploadPNFile.HasFile)
                {
                    bd.PNUpload_FilePath = savefile(fluploadPNFile, "Browndatapndoc");
                }
                else
                {
                    bd.PNUpload_FilePath = hdnuploadpnpath.Value;
                }
                #endregion

                #region DD Details
                bd.DD_No = string.IsNullOrWhiteSpace(txtDDNo.Text) ? null : txtDDNo.Text;
                bd.DD_Publication_Gazette_Number = string.IsNullOrWhiteSpace(txtDDPublicationGzteNumber.Text) ? null : txtDDPublicationGzteNumber.Text;
                //bd.DD_Locality_of_Publication = string.IsNullOrWhiteSpace(txtDDLocalityOfPublication.Text) ? null : txtDDLocalityOfPublication.Text;
                //bd.DD_Publication_No = string.IsNullOrWhiteSpace(txtDDPublicationNo.Text) ? null : txtDDPublicationNo.Text;

                bd.DD_Locality_of_Publication = null;
                bd.DD_Publication_No = null;
                bd.DD_Publication_News_paper = string.IsNullOrWhiteSpace(txtDDPublicationNewsPaper.Text) ? null : txtDDPublicationNewsPaper.Text;
                bd.DD_Publication_News_paper_Date = commonUtility.ConvertDate(txtDDPublicationdateNewsPapern1.Text);
                bd.DD_Publication_News_paper2 = string.IsNullOrWhiteSpace(txtDDPublicationNewsPaper2.Text) ? null : txtDDPublicationNewsPaper2.Text;
                bd.DD_Publication_News_paper2_Date = commonUtility.ConvertDate(txtDDPublicationdateNewsPapern2.Text);

                // Dates
                bd.DD_Issued_Date = commonUtility.ConvertDate(txtDDIssuedDate.Text);
                bd.DD_Publication_Date = commonUtility.ConvertDate(txtDDPublicationDate.Text);
                bd.DD_Locality_Publication_Date = commonUtility.ConvertDate(txtDDLocalityPublicationDate.Text);
                //newly added (ahk)
                if (fluploadDeclarationFile.HasFile)
                {
                    bd.DDUpload_FilePath = savefile(fluploadDeclarationFile, "Browndatadeclarationdoc");
                }
                else
                {
                    bd.DDUpload_FilePath = hdnuploadDeclarationPath.Value;
                }
                #endregion
                #region Land details
                DataTable dtLandDetails = new DataTable();

                dtLandDetails.Columns.Add("Land_District");
                dtLandDetails.Columns.Add("Land_Mandal");
                dtLandDetails.Columns.Add("Land_Village");
                dtLandDetails.Columns.Add("Land_SurveyNo");
                dtLandDetails.Columns.Add("Land_Extent");

                dtLandDetails.Columns.Add("Land_Bank_AC_No");
                dtLandDetails.Columns.Add("Land_Bank_Name");
                dtLandDetails.Columns.Add("Land_Classification");
                dtLandDetails.Columns.Add("Land_Type");
                dtLandDetails.Columns.Add("Land_Name_Interested_Person");
                dtLandDetails.Columns.Add("Land_Nature_Interest");
                dtLandDetails.Columns.Add("Land_IFSC_Code");
                dtLandDetails.Columns.Add("Land_Branch");

                dtLandDetails.Columns.Add("Amount_allowed_trees_houses_other");
                dtLandDetails.Columns.Add("Amount_allowed_crops");
                dtLandDetails.Columns.Add("Basic_Damage_under_sec_23_30");
                //newly added (ahk)
                dtLandDetails.Columns.Add("Basic_value");
                dtLandDetails.Columns.Add("Finel_Award_Amount");
                DataTable dtOwner = ViewState["ownerdt"] as DataTable;
                if (dtOwner == null || dtOwner.Rows.Count == 0)
                {
                    // empty table
                }
                else
                {
                    foreach (DataRow row in dtOwner.Rows)
                    {
                        dtLandDetails.Rows.Add(
                            row["Land_District"]?.ToString(),
                            row["Land_Mandal"]?.ToString(),
                            row["Land_Village"]?.ToString(),
                            row["Land_SurveyNo"]?.ToString(),
                            row["Land_Extent"]?.ToString(),

                            row["Land_Bank_AC_No"]?.ToString(),
                            row["Land_Bank_Name"]?.ToString(),
                            row["Land_Classification"]?.ToString(),
                            row["Land_Type"]?.ToString(),
                            row["Land_Name_Interested_Person"]?.ToString(),
                            row["Land_Nature_Interest"]?.ToString(),
                            row["Land_IFSC_Code"]?.ToString(),
                            row["Land_Branch"]?.ToString(),

                           string.IsNullOrWhiteSpace(row["Amount_allowed_trees_houses_other"].ToString()) ? null : row["Amount_allowed_trees_houses_other"]?.ToString(),
                            string.IsNullOrWhiteSpace(row["Amount_allowed_crops"].ToString()) ? null : row["Amount_allowed_crops"]?.ToString(),
                               string.IsNullOrWhiteSpace(row["Basic_Damage_under_sec_23_30"].ToString()) ? null : row["Basic_Damage_under_sec_23_30"]?.ToString(),
                              Convert.ToDecimal(row["Basic_value"]?.ToString()),
                            Convert.ToDecimal(row["Finel_Award_Amount"]?.ToString())
                        );
                    }

                }
                #endregion

                #region MArket value
                bd.Market_Value_Per_Acre = commonUtility.GetStringOrNull(txtMarketValuePerAcre);
                bd.Market_value_land_multiplication = ddlMultiplicationFactor.SelectedValue.ToString();

                // Basis of calculation
                bd.Basic_Additional_compensation_market_value = commonUtility.GetStringOrNull(txtAdditionalCompensation);
                // bd.Basic_Damage_under_sec_23_30 = commonUtility.GetStringOrNull(txtDamages);

                // Text fields
                bd.Particulars_abatement_Government_Revenue = commonUtility.GetStringOrNull(txtParticularOfAbatement);
                bd.Apportionment_amount_compensation = commonUtility.GetStringOrNull(txtApportionmentCmpstn);
                #endregion
                bd.Is_Section_64_LARR_Act = commonUtility.GetRadioOrNull(rbtnRefferedToLarr);
                if (bd.Is_Section_64_LARR_Act == "Y")
                {
                    bd.Section_64_LARR_Act = "";
                }
                else
                {
                    bd.Section_64_LARR_Act = "";
                }


                bd.Is_Section_77_LARR_Act = commonUtility.GetRadioOrNull(rbtnPaymentOfCmpstn);
                if (bd.Is_Section_77_LARR_Act == "Y")
                {
                    bd.Section_77_LARR_Act = commonUtility.GetStringOrNull(txtPaymentOfCmpstn);
                    bd.Address_LARR_Authority = commonUtility.GetStringOrNull(txtNameAddressLARRAuthority);
                    bd.Amount_Deposited = commonUtility.GetStringOrNull(txtAmountDepositedRs);
                    bd.Referece_Deposited = commonUtility.GetStringOrNull(txtReferenceOfDeposit);

                }
                else
                {
                    bd.Section_77_LARR_Act = null;
                    bd.Address_LARR_Authority = null;
                    bd.Amount_Deposited = null;
                    bd.Referece_Deposited = null;
                }
                bd.TotalExtent = commonUtility.GetStringOrNull(txtTotalExtentnew.Text);

                bd.Total_Award_Amount = commonUtility.GetStringOrNull(txtTotalAwardAmountnew.Text);
                #region Land to land
                bd.Is_Schedule_2_RFCT_LARR_Act = commonUtility.GetRadioOrNull(rbtnlstlandtoland);
                DataTable award2dt = new DataTable();

                award2dt.Columns.Add("LBA_2_District");
                award2dt.Columns.Add("LBA_2_Mandal");
                award2dt.Columns.Add("LBA_2_Village");
                award2dt.Columns.Add("LBA_2_SyNo");
                award2dt.Columns.Add("LBA_2_Extent");

                award2dt.Columns.Add("LLP_2_District");
                award2dt.Columns.Add("LLP_2_Mandal");
                award2dt.Columns.Add("LLP_2_Village");
                award2dt.Columns.Add("LLP_2_SyNo");
                award2dt.Columns.Add("LLP_2_Extent");
                if (bd.Is_Schedule_2_RFCT_LARR_Act == "Y")
                {
                    DataTable landdt = ViewState["landtodt"] as DataTable;
                    if (landdt == null || landdt.Rows.Count == 0)
                    {
                        award2dt = null;
                    }
                    else
                    {
                        foreach (DataRow row in landdt.Rows)
                        {
                            award2dt.Rows.Add(
                                string.IsNullOrWhiteSpace(row["LBA_2_District"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LBA_2_District"]),
                                string.IsNullOrWhiteSpace(row["LBA_2_Mandal"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LBA_2_Mandal"]),
                                string.IsNullOrWhiteSpace(row["LBA_2_Village"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LBA_2_Village"]),
                                row["LBA_2_SyNo"]?.ToString(),
                                string.IsNullOrWhiteSpace(row["LBA_2_Extent"]?.ToString()) ? (object)DBNull.Value : Convert.ToDecimal(row["LBA_2_Extent"]),

                                string.IsNullOrWhiteSpace(row["LLP_2_District"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LLP_2_District"]),
                                string.IsNullOrWhiteSpace(row["LLP_2_Mandal"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LLP_2_Mandal"]),
                                string.IsNullOrWhiteSpace(row["LLP_2_Village"]?.ToString()) ? (object)DBNull.Value : Convert.ToInt32(row["LLP_2_Village"]),
                                row["LLP_2_SyNo"]?.ToString(),
                                string.IsNullOrWhiteSpace(row["LLP_2_Extent"]?.ToString()) ? (object)DBNull.Value : Convert.ToDecimal(row["LLP_2_Extent"])
                            );
                        }
                    }
                }
                else
                {
                    award2dt = null;
                }

                #endregion

                #region Developed land
                bd.IS_Schedule_3_RFCT_LARR_Act = commonUtility.GetRadioOrNull(rbtnlstdevloped);
                DataTable devlandtodt = ViewState["devlandtodt"] as DataTable;
                DataTable dtAward3 = new DataTable();
                dtAward3.Columns.Add("LBA_3_District");
                dtAward3.Columns.Add("LBA_3_Mandal");
                dtAward3.Columns.Add("LBA_3_Village");
                dtAward3.Columns.Add("LBA_3_SyNo");
                dtAward3.Columns.Add("LBA_3_Extent");
                dtAward3.Columns.Add("LLP_3_District");
                dtAward3.Columns.Add("LLP_3_Mandal");
                dtAward3.Columns.Add("LLP_3_Village");
                dtAward3.Columns.Add("LLP_3_SyNo");
                dtAward3.Columns.Add("LLP_3_Extent");
                if (bd.IS_Schedule_3_RFCT_LARR_Act == "Y")
                {
                    if (devlandtodt != null && devlandtodt.Rows.Count > 0)
                    {
                        foreach (DataRow row in devlandtodt.Rows)
                        {
                            DataRow r = dtAward3.NewRow();

                            r["LBA_3_District"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_District"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LBA_3_District"]);

                            r["LBA_3_Mandal"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_Mandal"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LBA_3_Mandal"]);

                            r["LBA_3_Village"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_Village"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LBA_3_Village"]);

                            r["LBA_3_SyNo"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_SyNo"]?.ToString())
                                    ? (object)DBNull.Value
                                    : row["LBA_3_SyNo"].ToString();

                            r["LBA_3_Extent"] =
                                string.IsNullOrWhiteSpace(row["LBA_3_Extent"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToDecimal(row["LBA_3_Extent"]);

                            r["LLP_3_District"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_District"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LLP_3_District"]);

                            r["LLP_3_Mandal"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_Mandal"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LLP_3_Mandal"]);

                            r["LLP_3_Village"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_Village"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToInt32(row["LLP_3_Village"]);

                            r["LLP_3_SyNo"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_SyNo"]?.ToString())
                                    ? (object)DBNull.Value
                                    : row["LLP_3_SyNo"].ToString();

                            r["LLP_3_Extent"] =
                                string.IsNullOrWhiteSpace(row["LLP_3_Extent"]?.ToString())
                                    ? (object)DBNull.Value
                                    : Convert.ToDecimal(row["LLP_3_Extent"]);

                            dtAward3.Rows.Add(r);
                        }
                    }
                    else
                    {
                        dtAward3 = null; // Pass NULL to SQL
                    }
                }
                else
                {
                    dtAward3 = null;
                }


                #endregion
                if (bd.ReqTakenAccordanceWith == "LA Act 1894")
                {
                    dtAward3 = null;
                    award2dt = null;
                }
                bd.Is_Possession_Taken = commonUtility.GetRadioOrNull(rdpossessiontaken);
                if (bd.Is_Possession_Taken == "Y")
                {
                    bd.under_Section_38_1_40_1_Act_date = commonUtility.ConvertDate(txtDatePossessionTaken.Text);
                    bd.under_Section_40_1_giving_authority = commonUtility.GetStringOrNull(txtDateAuthorityToDoSo);
                    bd.Possession_TakenBy = commonUtility.GetStringOrNull(txtpossessionofficername);
                    if (flpossessiondoc.HasFile)
                    {
                        bd.Possession_Copy_FilePath = savefile(flpossessiondoc, "Browndatapossessiondoc");
                    }
                    else
                    {
                        bd.Possession_Copy_FilePath = hndpossessiondocpath.Value;
                    }
                    if (flpanchanamacopy.HasFile)
                    {
                        bd.Panchanama_Copy_FilePath = savefile(flpanchanamacopy, "Browndatapanchanamadoc");
                    }
                    else
                    {
                        bd.Panchanama_Copy_FilePath = hdnpanchanampath.Value;
                    }
                }
                else
                {
                    bd.under_Section_38_1_40_1_Act_date = null;
                    bd.under_Section_40_1_giving_authority = null;
                    bd.Possession_TakenBy = null;
                    bd.Possession_Copy_FilePath = null;
                    bd.Panchanama_Copy_FilePath = null;

                }


                if (flProceedingsCopy.HasFile)
                {
                    bd.Proceedings_Copy_FilePath = savefile(flProceedingsCopy, "Browndataaward");
                }
                else
                {
                    bd.Proceedings_Copy_FilePath = hdnpath.Value;
                }

                bd.Is_Save_Submit = "Y";
                bd.CreatedBy = portalUser.UserID.ToString();
                bd.Gen_Award_No_P = commonUtility.GetStringOrNull(hdnawardno.Value);

            
                // ✅ ADD THIS LINE
                bd.Payment_Mode = ViewState["Payment_Mode"] == null
                    ? null
                    : ViewState["Payment_Mode"].ToString();


                DataTable dt = usersBAL.Insert_BrownDataEntry_Award(bd, dtLandDetails, award2dt, dtAward3);
                if (dt.Rows.Count > 0)
                {
                    string id = dt.Rows[0]["ID"].ToString();

                    if (id == "3")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", $"Message('Success','Aadhaar Already Existed','success');", true);

                    }
                    else if (id == "2")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", $"Message('Error','An Error Occured while Submitting the details','error');", true);
                    }
                    //else
                    //{
                    //    bindSaveDetails();
                    //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", $"Message('Success','Details Saved Successfully','success');", true);

                    //}
                    else
                    {

                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Saved!',
                            text: 'Details Submitted Successfully',
                            icon: 'success'
            
                        }).then((value) => {
                            window.location ='/APRR/Views/BrownDataEntryAwardDashboard_2.aspx';
                        });", true);
                    }

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", "Message('Error','Failed to Submit the Details','error');", true);
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void lnkcancel_Click(object sender, EventArgs e)
        {
            string Url = "~/Views/BrownDataEntryAwardDashboard_2.aspx";
            Response.Redirect(Url, true);
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            string Url = "~/Views/BrownDataEntryAwardDashboard_2.aspx";
            Response.Redirect(Url, true);
        }


    }
}