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
    public partial class BrownDataEntryAwarddemo : System.Web.UI.Page
    {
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
                    Bindbanks();
                }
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
            catch(Exception ex)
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
            catch(Exception ex)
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
            catch(Exception ex)
            {
                throw ex;
            }
        }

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
                if (string.IsNullOrEmpty(txtNatureOfIntrest.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Nature Of Interest','error');", true);
                    txtNatureOfIntrest.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtBankAccountNo.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Bank Account No.','error');", true);
                    txtBankAccountNo.Focus();
                    validationflag = true;
                    return;
                }
                if (ddlNameOfTheBank.SelectedValue == "")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please select Bank name','error');", true);
                    ddlNameOfTheBank.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtIFSCCode.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter IFSC Code','error');", true);
                    txtIFSCCode.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtBranch.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Branch name','error');", true);
                    txtBranch.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtAmountfrTreesImmThings.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Amount allowed for trees, houses or any other immovable things (Rs.)','error');", true);
                    txtAmountfrTreesImmThings.Focus();
                    validationflag = true;
                    return;
                }
                if (string.IsNullOrEmpty(txtAmountForCrops.Text.Trim()))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "Message('Error!','Please enter Amount allowed for crops (Rs.)','error');", true);
                    txtAmountForCrops.Focus();
                    validationflag = true;
                    return;
                }
                if (validationflag == false)
                {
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
                    edt.Columns.Add("Land_District_Name");//

                    edt.Columns.Add("Land_Mandal_Name");

                    edt.Columns.Add("Land_Village_Name");
                    edt.Columns.Add("Land_Bank");
                    if (ViewState["ownerdt"] != null)
                    {
                        dtAGbody = ViewState["ownerdt"] as DataTable;
                    }
                    foreach (DataRow edr in dtAGbody.Rows)
                    {
                        edt.Rows.Add(edr["Land_District"], edr["Land_Mandal"], edr["Land_Village"]
                            , edr["Land_SurveyNo"], edr["Land_Extent"], edr["Land_Bank_AC_No"], edr["Land_Bank_Name"], edr["Land_Classification"], edr["Land_Type"], edr["Land_Name_Interested_Person"]
                            , edr["Land_Nature_Interest"], edr["Land_IFSC_Code"], edr["Land_Branch"], edr["Amount_allowed_trees_houses_other"], edr["Amount_allowed_crops"], edr["Land_District_Name"], edr["Land_Mandal_Name"]
                             , edr["Land_Village_Name"], edr["Land_Bank"]
                            );
                    }
                    edt.Rows.Add(ddlDistrict.SelectedValue.ToString(), ddlMandal.SelectedValue.ToString(), ddlVillage.SelectedValue.ToString()
                            , txtSurveyNoSubDivision.Text.Trim(), txtExtentInAcres.Text.Trim(), txtBankAccountNo.Text.Trim(), ddlNameOfTheBank.SelectedValue.ToString(), txtClassification.Text, txtLandType.Text, txtNameOfIntrstPerson.Text
                            , txtNatureOfIntrest.Text.Trim(), txtIFSCCode.Text.Trim(), txtBranch.Text.Trim(), txtAmountfrTreesImmThings.Text.Trim(), txtAmountForCrops.Text.Trim(), ddlDistrict.SelectedItem.Text, ddlMandal.SelectedItem.Text
                            , ddlVillage.SelectedItem.Text, ddlNameOfTheBank.SelectedItem.Text
                            );
                    ViewState["ownerdt"] = edt;

                    GrdAppro.DataSource = edt;
                    GrdAppro.DataBind();
                    clearlanddetails();
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void clearlanddetails()
        {
            ddlDistrict.ClearSelection();
            ddlMandal.ClearSelection();
            ddlVillage.ClearSelection();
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
                GrdAppro.DataSource = dt;
                GrdAppro.DataBind();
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

        public void Bindownersurveynumbers()
        {
            DataTable dtAGbody = new DataTable();
            try
            {
                if (ViewState["ownerdt"] != null)
                {
                    dtAGbody = ViewState["ownerdt"] as DataTable;
                    if (dtAGbody.Rows.Count > 0)
                    {

                        ddlSyNoprov2.Items.Clear();
                        try
                        {
                            ddlSyNoprov2.DataSource = dtAGbody;
                            ddlSyNoprov2.DataTextField = "Land_SurveyNo"; //DistID	DistName	
                            ddlSyNoprov2.DataValueField = "Land_SurveyNo";
                            ddlSyNoprov2.DataBind();
                            ddlSyNoprov2.Items.Insert(0, new ListItem("Select", ""));

                        }
                        catch (Exception ex)
                        {

                            throw ex;
                        }
                    }
                    else
                    {
                        ddlSyNoprov2.Items.Clear();

                    }
                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void GrdAppro_PreRender(object sender, EventArgs e)
        {

        }
    }
}