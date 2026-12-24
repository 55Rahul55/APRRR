using APRR.Utillities;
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
    public partial class FormIXnew : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)

        {
            try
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

                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string ProjectID = "", DistID = "";

                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";


                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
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
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetProjectsAwardFormIX(hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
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

        public void BindReqNo()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlReqNo.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetRequisitionNoAwardFormIX(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlReqNo.DataSource = dtDist;
                        ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlReqNo.DataValueField = "Registration_ID";
                        ddlReqNo.DataBind();
                        if (dtDist.Rows[0]["SPLFlag"].ToString() == "Y")
                        {
                            btnGenerate.Text = "Generate Form -IX & Forward to Special Collector";
                            hdnsplflag.Value = "Y";
                        }
                        else
                        {
                            btnGenerate.Text = "Generate Form -IX & Forward to Collector";
                            hdnsplflag.Value = "N";
                        }
                     
                    }
                }
                ddlReqNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindPNID()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlPN.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetPNIDAwardFormIX(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlPN.DataSource = dtDist;
                        ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlPN.DataValueField = "PNID";
                        ddlPN.DataBind();
                    }
                }
                ddlPN.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDDID()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlDDID.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetDDFormIX(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                        ddlPN.SelectedValue.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlDDID.DataSource = dtDist;
                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlDDID.DataValueField = "DDID";
                        ddlDDID.DataBind();
                    }
                }
                ddlDDID.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindReqNo();
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                ddlDDID.Items.Clear();
                pnlform.Visible = false;
            }
            else
            {
                ddlReqNo.Items.Clear();
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                pnlform.Visible = false;
            }

        }

        protected void ddlReqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00")
            {
                BindPNID();
                ddlDDID.Items.Clear();
                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                pnlform.Visible = false;
            }
        }

        protected void ddlPN_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00")
            {
                BindDDID();

                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                pnlform.Visible = false;

            }
        }
        public void Clear()
        {
            txtremarks.Text = "";
            ddlsurveyno.Items.Clear();
            ddlaward.Items.Clear();
            ddlProjectName.ClearSelection();
            ddlReqNo.Items.Clear();
            ddlPN.Items.Clear();
            ddlDDID.Items.Clear();
            txtabatementdate.Text = "";
            txtabatementpaid.Text = "";
            txtGazetteNo.Text = "";
            txtGazetteNodateofpublication.Text = "";
            txtlandacqcaseno.Text = "";
            txtlandacqdate.Text = "";
            txtLocalitypublication.Text = "";
            txtLocalitypublicationdate.Text = "";
            txtnameofnewpapper1.Text = "";
            txtnameofnewpapper2.Text = "";
            txtnewspapper1date.Text = "";
            txtnewspapper2date.Text = "";
            txtpossessiondate.Text = "";
            txtpayment.Text = "";
            txtreferred.Text = "";
            txtSyNoacq2.Text = "";
            txtSyNoacq3.Text = "";
            //chkdevloped.Checked = false;
            //chklandtoland.Checked = false;
            rbtnlstdevloped.ClearSelection();
            rbtnlstlandtoland.ClearSelection();
            //chkpayment.Checked = false;
            //chkreferred.Checked = false;
            rbtnlstreferred.ClearSelection();
            txtvillagenameacq2.Text = "";
            txtvillagenameacq3.Text = "";
            //txtvillagenameprov2.Text = "";
            //txtvillagenameprov3.Text = "";
            txtDistrictacq2.Text = "";
            txtDistrictacq3.Text = "";
            //txtDistrictprov2.Text = "";
            //txtDistrictprov3.Text = "";
            txtExtentacq2.Text = "";
            txtExtentacq3.Text = "";
            txtExtentprov2.Text = "";
            txtExtentprov3.Text = "";
            txtMandalacq2.Text = "";
            txtMandalacq3.Text = "";
            //txtMandalprov2.Text = "";
            //txtMandalprov3.Text = "";
            txtpayment.Text = "";
            txtreferred.Text = "";

            //txtrcdate.Text = "";
            //txtrcno.Text = "";
            pnlform.Visible = false;

        }
        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            UsersBAL ubal = new UsersBAL();
            try
            {
                bool chk = false;
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                FormIXParams pp = new FormIXParams();
                foreach (GridViewRow item in GrdAppro.Rows)
                {
                    TextBox txtref = (TextBox)item.FindControl("txtref");
                    //TextBox txtextentltol = (TextBox)item.FindControl("txtextentltol");
                  //  TextBox txtextentdeveloped = (TextBox)item.FindControl("txtextentdeveloped");
                   // TextBox txtnetarea = (TextBox)item.FindControl("txtnetarea");
                    TextBox txtamountpayable = (TextBox)item.FindControl("txtamountpayable");
                    TextBox txtaadhar = (TextBox)item.FindControl("txtaadhar");
                    TextBox txtbankacc = (TextBox)item.FindControl("txtbankacc");
                    TextBox txtifsccode = (TextBox)item.FindControl("txtifsccode");
                    DropDownList ddlbank = (DropDownList)item.FindControl("ddlbank");
                    TextBox txtbranch = (TextBox)item.FindControl("txtbranch");

                    if (txtref.Text == ""  || txtamountpayable.Text == "" || txtbankacc.Text == "" || txtifsccode.Text == "" || ddlbank.SelectedValue.ToString() == "" || txtbranch.Text == "")
                    {

                        chk = false;
                        break;
                    }
                    else
                    {
                        chk = true;
                    }
                }
                if (chk)
                {


                    pp.AwardNo = ddlaward.SelectedValue.ToString();
                    pp.Land_Parcel_SurveyNo = ddlsurveyno.SelectedValue.ToString();
                    pp.DDID = ddlDDID.SelectedValue.ToString();
                    pp.PNID = ddlPN.SelectedValue.ToString();
                    pp.ProjectID = ddlProjectName.SelectedValue.ToString();
                    pp.RequisitionNo = ddlReqNo.SelectedValue.ToString();
                    //if (chkreferred.Checked)
                    if (rbtnlstreferred.SelectedItem.Value.Trim() == "Y")
                    {
                        pp.LARR_Authority_Section_64_LARR_Act = "Y";
                        pp.LARR_Authority_Section_64_LARR_Act_Referred = txtreferred.Text;

                        //pp.LARR_Authority_Section_77_LARR_Act = "Y";
                        //pp.LARR_Authority_Section_77_LARR_Act_Payment = txtpayment.Text;
                    }
                    else
                    {
                        pp.LARR_Authority_Section_64_LARR_Act = "N";
                        pp.LARR_Authority_Section_64_LARR_Act_Referred = "";

                        //pp.LARR_Authority_Section_77_LARR_Act = "N";
                        //pp.LARR_Authority_Section_77_LARR_Act_Payment = "";
                    }
                    //if (chkpayment.Checked)
                    if (rbtnlstpayment.SelectedItem.Value.Trim() == "Y")
                    {
                        pp.LARR_Authority_Section_77_LARR_Act = "Y";
                        pp.LARR_Authority_Section_77_LARR_Act_Payment = txtpayment.Text;

                        pp.LARR_Authority_Section_77_LARR_Act_Name_Address = txtnameaddress.Text;
                        pp.LARR_Authority_Section_77_LARR_Act_Reference_Deposit = txtReferenceofDeposit.Text;
                        pp.LARR_Authority_Section_77_LARR_Act_Amount_Deposited = txtamtdeposited.Text;
                    }
                    else
                    {
                        pp.LARR_Authority_Section_77_LARR_Act = "N";
                        pp.LARR_Authority_Section_77_LARR_Act_Payment = "";

                        pp.LARR_Authority_Section_77_LARR_Act_Name_Address = "";
                        pp.LARR_Authority_Section_77_LARR_Act_Reference_Deposit = "";
                        pp.LARR_Authority_Section_77_LARR_Act_Amount_Deposited = "";
                    }
                    //pp.LARR_Authority_Section_77_LARR_Act_Name_Address = txtnameaddress.Text;
                    //pp.LARR_Authority_Section_77_LARR_Act_Reference_Deposit = txtReferenceofDeposit.Text;
                    //pp.LARR_Authority_Section_77_LARR_Act_Amount_Deposited = txtamtdeposited.Text;
                    //if (chklandtoland.Checked)
                    if (rbtnlstlandtoland.SelectedItem.Value.Trim() == "Y")
                    {
                        pp.Land_Land_Schedule_2_2_RFCT_LARR_Act = "Y";

                        pp.Land_Land_being_Acquired_Village = txtvillagenameacq2.Text;

                        pp.Land_Land_being_Acquired_Mandal = txtMandalacq2.Text;
                        pp.Land_Land_being_Acquired_District = txtDistrictacq2.Text;
                        pp.Land_Land_being_Acquired_SurveyNo = txtSyNoacq2.Text;
                        pp.Land_Land_being_Acquired_Extent = txtExtentacq2.Text;
                        pp.Land_Land_Provided_District = ddlDistrictprov2.SelectedValue.Trim();//txtDistrictprov2.Text;

                        pp.Land_Land_Provided_Mandal = ddlMandalprov2.SelectedValue.Trim();//txtMandalprov2.Text;
                        pp.Land_Land_Provided_Village = ddlvillagenameprov2.SelectedValue.Trim();// txtvillagenameprov2.Text;
                        pp.Land_Land_Provided_SurveyNo = ddlSyNoprov2.SelectedValue.Trim();//txtSyNoprov2.Text;
                        pp.Land_Land_Provided_Extent = txtExtentprov2.Text;

                        pp.Land_Land_Provided_East = txtEastprov2.Text;
                        pp.Land_Land_Provided_West = txtWestprov2.Text;
                        pp.Land_Land_Provided_North = txtNorthprov2.Text;
                        pp.Land_Land_Provided_South = txtSouthprov2.Text;

                        pp.Land_Land_being_Acquired_East = txtEastacq2.Text;
                        pp.Land_Land_being_Acquired_West = txtWestacq2.Text;
                        pp.Land_Land_being_Acquired_North = txtNorthacq2.Text;
                        pp.Land_Land_being_Acquired_South = txtSouthacq2.Text;

                    }
                    else
                    {
                        pp.Land_Land_Schedule_2_2_RFCT_LARR_Act = "N";
                        pp.Land_Land_being_Acquired_Village = "";

                        pp.Land_Land_being_Acquired_Mandal = "";
                        pp.Land_Land_being_Acquired_District = "";
                        pp.Land_Land_being_Acquired_SurveyNo = "";
                        pp.Land_Land_being_Acquired_Extent = "";
                        pp.Land_Land_Provided_Village = "";
                        pp.Land_Land_Provided_Mandal = "";
                        pp.Land_Land_Provided_District = "";
                        pp.Land_Land_Provided_SurveyNo = "";
                        pp.Land_Land_Provided_Extent = "";

                        pp.Land_Land_being_Acquired_East = "";
                        pp.Land_Land_being_Acquired_West = "";
                        pp.Land_Land_being_Acquired_North = "";
                        pp.Land_Land_being_Acquired_South = "";

                        pp.Land_Land_Provided_East = "";
                        pp.Land_Land_Provided_West = "";
                        pp.Land_Land_Provided_North = "";
                        pp.Land_Land_Provided_South = "";

                    }
                    //if (chkdevloped.Checked)
                    if (rbtnlstdevloped.SelectedItem.Value.Trim() == "Y")
                    {
                        pp.Developed_Land_Schedule_2_3_RFCT_LARR_Act = "Y";

                        pp.Developed_Land_being_Acquired_Village = txtvillagenameacq3.Text;

                        pp.Developed_Land_being_Acquired_Mandal = txtMandalacq3.Text;
                        pp.Developed_Land_being_Acquired_District = txtDistrictacq3.Text;
                        pp.Developed_Land_being_Acquired_SurveyNo = txtSyNoacq3.Text;
                        pp.Developed_Land_being_Acquired_Extent = txtExtentacq3.Text;

                        pp.Developed_Land_Offered_District = ddlDistrictprov3.SelectedValue.Trim();//txtDistrictprov3.Text;

                        pp.Developed_Land_Offered_Mandal = ddlMandalprov3.SelectedValue.Trim();//txtMandalprov3.Text;
                        pp.Developed_Land_Offered_Village = ddlvillagenameprov3.SelectedValue.Trim();// txtvillagenameprov3.Text;

                        pp.Developed_Land_Offered_SurveyNo = ddlSyNoprov3.SelectedValue.Trim();//txtSyNoprov3.Text;
                        pp.Developed_Land_Offered_Extent = txtExtentprov3.Text;

                        pp.Developed_Land_being_Acquired_East = txtEastacq3.Text;
                        pp.Developed_Land_being_Acquired_West = txtWestacq3.Text;
                        pp.Developed_Land_being_Acquired_North = txtNorthacq3.Text;
                        pp.Developed_Land_being_Acquired_South = txtSouthacq3.Text;

                        pp.Developed_Land_Offered_East = txtEastprov3.Text;
                        pp.Developed_Land_Offered_West = txtWestprov3.Text;
                        pp.Developed_Land_Offered_North = txtNorthprov3.Text;
                        pp.Developed_Land_Offered_South = txtSouthprov3.Text;

                    }
                    else
                    {
                        pp.Developed_Land_Schedule_2_3_RFCT_LARR_Act = "N";
                        pp.Developed_Land_being_Acquired_Village = "";

                        pp.Developed_Land_being_Acquired_Mandal = "";
                        pp.Developed_Land_being_Acquired_District = "";
                        pp.Developed_Land_being_Acquired_SurveyNo = "";
                        pp.Developed_Land_being_Acquired_Extent = "";
                        pp.Developed_Land_Offered_Village = "";
                        pp.Developed_Land_Offered_Mandal = "";
                        pp.Developed_Land_Offered_District = "";
                        pp.Developed_Land_Offered_SurveyNo = "";
                        pp.Developed_Land_Offered_Extent = "";

                        pp.Developed_Land_being_Acquired_East = "";
                        pp.Developed_Land_being_Acquired_West = "";
                        pp.Developed_Land_being_Acquired_North = "";
                        pp.Developed_Land_being_Acquired_South = "";

                        pp.Developed_Land_Offered_East = "";
                        pp.Developed_Land_Offered_West = "";
                        pp.Developed_Land_Offered_North = "";
                        pp.Developed_Land_Offered_South = "";
                    }
                    pp.RCNo = "";
                    //string[] rcnosplit = txtrcdate.Text.Split('/');
                    //string rcDate = "";
                    //if (rcnosplit != null && rcnosplit.Length > 0)
                    //{
                    //    rcDate = rcnosplit[2] + "-" + rcnosplit[1] + "-" + rcnosplit[0];
                    //}
                    string[] landacqdatesplit = txtlandacqdate.Text.Split('/');
                    string landacqDate = "";
                    if (landacqdatesplit != null && landacqdatesplit.Length > 0)
                    {
                        landacqDate = landacqdatesplit[2] + "-" + landacqdatesplit[1] + "-" + landacqdatesplit[0];
                    }
                    pp.RCDate = landacqDate;
                    pp.LandAcqcaseNo = txtlandacqcaseno.Text;

                    pp.LandAcqdate = landacqDate;
                    pp.GazetteNo = txtGazetteNo.Text;
                    string[] GazetteNodateofpublicationdatesplit = txtGazetteNodateofpublication.Text.Split('/');
                    string GazetteNodates = "";
                    if (GazetteNodateofpublicationdatesplit != null && GazetteNodateofpublicationdatesplit.Length > 0)
                    {
                        GazetteNodates = GazetteNodateofpublicationdatesplit[2] + "-" + GazetteNodateofpublicationdatesplit[1] + "-" + GazetteNodateofpublicationdatesplit[0];
                    }
                    pp.GazetteNoDate = GazetteNodates;
                    pp.Newspaper1 = txtnameofnewpapper1.Text;
                    pp.Newspaper2 = txtnameofnewpapper2.Text;
                    pp.Localpublication = txtLocalitypublication.Text;
                    if (txtabatementpaid.Text != "")
                    {
                        pp.Abatementpaid = txtabatementpaid.Text;
                    }
                    else
                    {
                        pp.Abatementpaid = "";
                    }
                    string[] Newspaper1datesplit = txtnewspapper1date.Text.Split('/');
                    string Newspaper1dates = "";
                    if (Newspaper1datesplit != null && Newspaper1datesplit.Length > 0)
                    {
                        Newspaper1dates = Newspaper1datesplit[2] + "-" + Newspaper1datesplit[1] + "-" + Newspaper1datesplit[0];
                    }
                    pp.Newspaper1Date = Newspaper1dates;
                    string[] Newspaper2datesplit = txtnewspapper2date.Text.Split('/');
                    string Newspaper2dates = "";
                    if (Newspaper2datesplit != null && Newspaper2datesplit.Length > 0)
                    {
                        Newspaper2dates = Newspaper2datesplit[2] + "-" + Newspaper2datesplit[1] + "-" + Newspaper2datesplit[0];
                    }
                    pp.Newspaper2Date = Newspaper2dates;

                    string[] Localitydatesplit = txtLocalitypublicationdate.Text.Split('/');
                    string Localitydate = "";
                    if (Localitydatesplit != null && Localitydatesplit.Length > 0)
                    {
                        Localitydate = Localitydatesplit[2] + "-" + Localitydatesplit[1] + "-" + Localitydatesplit[0];
                    }
                    pp.LocalpublicationDate = Localitydate;
                    if (txtabatementdate.Text != "")
                    {
                        string[] abatementdatesplit = txtabatementdate.Text.Split('/');
                        string abatementdate = "";
                        if (abatementdatesplit != null && abatementdatesplit.Length > 0)
                        {
                            abatementdate = abatementdatesplit[2] + "-" + abatementdatesplit[1] + "-" + abatementdatesplit[0];
                        }
                        pp.AbatementDate = abatementdate;
                    }
                    else
                    {
                        pp.AbatementDate = "";
                    }
                    if (txtpossessiondate.Text != "")
                    {
                        string[] possessiondatesplit = txtpossessiondate.Text.Split('/');
                        string possessiondate = "";
                        if (possessiondatesplit != null && possessiondatesplit.Length > 0)
                        {
                            possessiondate = possessiondatesplit[2] + "-" + possessiondatesplit[1] + "-" + possessiondatesplit[0];
                        }
                        pp.PossisionDate = possessiondate;
                    }
                    else
                    {
                        pp.PossisionDate = "";
                    }
                    if (txtnoticepublished.Text != "")
                    {
                        string[] noticepublished = txtnoticepublished.Text.Split('/');
                        string noticepublisheddate = "";
                        if (noticepublished != null && noticepublished.Length > 0)
                        {
                            noticepublisheddate = noticepublished[2] + "-" + noticepublished[1] + "-" + noticepublished[0];
                        }
                        pp.NoticePublished = noticepublisheddate;
                    }
                    else
                    {
                        pp.NoticePublished = "";
                    }
                    if (txtNoticeissued.Text != "")
                    {
                        string[] Noticeissued = txtNoticeissued.Text.Split('/');
                        string Noticeissueddate = "";
                        if (Noticeissued != null && Noticeissued.Length > 0)
                        {
                            Noticeissueddate = Noticeissued[2] + "-" + Noticeissued[1] + "-" + Noticeissued[0];
                        }
                        pp.NoticeIssued = Noticeissueddate;
                    }
                    else
                    {
                        pp.NoticeIssued = "";
                    }
                    pp.Created_by = hfuserid.Value;
                    pp.DistID = hdndistid.Value;
                    pp.APPORTIONMENT = txtremarks.Text;
                    pp.LandType = rbtnlstAGNonAG.SelectedValue.ToString();
                    DataTable adt = new DataTable();
                    adt.Columns.Add("DistrictID");

                    adt.Columns.Add("ProjectID");
                    adt.Columns.Add("RequisitionNo");
                    adt.Columns.Add("PIN");
                    adt.Columns.Add("DD_Id");
                    adt.Columns.Add("Land_Parcel");
                    adt.Columns.Add("Land_Parcel_SurveyNo");
                    adt.Columns.Add("Finel_Market_Value");
                    adt.Columns.Add("Extent");
                    adt.Columns.Add("Award_No");
                    adt.Columns.Add("Description");
                    adt.Columns.Add("CreatedBy");
                    adt.Columns.Add("Name_Address_IntrstedPersion");
                    adt.Columns.Add("Land_Land_Provided_Extent");
                    adt.Columns.Add("Developed_Land_Offered_Extent");
                    adt.Columns.Add("NetArea_Compensation_To_Be_Paid");
                    adt.Columns.Add("Total_Amount_Payable");
                    adt.Columns.Add("Claimant_Interested_Person_Name");
                    adt.Columns.Add("Bank_Account_No");
                    adt.Columns.Add("Aadhar_No");
                    adt.Columns.Add("IFSC_Code");
                    adt.Columns.Add("BankName");
                    adt.Columns.Add("Branch");
                    adt.Columns.Add("App1_Child_DD_AutoID");
                    foreach (GridViewRow item in GrdAppro.Rows)
                    {

                        HiddenField hdnDistrictID = (HiddenField)item.FindControl("hdnDistrictID");
                        HiddenField hdnProjectID = (HiddenField)item.FindControl("hdnProjectID");
                        HiddenField hdnRequisitionNo = (HiddenField)item.FindControl("hdnRequisitionNo");
                        HiddenField hdnPIN = (HiddenField)item.FindControl("hdnPIN");
                        HiddenField hdnDD_Id = (HiddenField)item.FindControl("hdnDD_Id");
                        HiddenField hdnFinel_Market_Value = (HiddenField)item.FindControl("hdnFinel_Market_Value");
                        HiddenField hdnExtent = (HiddenField)item.FindControl("hdnExtent");
                        HiddenField hdnAward_No = (HiddenField)item.FindControl("hdnAward_No");
                        HiddenField hdnLand_Parcel = (HiddenField)item.FindControl("hdnLand_Parcel");
                        HiddenField hdnLand_Parcel_SurveyNo = (HiddenField)item.FindControl("hdnLand_Parcel_SurveyNo");
                        HiddenField hdnApp1_Child_DD_AutoID = (HiddenField)item.FindControl("hdnApp1_Child_DD_AutoID");
                        TextBox txtref = (TextBox)item.FindControl("txtref");
                      //  TextBox txtextentltol = (TextBox)item.FindControl("txtextentltol");
                      //  TextBox txtextentdeveloped = (TextBox)item.FindControl("txtextentdeveloped");
                      //  TextBox txtnetarea = (TextBox)item.FindControl("txtnetarea");
                        TextBox txtamountpayable = (TextBox)item.FindControl("txtamountpayable");
                        TextBox txtaadhar = (TextBox)item.FindControl("txtaadhar");
                        TextBox txtbankacc = (TextBox)item.FindControl("txtbankacc");
                        TextBox txtifsccode = (TextBox)item.FindControl("txtifsccode");
                        DropDownList ddlbank = (DropDownList)item.FindControl("ddlbank");
                        TextBox txtbranch = (TextBox)item.FindControl("txtbranch");

                        Label lbname = (Label)item.FindControl("lblname");
                        if (txtref.Text != ""  && txtamountpayable.Text != "" && txtbankacc.Text != "" && txtifsccode.Text != "" && ddlbank.SelectedValue.ToString() != "" && txtbranch.Text != "")
                        {
                            DataRow drs = adt.NewRow();
                            drs["DistrictID"] = hdnDistrictID.Value;
                            drs["ProjectID"] = hdnProjectID.Value;
                            drs["RequisitionNo"] = hdnRequisitionNo.Value;
                            drs["PIN"] = hdnPIN.Value;
                            drs["DD_Id"] = hdnDD_Id.Value;
                            drs["Land_Parcel"] = hdnLand_Parcel.Value;
                            drs["Land_Parcel_SurveyNo"] = hdnLand_Parcel_SurveyNo.Value;
                            drs["Finel_Market_Value"] = hdnFinel_Market_Value.Value;
                            drs["Extent"] = hdnExtent.Value;
                            drs["Award_No"] = hdnAward_No.Value;
                            drs["Description"] = txtref.Text;
                            drs["CreatedBy"] = hfuserid.Value;
                            drs["Name_Address_IntrstedPersion"] = lbname.Text;
                            drs["Land_Land_Provided_Extent"] = DBNull.Value;
                            drs["Developed_Land_Offered_Extent"] = DBNull.Value;
                            drs["NetArea_Compensation_To_Be_Paid"] = DBNull.Value;
                            drs["Total_Amount_Payable"] = txtamountpayable.Text;
                            drs["Claimant_Interested_Person_Name"] = lbname.Text;
                            drs["Aadhar_No"] = txtaadhar.Text;
                            drs["Bank_Account_No"] = txtbankacc.Text;
                            drs["IFSC_Code"] = txtifsccode.Text;
                            drs["BankName"] = ddlbank.SelectedValue.ToString();
                            drs["Branch"] = txtbranch.Text;
                            drs["App1_Child_DD_AutoID"] = hdnApp1_Child_DD_AutoID.Value;
                            adt.Rows.Add(drs);
                        }

                    }
                    if (adt.Rows.Count > 0)
                    {
                        pp.ADT = adt;
                        //DataTable dt = new DataTable();
                        DataTable dt = ubal.Save_FormIX_new(pp);
                        if (dt.Rows.Count > 0)
                        {
                            if (dt.Rows[0]["Msg"].ToString() == "Saved")
                            {
                                string id = dt.Rows[0]["IDK"].ToString();
                                string projectname = ddlProjectName.SelectedValue.ToString().Trim();
                                string appno = ddlReqNo.SelectedValue.ToString();
                                string PNID = ddlPN.SelectedValue.ToString();
                                string DDID = ddlDDID.SelectedValue.ToString();
                                // Clear();
                                //  string queryst = QStringEncDecrypt.Encrypt("ProjectID=" + projectname + "&RequisitionNo=" + appno + "&PNID=" + PNID + "&DDID=" + DDID);
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Submitted Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/FormIXnew.aspx';
                        });", true);

                            }

                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Failed to Save Details','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Please Enter Atleast one Apportionment','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please Enter All Feilds','error');", true);
                    return;
                }

                // FormIXParams dal = new FormIXParams();
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void btnclear_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }
        public void BindData()
        {
            UsersBAL ubal = new UsersBAL();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string Aid = ddlaward.SelectedValue.ToString();
            string Survey = ddlsurveyno.SelectedValue.ToString();
            string agrinonagri = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet ds1 = ubal.GetApportionmentFormIXnew(did, pid, Appid, PNID, DDID, Aid, Survey, agrinonagri);
            DataSet dt = ubal.GetApportionment(did, pid, Appid, PNID, DDID, Aid, Survey, agrinonagri);

            txtlandacqcaseno.Text = "";
            txtlandacqdate.Text = "";
            txtGazetteNo.Text = "";
            txtGazetteNodateofpublication.Text = "";
            txtnameofnewpapper1.Text = "";
            txtnewspapper1date.Text = "";
            txtnameofnewpapper2.Text = "";
            txtnewspapper2date.Text = "";
            txtLocalitypublication.Text = "";
            txtLocalitypublicationdate.Text = "";
            txtnoticepublished.Text = "";
            txtNoticeissued.Text = "";
            txtabatementpaid.Text = "";
            txtabatementdate.Text = "";
            txtpossessiondate.Text = "";
            txtremarks.Text = "";
            rbtnlstreferred.ClearSelection();
            rbtnlstpayment.ClearSelection();
            rbtnlstlandtoland.ClearSelection();
            rbtnlstdevloped.ClearSelection();
            if (ds1.Tables[0].Rows.Count > 0)
            {

                //txtrcno.Text = ds1.Tables[0].Rows[0]["RcNo"].ToString();
                //txtrcdate.Text= ds1.Tables[0].Rows[0]["RcDate"].ToString();
                txtlandacqcaseno.Text = ds1.Tables[0].Rows[0]["LandAcqcaseno"].ToString();
                txtlandacqdate.Text = ds1.Tables[0].Rows[0]["LandAcqDate"].ToString();
                txtGazetteNo.Text = ds1.Tables[0].Rows[0]["GazetteNo"].ToString();
                txtGazetteNodateofpublication.Text = ds1.Tables[0].Rows[0]["GazetteDate"].ToString();
                txtnameofnewpapper1.Text = ds1.Tables[0].Rows[0]["NewsPaper1"].ToString();
                txtnewspapper1date.Text = ds1.Tables[0].Rows[0]["NewsPaper1Date"].ToString();
                txtnameofnewpapper2.Text = ds1.Tables[0].Rows[0]["NewsPaper2"].ToString();
                txtnewspapper2date.Text = ds1.Tables[0].Rows[0]["NewsPaper2Date"].ToString();
                txtLocalitypublication.Text = ds1.Tables[0].Rows[0]["Locality"].ToString();
                txtLocalitypublicationdate.Text = ds1.Tables[0].Rows[0]["LocalityDate"].ToString();

                //Details_Of_Notice_Published_Sec21_1 ,Notice_Issues_Undes_Sec_21_1
                txtnoticepublished.Text = ds1.Tables[0].Rows[0]["Details_Of_Notice_Published_Sec21_1"].ToString();
                txtNoticeissued.Text = ds1.Tables[0].Rows[0]["Notice_Issues_Undes_Sec_21_1"].ToString();

                txtabatementpaid.Text = ds1.Tables[0].Rows[0]["Abatementpaid"].ToString();
                txtabatementdate.Text = ds1.Tables[0].Rows[0]["AbatementDate"].ToString();
                txtpossessiondate.Text = ds1.Tables[0].Rows[0]["PossessionDate"].ToString();
                txtremarks.Text = ds1.Tables[0].Rows[0]["APPORTIONMENT"].ToString();
                //txtnameaddress.Text= ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Name_Address"].ToString();
                //txtamtdeposited.Text = ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Amount_Deposited"].ToString();
                //txtReferenceofDeposit.Text= ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Reference_Deposit"].ToString();
                rbtnlstreferred.ClearSelection();
                if (ds1.Tables[0].Rows[0]["LARR_Authority_Section_64_LARR_Act"].ToString() == "Y")
                {
                    //chkreferred.Checked = true;
                    rbtnlstreferred.Items.FindByValue(ds1.Tables[0].Rows[0]["LARR_Authority_Section_64_LARR_Act"].ToString().Trim()).Selected = true;
                    txtreferred.Attributes.Add("style", "display:block");
                    txtreferred.Text = ds1.Tables[0].Rows[0]["LARR_Authority_Section_64_LARR_Act_Referred"].ToString();

                    //divpayment.Attributes.Add("style", "display:block");
                    //txtpayment.Text = ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Payment"].ToString();
                }
                else
                {
                    //chkreferred.Checked = false;
                    rbtnlstreferred.Items.FindByValue(ds1.Tables[0].Rows[0]["LARR_Authority_Section_64_LARR_Act"].ToString().Trim()).Selected = true;
                    txtreferred.Attributes.Add("style", "display:none");
                    txtreferred.Text = "";

                    //txtpayment.Text = "";
                    //divpayment.Attributes.Add("style", "display:none");

                }
                rbtnlstlandtoland.ClearSelection();
                if (ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act"].ToString() == "Y")
                {
                    //chkpayment.Checked = true;
                    rbtnlstpayment.Items.FindByValue(ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act"].ToString().Trim()).Selected = true;
                    //txtpayment.Attributes.Add("style", "display:block");
                    //txtpayment.Text = ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Payment"].ToString();
                    divpayment.Attributes.Add("style", "display:block");
                    txtpayment.Text = ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Payment"].ToString();

                    txtnameaddress.Text = ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Name_Address"].ToString();
                    txtamtdeposited.Text = ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Amount_Deposited"].ToString();
                    txtReferenceofDeposit.Text = ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act_Reference_Deposit"].ToString();

                }
                else
                {
                    //chkpayment.Checked = false;
                    rbtnlstpayment.Items.FindByValue(ds1.Tables[0].Rows[0]["LARR_Authority_Section_77_LARR_Act"].ToString().Trim()).Selected = true;
                    //txtpayment.Attributes.Add("style", "display:none");
                    //txtpayment.Text = "";
                    txtpayment.Text = "";

                    txtnameaddress.Text = "";
                    txtamtdeposited.Text = "";
                    txtReferenceofDeposit.Text = "";

                    divpayment.Attributes.Add("style", "display:none");
                }
                rbtnlstlandtoland.ClearSelection();
                if (ds1.Tables[0].Rows[0]["Land_Land_Schedule_2_2_RFCT_LARR_Act"].ToString() == "Y")
                {
                    //chklandtoland.Checked = true;
                    rbtnlstlandtoland.Items.FindByValue(ds1.Tables[0].Rows[0]["Land_Land_Schedule_2_2_RFCT_LARR_Act"].ToString().Trim()).Selected = true;
                    divlandtoland.Attributes.Add("style", "display:block");

                    txtDistrictacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_District"].ToString();
                    //txtDistrictprov2.Text = ds1.Tables[0].Rows[0]["Land_Land_Provided_District"].ToString();

                    BindDistricts();
                    ddlDistrictprov2.ClearSelection();
                    ddlDistrictprov2.Items.FindByValue(ds1.Tables[0].Rows[0]["Land_Land_Provided_District"].ToString()).Selected = true;

                    txtMandalacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_Mandal"].ToString();
                    //txtMandalprov2.Text= ds1.Tables[0].Rows[0]["Land_Land_Provided_Mandal"].ToString();

                    BindMandal();
                    ddlMandalprov2.ClearSelection();
                    ddlMandalprov2.Items.FindByValue(ds1.Tables[0].Rows[0]["Land_Land_Provided_Mandal"].ToString()).Selected = true;

                    txtvillagenameacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_Village"].ToString();
                    //txtvillagenameprov2.Text= ds1.Tables[0].Rows[0]["Land_Land_Provided_Village"].ToString();

                    BindVillages();
                    ddlvillagenameprov2.ClearSelection();
                    ddlvillagenameprov2.Items.FindByValue(ds1.Tables[0].Rows[0]["Land_Land_Provided_Village"].ToString()).Selected = true;


                    txtSyNoacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_SurveyNo"].ToString();
                    //txtSyNoprov2.Text = ds1.Tables[0].Rows[0]["Land_Land_Provided_SurveyNo"].ToString();

                    BindRSRSurvey();
                    ddlSyNoprov2.ClearSelection();
                    if (!string.IsNullOrEmpty(ds1.Tables[0].Rows[0]["Land_Land_Provided_SurveyNo"].ToString()))
                    {
                        ddlSyNoprov2.Items.FindByText(ds1.Tables[0].Rows[0]["Land_Land_Provided_SurveyNo"].ToString()).Selected = true;
                    }

                    txtExtentacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_Extent"].ToString();
                    txtExtentprov2.Text = ds1.Tables[0].Rows[0]["Land_Land_Provided_Extent"].ToString();

                    txtEastacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_East"].ToString();
                    txtWestacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_West"].ToString();
                    txtNorthacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_North"].ToString();
                    txtSouthacq2.Text = ds1.Tables[0].Rows[0]["Land_Land_being_Acquired_South"].ToString();

                    txtEastprov2.Text = ds1.Tables[0].Rows[0]["Land_Land_Provided_East"].ToString();
                    txtWestprov2.Text = ds1.Tables[0].Rows[0]["Land_Land_Provided_West"].ToString();
                    txtNorthprov2.Text = ds1.Tables[0].Rows[0]["Land_Land_Provided_North"].ToString();
                    txtSouthprov2.Text = ds1.Tables[0].Rows[0]["Land_Land_Provided_South"].ToString();


                }
                else
                {
                    //chklandtoland.Checked = false;
                    rbtnlstlandtoland.Items.FindByValue(ds1.Tables[0].Rows[0]["Land_Land_Schedule_2_2_RFCT_LARR_Act"].ToString().Trim()).Selected = true;
                    divlandtoland.Attributes.Add("style", "display:none");

                    txtDistrictacq2.Text = "";
                    //txtDistrictprov2.Text = "";
                    ddlDistrictprov2.ClearSelection();

                    txtMandalacq2.Text = "";
                    //txtMandalprov2.Text = "";
                    ddlMandalprov2.ClearSelection();

                    txtvillagenameacq2.Text = "";
                    //txtvillagenameprov2.Text = "";
                    ddlvillagenameprov2.ClearSelection();

                    txtSyNoacq2.Text = "";
                    //txtSyNoprov2.Text = "";
                    ddlSyNoprov2.ClearSelection();

                    txtExtentacq2.Text = "";
                    txtExtentprov2.Text = "";

                    txtEastacq2.Text = "";
                    txtWestacq2.Text = "";
                    txtNorthacq2.Text = "";
                    txtSouthacq2.Text = "";

                    txtEastprov2.Text = "";
                    txtWestprov2.Text = "";
                    txtNorthprov2.Text = "";
                    txtSouthprov2.Text = "";
                }
                rbtnlstdevloped.ClearSelection();
                if (ds1.Tables[0].Rows[0]["Developed_Land_Schedule_2_3_RFCT_LARR_Act"].ToString() == "Y")
                {
                    //chkdevloped.Checked = true;
                    rbtnlstdevloped.Items.FindByValue(ds1.Tables[0].Rows[0]["Developed_Land_Schedule_2_3_RFCT_LARR_Act"].ToString().Trim()).Selected = true;
                    divdeveloped.Attributes.Add("style", "display:block");

                    txtDistrictacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_District"].ToString();
                    //txtDistrictprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_District"].ToString();
                    BindDistricts3();
                    ddlDistrictprov3.ClearSelection();
                    ddlDistrictprov3.Items.FindByValue(ds1.Tables[0].Rows[0]["Developed_Land_Offered_District"].ToString()).Selected = true;

                    txtMandalacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_Mandal"].ToString();
                    //txtMandalprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_Mandal"].ToString();
                    BindMandal3();
                    ddlMandalprov3.ClearSelection();
                    ddlMandalprov3.Items.FindByValue(ds1.Tables[0].Rows[0]["Developed_Land_Offered_Mandal"].ToString()).Selected = true;

                    txtvillagenameacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_Village"].ToString();
                    //txtvillagenameprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_Village"].ToString();
                    BindVillages3();
                    ddlvillagenameprov3.ClearSelection();
                    ddlvillagenameprov3.Items.FindByValue(ds1.Tables[0].Rows[0]["Developed_Land_Offered_Village"].ToString()).Selected = true;

                    txtSyNoacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_SurveyNo"].ToString();
                    //txtSyNoprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_SurveyNo"].ToString();
                    BindRSRSurvey3();
                    ddlSyNoprov3.ClearSelection();
                    if (!string.IsNullOrEmpty(ds1.Tables[0].Rows[0]["Developed_Land_Offered_SurveyNo"].ToString()))
                    {
                        ddlSyNoprov3.Items.FindByText(ds1.Tables[0].Rows[0]["Developed_Land_Offered_SurveyNo"].ToString()).Selected = true;
                    }

                    txtExtentacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_Extent"].ToString();
                    txtExtentprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_Extent"].ToString();


                    txtEastacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_East"].ToString();
                    txtWestacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_West"].ToString();
                    txtNorthacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_North"].ToString();
                    txtSouthacq3.Text = ds1.Tables[0].Rows[0]["Developed_Land_being_Acquired_South"].ToString();

                    txtEastprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_East"].ToString();
                    txtWestprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_West"].ToString();
                    txtNorthprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_North"].ToString();
                    txtSouthprov3.Text = ds1.Tables[0].Rows[0]["Developed_Land_Offered_South"].ToString();


                }
                else
                {
                    //chkdevloped.Checked = false;
                    rbtnlstdevloped.Items.FindByValue(ds1.Tables[0].Rows[0]["Developed_Land_Schedule_2_3_RFCT_LARR_Act"].ToString().Trim()).Selected = true;
                    divdeveloped.Attributes.Add("style", "display:none");

                    txtDistrictacq3.Text = "";
                    //txtDistrictprov3.Text = "";

                    txtMandalacq3.Text = "";
                    //txtMandalprov3.Text = "";

                    txtvillagenameacq3.Text = "";
                    //txtvillagenameprov3.Text = "";


                    txtSyNoacq3.Text = "";
                    //txtSyNoprov3.Text = "";
                    txtExtentacq3.Text = "";
                    txtExtentprov3.Text = "";

                    txtEastacq3.Text = "";
                    txtWestacq3.Text = "";
                    txtNorthacq3.Text = "";
                    txtSouthacq3.Text = "";

                    txtEastprov3.Text = "";
                    txtWestprov3.Text = "";
                    txtNorthprov3.Text = "";
                    txtSouthprov3.Text = "";
                }
                GrdAppro.DataSource = ds1.Tables[1];
                GrdAppro.DataBind();
                GrdAppro.UseAccessibleHeader = true;
                GrdAppro.HeaderRow.TableSection = TableRowSection.TableHeader;
                btnGenerate.Enabled = false;
                pnlform.Visible = true;
            }
            else if (dt.Tables[1].Rows.Count > 0)
            {


                DataSet dds = ubal.GetLandtolanddetails("", pid, Appid, PNID, DDID, Aid, Survey, agrinonagri);
                if (dds.Tables[0].Rows.Count > 0)
                {
                    txtvillagenameacq2.Text = dds.Tables[0].Rows[0]["VillageName"].ToString();
                    txtMandalacq2.Text = dds.Tables[0].Rows[0]["MandalName"].ToString();
                    txtDistrictacq2.Text = dds.Tables[0].Rows[0]["DistName"].ToString();
                    txtSyNoacq2.Text = dds.Tables[0].Rows[0]["SurveyNo"].ToString();
                    txtExtentacq2.Text = dds.Tables[0].Rows[0]["Extent"].ToString();

                    txtEastacq2.Text = dds.Tables[0].Rows[0]["East"].ToString();
                    txtWestacq2.Text = dds.Tables[0].Rows[0]["West"].ToString();
                    txtNorthacq2.Text = dds.Tables[0].Rows[0]["North"].ToString();
                    txtSouthacq2.Text = dds.Tables[0].Rows[0]["South"].ToString();

                    txtvillagenameacq3.Text = dds.Tables[0].Rows[0]["VillageName"].ToString();
                    txtMandalacq3.Text = dds.Tables[0].Rows[0]["MandalName"].ToString();
                    txtDistrictacq3.Text = dds.Tables[0].Rows[0]["DistName"].ToString();
                    txtSyNoacq3.Text = dds.Tables[0].Rows[0]["SurveyNo"].ToString();
                    txtExtentacq3.Text = dds.Tables[0].Rows[0]["Extent"].ToString();

                    txtEastacq3.Text = dds.Tables[0].Rows[0]["East"].ToString();
                    txtWestacq3.Text = dds.Tables[0].Rows[0]["West"].ToString();
                    txtNorthacq3.Text = dds.Tables[0].Rows[0]["North"].ToString();
                    txtSouthacq3.Text = dds.Tables[0].Rows[0]["South"].ToString();

                }

                if (dt.Tables[1].Rows[0]["Official_Gazette"].ToString().ToLower() == "yes")
                {
                    txtGazetteNo.Text = dt.Tables[1].Rows[0]["Gazette_No"].ToString();
                    txtGazetteNodateofpublication.Text = dt.Tables[1].Rows[0]["Gazette_Publication_Date"].ToString();
                    txtGazetteNo.ReadOnly = true;
                    txtGazetteNodateofpublication.ReadOnly = true;
                }
                else
                {
                    txtGazetteNo.ReadOnly = false;
                    txtGazetteNodateofpublication.ReadOnly = false;
                }

                if (dt.Tables[1].Rows[0]["News_Paper"].ToString().ToLower() == "yes")
                {
                    txtnameofnewpapper1.Text = dt.Tables[1].Rows[0]["News_Paper1"].ToString();
                    txtnewspapper1date.Text = dt.Tables[1].Rows[0]["News_Paper1_Publicaion_Date"].ToString();
                    txtnewspapper2date.Text = dt.Tables[1].Rows[0]["News_Paper2_Publicaion_Date"].ToString();
                    txtnameofnewpapper2.Text = dt.Tables[1].Rows[0]["News_Paper2"].ToString();
                    txtnameofnewpapper1.ReadOnly = true;
                    txtnewspapper1date.ReadOnly = true;
                }
                else
                {
                    txtnewspapper2date.Text = "";
                    txtnameofnewpapper2.Text = "";
                    txtnameofnewpapper1.Text = "";
                    txtnewspapper1date.Text = "";
                    txtnameofnewpapper1.ReadOnly = false;
                    txtnewspapper1date.ReadOnly = false;
                    txtnewspapper2date.ReadOnly = false;
                    txtnameofnewpapper2.ReadOnly = false;
                }
                if (dt.Tables[1].Rows[0]["Locality_Publication"].ToString().ToLower() == "yes")
                {
                    txtLocalitypublication.Text = dt.Tables[1].Rows[0]["Locality_Name"].ToString();
                    txtLocalitypublicationdate.Text = dt.Tables[1].Rows[0]["Locality_Publicaion_Date"].ToString();
                    txtLocalitypublication.ReadOnly = true;
                    txtLocalitypublicationdate.ReadOnly = true;
                }
                else
                {
                    txtLocalitypublication.ReadOnly = false;
                    txtLocalitypublicationdate.ReadOnly = false;
                }

                txtlandacqcaseno.Text = Aid;
                GrdAppro.DataSource = dt.Tables[0];
                GrdAppro.DataBind();
                GrdAppro.UseAccessibleHeader = true;
                GrdAppro.HeaderRow.TableSection = TableRowSection.TableHeader;
                btnGenerate.Enabled = true;
                pnlform.Visible = true;

                #region " New Code "

                #region " 2 "

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistID = "";
                if (portalUser != null)
                {
                    DistID = portalUser.District_ID;
                }

                BindDistricts();
                ddlDistrictprov2.ClearSelection();
                ddlDistrictprov2.Items.FindByValue(DistID).Selected = true;
                ddlDistrictprov2.Enabled = false;

                BindMandal();
                #endregion
                #region " 3 "



                BindDistricts3();
                ddlDistrictprov3.ClearSelection();
                ddlDistrictprov3.Items.FindByValue(DistID).Selected = true;
                ddlDistrictprov3.Enabled = false;

                BindMandal3();
                #endregion


                #endregion


            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','no Records Found','error');", true);
                return;
            }

        }

        public void BindAwards()
        {
            UsersBAL ubal = new UsersBAL();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet adt = ubal.GetAwardNo(did, pid, Appid, PNID, DDID, landtype);
            ddlaward.Items.Clear();
            if (adt.Tables[0].Rows.Count > 0)
            {
                ddlaward.DataSource = adt.Tables[0];
                ddlaward.DataTextField = "Award_No"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlaward.DataValueField = "Award_No";
                ddlaward.DataBind();
            }
            ddlaward.Items.Insert(0, new ListItem("Select", "00"));
        }
        public void BindSurveys()
        {
            UsersBAL ubal = new UsersBAL();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string Aid = ddlaward.SelectedValue.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet adt = ubal.GetSurveyNo(did, pid, Appid, PNID, DDID, Aid, landtype);
            ddlsurveyno.Items.Clear();
            if (adt.Tables[0].Rows.Count > 0)
            {
                ddlsurveyno.DataSource = adt.Tables[0];
                ddlsurveyno.DataTextField = "value"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlsurveyno.DataValueField = "value";
                ddlsurveyno.DataBind();
            }
            ddlsurveyno.Items.Insert(0, new ListItem("Select", "00"));
        }
        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00")
            {
                BindAwards();

                ddlsurveyno.Items.Clear();
                pnlform.Visible = false;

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

        protected void ddlaward_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00" && ddlaward.SelectedValue.ToString() != "00")
                {
                    BindSurveys();
                    pnlform.Visible = false;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlsurveyno_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00" && ddlaward.SelectedValue.ToString() != "00" && ddlsurveyno.SelectedValue.ToString() != "00" && rbtnlstAGNonAG.SelectedIndex != -1)
                {


                    BindData();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please Select All Feilds','error');", true);
                    return;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            Clear();
        }

        protected void GrdAppro_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                //e.Row.Cells[5].Width = 100;
                //e.Row.Cells[6].Width = 100;
                //e.Row.Cells[7].Width = 100;
                UsersBAL objbal = new UsersBAL();
                DropDownList ddlbank = (DropDownList)e.Row.FindControl("ddlbank");
                HiddenField hdnbank = (HiddenField)e.Row.FindControl("hdnbank");
                DataTable dtDist = new DataTable();
                ddlbank.Items.Clear();

                dtDist = objbal.GetbanksFormIX().Tables[0];
                if (dtDist.Rows.Count > 0)
                {
                    ddlbank.DataSource = dtDist;
                    ddlbank.DataTextField = "BankName"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                    ddlbank.DataValueField = "ID";
                    ddlbank.DataBind();
                }
                ddlbank.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));
                if (hdnbank.Value != "" && hdnbank.Value != null)
                {
                    ddlbank.Items.FindByValue(hdnbank.Value).Selected = true;
                }
            }
        }


        #region " New Code "

        #region " 2 "

        public void BindDistricts()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrictprov2.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrictprov2.DataSource = dtDist;
                    ddlDistrictprov2.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrictprov2.DataValueField = "DistID";
                    ddlDistrictprov2.DataBind();
                }
                ddlDistrictprov2.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        public void BindMandal()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrictprov2.SelectedValue.Trim());
                ddlMandalprov2.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandalprov2.DataSource = dtMandal;
                    ddlMandalprov2.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandalprov2.DataValueField = "MandalID";
                    ddlMandalprov2.DataBind();
                }
                ddlMandalprov2.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        protected void ddlMandalprov2_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ddlSyNoprov2.Items.Clear();

                ddlvillagenameprov2.Items.Clear();
                BindVillages();
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindVillages()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrictprov2.SelectedValue.ToString().Trim(), ddlMandalprov2.SelectedValue.ToString().Trim());
                ddlvillagenameprov2.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlvillagenameprov2.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlvillagenameprov2.DataTextField = "VillageName";
                    ddlvillagenameprov2.DataValueField = "VillageID";
                    ddlvillagenameprov2.DataBind();
                }
                ddlvillagenameprov2.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception)
            {
                throw;
            }
        }

        protected void ddlvillagenameprov2_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindRSRSurvey();
            }
            catch (Exception)
            {

                throw;
            }


        }

        public void BindRSRSurvey()
        {
            SurveyNoDetails snd = new SurveyNoDetails();
            try
            {
                List<ListItem> surveylist = new List<ListItem>();
                if (ddlDistrictprov2.SelectedValue.ToString() != "" && ddlMandalprov2.SelectedValue.ToString() != "" &&
                    ddlvillagenameprov2.SelectedValue.ToString() != "")
                {
                    List<string> lstsurvey = snd.PopulateSurveyNumber(ddlDistrictprov2.SelectedValue.ToString(),
                        ddlMandalprov2.SelectedValue.ToString(), ddlvillagenameprov2.SelectedValue.ToString());
                    if (lstsurvey != null && lstsurvey.Count > 0)
                    {
                        for (int i = 0; i < lstsurvey.Count; i++)
                        {
                            ListItem li = new ListItem();
                            li.Value = lstsurvey[i].ToString();
                            li.Text = lstsurvey[i].ToString();
                            surveylist.Add(li);

                        }
                        DataTable dt = snd.ToDataTable(surveylist);
                        ddlSyNoprov2.Items.Clear();
                        if (dt.Rows.Count > 0)
                        {
                            ddlSyNoprov2.DataSource = dt;
                            ddlSyNoprov2.DataTextField = "Text";
                            ddlSyNoprov2.DataValueField = "Value";
                            ddlSyNoprov2.DataBind();
                        }
                    }
                    else
                    {
                        //We are unbale to fetch the details form Webland
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','We are unbale to fetch the details from Webland','error');", true);
                    }
                    ddlSyNoprov2.Items.Insert(0, new ListItem("Select", "00"));
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlSyNoprov2_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlDistrictprov2.SelectedValue.ToString() != "" && ddlMandalprov2.SelectedValue.ToString() != ""
                    && ddlvillagenameprov2.SelectedValue.ToString() != "" && ddlSyNoprov2.SelectedValue.ToString() != "00")
                {

                    BindAgricultureData();
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        private void BindAgricultureData()
        {
            try
            {
                SurveyNoDetails snd = new SurveyNoDetails();
                List<APRR.SurveyService.pahani> lstphani = snd.PopulateSurveyDetails(ddlDistrictprov2.SelectedValue.ToString(),
                    ddlMandalprov2.SelectedValue.ToString(), ddlvillagenameprov2.SelectedValue.ToString(),
                    ddlSyNoprov2.SelectedValue.ToString());

                if (lstphani.Count > 0)
                {
                    //DataTable ssdt=  snd.ToDataTable(lstphani);
                    DataTable dtAG = new DataTable();
                    dtAG.Columns.AddRange(new DataColumn[24] {new DataColumn("SNo"),

                    new DataColumn("RSR_SurveyNo"), new DataColumn("RSR_TotalExtent"),
                    new DataColumn("RSR_SubDivision"),new DataColumn("RSR_SubDivisionExtent"),
                    new DataColumn("LandClassificationID"),new DataColumn("ClasificationLand"),
                    new DataColumn("LandTypeID"),new DataColumn("LandType"),
                    new DataColumn("KhataNo"),new DataColumn("AadharNo"), new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                    new DataColumn("Mobile_Number"),new DataColumn("PattadharExtent"),new DataColumn("ExtentSelection") ,
                    new DataColumn("AreaunderRequisition"), new DataColumn("East"),new DataColumn("West"), new DataColumn("North"),
                    new DataColumn("South"),new DataColumn("Structure_Type"),new DataColumn("Structure_Sub_Type"),new DataColumn("Structure_Count")
                }); //


                    foreach (APRR.SurveyService.pahani ls in lstphani)
                    {
                        dtAG.Rows.Add(ls.pSerialNo, ls.pBase_Survey_No, ls.pTotal_Extent, ls.pSurvey_no, ls.pAyakat_Extent, ls.pLand_Nature, ls.pLand_Nature,
                            ls.pLand_Classification, ls.pLand_Classification, ls.pKhata_Number, ls.AadharNo, ls.pPattadar_Name, ls.pPattadar_Father_Name, "",
                            ls.pOccupant_Extent, "Full", "", "", "", "", "");
                    }


                    if (dtAG.Rows.Count > 0)
                    {
                        //ViewState["AG"] = dtAG;

                    }

                }


            }
            catch (Exception)
            {

                throw;
            }
        }

        #endregion

        #region " 3 "

        public void BindDistricts3()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrictprov3.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrictprov3.DataSource = dtDist;
                    ddlDistrictprov3.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrictprov3.DataValueField = "DistID";
                    ddlDistrictprov3.DataBind();
                }
                ddlDistrictprov3.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        public void BindMandal3()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrictprov3.SelectedValue.Trim());
                ddlMandalprov3.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandalprov3.DataSource = dtMandal;
                    ddlMandalprov3.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandalprov3.DataValueField = "MandalID";
                    ddlMandalprov3.DataBind();
                }
                ddlMandalprov3.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        protected void ddlMandalprov3_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ddlSyNoprov3.Items.Clear();

                ddlvillagenameprov3.Items.Clear();
                BindVillages3();
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindVillages3()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrictprov3.SelectedValue.ToString().Trim(),
                    ddlMandalprov3.SelectedValue.ToString().Trim());
                ddlvillagenameprov3.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlvillagenameprov3.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlvillagenameprov3.DataTextField = "VillageName";
                    ddlvillagenameprov3.DataValueField = "VillageID";
                    ddlvillagenameprov3.DataBind();
                }
                ddlvillagenameprov3.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlvillagenameprov3_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindRSRSurvey3();
            }
            catch (Exception)
            {

                throw;
            }


        }

        public void BindRSRSurvey3()
        {
            SurveyNoDetails snd = new SurveyNoDetails();
            try
            {
                List<ListItem> surveylist = new List<ListItem>();
                if (ddlDistrictprov3.SelectedValue.ToString() != "" && ddlMandalprov3.SelectedValue.ToString() != "" &&
                    ddlvillagenameprov3.SelectedValue.ToString() != "")
                {
                    List<string> lstsurvey = snd.PopulateSurveyNumber(ddlDistrictprov3.SelectedValue.ToString(),
                        ddlMandalprov3.SelectedValue.ToString(), ddlvillagenameprov3.SelectedValue.ToString());
                    if (lstsurvey != null && lstsurvey.Count > 0)
                    {
                        for (int i = 0; i < lstsurvey.Count; i++)
                        {
                            ListItem li = new ListItem();
                            li.Value = lstsurvey[i].ToString();
                            li.Text = lstsurvey[i].ToString();
                            surveylist.Add(li);

                        }
                        DataTable dt = snd.ToDataTable(surveylist);
                        ddlSyNoprov3.Items.Clear();
                        if (dt.Rows.Count > 0)
                        {
                            ddlSyNoprov3.DataSource = dt;
                            ddlSyNoprov3.DataTextField = "Text";
                            ddlSyNoprov3.DataValueField = "Value";
                            ddlSyNoprov3.DataBind();
                        }
                    }
                    else
                    {
                        //We are unbale to fetch the details form Webland
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','We are unbale to fetch the details from Webland','error');", true);
                    }
                    ddlSyNoprov3.Items.Insert(0, new ListItem("Select", "00"));
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        #endregion

        #endregion


    }
}