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
    public partial class FormIX : System.Web.UI.Page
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
            if (ddlProjectName.SelectedValue.ToString()!="00")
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
            if (ddlProjectName.SelectedValue.ToString()!="00" && ddlReqNo.SelectedValue.ToString()!="00")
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
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" &&  ddlPN.SelectedValue.ToString()!="00")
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
                    if (txtref.Text=="")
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
                    pp.RCNo ="";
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
                        TextBox txtref = (TextBox)item.FindControl("txtref");
                        Label lbname = (Label)item.FindControl("lblname");
                        if (txtref.Text != "")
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
                            adt.Rows.Add(drs);
                        }
                    }
                    if (adt.Rows.Count > 0)
                    {
                        pp.ADT = adt;
                        DataTable dt = ubal.Save_FormIX(pp);
                        if (dt.Rows.Count > 0)
                        {
                            if (dt.Rows[0]["Msg"].ToString() == "Saved")
                            {
                                string id = dt.Rows[0]["IDK"].ToString();
                                string projectname = ddlProjectName.SelectedValue.ToString().Trim();
                                string appno = ddlReqNo.SelectedValue.ToString();
                                string PNID = ddlPN.SelectedValue.ToString();
                                string DDID = ddlDDID.SelectedValue.ToString();
                                Clear();
                                string queryst = QStringEncDecrypt.Encrypt("ProjectID=" + projectname + "&RequisitionNo=" + appno + "&PNID=" + PNID + "&DDID=" + DDID);
                                //                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                //    title: 'Success!',
                                //    text: 'Details Submitted',
                                //    icon: 'success'

                                //}).then((value) => {
                                //    window.open('FormIIGeneration.aspx?" + queryst + "','_blank');}); ", true);
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                                //Clear();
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
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please Enter Nature of Interest','error');", true);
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
            DataSet ds1 = ubal.GetApportionmentFormIX(did, pid, Appid, PNID, DDID, Aid, Survey,agrinonagri);
            DataSet dt = ubal.GetApportionment(did, pid, Appid, PNID, DDID, Aid, Survey, agrinonagri);
            if (ds1.Tables[0].Rows.Count>0)
            {

                //txtrcno.Text = ds1.Tables[0].Rows[0]["RcNo"].ToString();
                //txtrcdate.Text= ds1.Tables[0].Rows[0]["RcDate"].ToString();
                txtlandacqcaseno.Text= ds1.Tables[0].Rows[0]["LandAcqcaseno"].ToString();
                txtlandacqdate.Text= ds1.Tables[0].Rows[0]["LandAcqDate"].ToString();
                txtGazetteNo.Text = ds1.Tables[0].Rows[0]["GazetteNo"].ToString();
                txtGazetteNodateofpublication.Text = ds1.Tables[0].Rows[0]["GazetteDate"].ToString();
                txtnameofnewpapper1.Text= ds1.Tables[0].Rows[0]["NewsPaper1"].ToString();
                txtnewspapper1date.Text = ds1.Tables[0].Rows[0]["NewsPaper1Date"].ToString();
                txtnameofnewpapper2.Text = ds1.Tables[0].Rows[0]["NewsPaper2"].ToString();
                txtnewspapper2date.Text= ds1.Tables[0].Rows[0]["NewsPaper2Date"].ToString();
                txtLocalitypublication.Text= ds1.Tables[0].Rows[0]["Locality"].ToString();
                txtLocalitypublicationdate.Text= ds1.Tables[0].Rows[0]["LocalityDate"].ToString();
                txtabatementpaid.Text= ds1.Tables[0].Rows[0]["Abatementpaid"].ToString();
                txtabatementdate.Text = ds1.Tables[0].Rows[0]["AbatementDate"].ToString();
                txtpossessiondate.Text= ds1.Tables[0].Rows[0]["PossessionDate"].ToString();
                txtremarks.Text= ds1.Tables[0].Rows[0]["APPORTIONMENT"].ToString();
                GrdAppro.DataSource = ds1.Tables[1];
                GrdAppro.DataBind();
                btnGenerate.Enabled = false;
                pnlform.Visible = true;
            }
            else if (dt.Tables[1].Rows.Count > 0)
            {
              

               
                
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
                  
                    if (dt.Tables[1].Rows[0]["News_Paper"].ToString().ToLower()=="yes")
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
                    btnGenerate.Enabled = true;
                    pnlform.Visible = true;
                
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
            //DataSet adt = ubal.GetAwardNo(did, pid, Appid, PNID, DDID);
            //ddlaward.Items.Clear();
            //if (adt.Tables[0].Rows.Count > 0)
            //{
            //    ddlaward.DataSource = adt.Tables[0];
            //    ddlaward.DataTextField = "Award_No"; //ProjectID,UPPER(Project_Name) AS Project_Name
            //    ddlaward.DataValueField = "Award_No";
            //    ddlaward.DataBind();
            //}
            //ddlaward.Items.Insert(0, new ListItem("Select", "00"));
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
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString()!="00")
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
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00" && ddlaward.SelectedValue.ToString() != "00" && ddlsurveyno.SelectedValue.ToString()!="00" && rbtnlstAGNonAG.SelectedIndex!=-1)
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
    }
}