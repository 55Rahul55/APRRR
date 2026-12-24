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
    public partial class AwardGenerationConsent : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();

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
                    Page.MaintainScrollPositionOnPostBack = false;
                    //CreateTextBox("txtDynamic");
                    if (!IsPostBack)
                    {

                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        hfuserid.Value = portalUser.UserID.ToString();
                        //TextBox txtDynamic = new TextBox();
                        if (portalUser != null)
                        {
                        }
                        BindProject();
                        //CreateTextBox("txtDynamic");
                    }
                    else
                    {

                    }

                }
            }
            catch (Exception)
            {

            }
        }



        public void BindProject()
        {
            try
            {
                DataTable dtProj = new DataTable();
                ddlProject.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    //  [Project_Name_Get_LAO_PN_FormD]   @did @UserID
                    //ProjectID	Project_Name   (@did @UserID
                    dtProj = objbal.Get_ProjectName_From_DConsent("", hfuserid.Value);
                    if (dtProj.Rows.Count > 0)
                    {
                        ddlProject.DataSource = dtProj;
                        ddlProject.DataTextField = "Project_Name"; // ProjectID	Project_Name 	Project_Name  ProjectID	Project_Name
                        ddlProject.DataValueField = "ProjectID";
                        ddlProject.DataBind();
                    }

                }
                ddlProject.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindReq()
        {
            try
            {
                DataTable dtReq = new DataTable();
                ddlRequisition.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_RegNo_FORME_Consent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), "");
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlRequisition.DataSource = dtReq;
                        ddlRequisition.DataTextField = "Requisition_Number"; // ProjectID	Project_Name
                        ddlRequisition.DataValueField = "Requisition_Number";
                        ddlRequisition.DataBind();
                    }
                }
                ddlRequisition.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }

        public void BindFormc()
        {
            try
            {
                DataTable dtReq = new DataTable();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_PN_FORME_AwardConsent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString());
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlfromc.DataSource = dtReq;
                        ddlfromc.DataTextField = "Form_C_Number"; // ProjectID	Project_Name
                        ddlfromc.DataValueField = "Form_C_Number";
                        ddlfromc.DataBind();
                    }
                }
                ddlfromc.Items.Insert(0, new ListItem("Select", "00"));
            }
            catch (Exception)
            {
            }
        }
        public void BindSurveyNos()
        {
            try
            {
                DataTable dt = objbal.Get_Agri_NonAgri_FORM_G3_AwardConsent(ddlProject.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString(), rbtnlstAGNonAG.SelectedValue.ToString(), ddlfromc.SelectedValue.ToString());
                if (dt.Rows.Count > 0)
                {
                    //dt.Columns.Add("SuveryNowithextent", typeof(string), "[RSR_SurveyNo]+'|'+[AreaUnderRequisition]");

                    ddlSurveyNo.DataSource = dt;
                    ddlSurveyNo.DataTextField = "SuveryNowithname"; // ProjectID	Project_Name RSR_SurveyNo AreaUnderRequisition
                    ddlSurveyNo.DataValueField = "IDK";
                    ddlSurveyNo.DataBind();
                    //for (int i = 0; i < dt.Rows.Count; i++)
                    //{
                    //    ddlSurveyNo.Items.Add(dt.Rows[i]["COLUNA1"].ToString() + dt.Rows[i]["COLUNA2"].ToString() + dt.Rows[i]["COLUNA3"].ToString());
                    //    ddlSurveyNo.DataValueField = dt.Rows[i]["COLUNA1"].ToString();

                    //}
                }
                ddlSurveyNo.Items.Insert(0, new ListItem("Select", "00"));
            }
            catch (Exception)
            {
            }
        }

        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00")
                {
                    BindReq();
                    ddlfromc.Items.Clear();
                }
            }
            catch (Exception)
            {
            }
        }

        protected void ddlRequisition_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00")
                {
                    ddlfromc.Items.Clear();
                    BindFormc();
                }
                else
                {
                    ddlSurveyNo.Items.Clear();
                    ddlfromc.Items.Clear();
                    divExtent.Visible = false;
                    panelAward.Visible = false;
                    ClearItems();
                    lblName.Visible = false;
                    lblDistName.Visible = false;
                    lblTMandal.Visible = false;
                    txtExtent.Text = string.Empty;
                }
            }
            catch (Exception ex)
            {
                throw;
            }
        }


        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlRequisition.Items.Clear();
            ddlfromc.Items.Clear();
            ddlfromc.Items.Clear();
            ddlSurveyNo.Items.Clear();
        }

        protected void ddlfromc_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00")
            {
                //panelAward.Visible = true;
                //BindPNID();
                BindSurveyNos();
                //Get_AwardGenerationDetails(rbtnlstAGNonAG.SelectedValue.Trim(), ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), ddlfromc.SelectedValue.Trim());
            }
            else
            {
                ddlSurveyNo.Items.Clear();
                divExtent.Visible = false;
                panelAward.Visible = false;
                ClearItems();
                lblName.Visible = false;
                lblDistName.Visible = false;
                lblTMandal.Visible = false;
                txtExtent.Text = string.Empty;
            }

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                //AgriorNonAgri ProjectID RequisitionNo FormC_ID DraftAwardNo RCNo RCDate SubjectText
                //ReadText CustomText FormCPublicationTable ProposedPaymentText DLNCTable SurveyNo ExtentAcres ApportonmentText
                AwardGenerationConsentParams paramss = new AwardGenerationConsentParams();
                paramss.AgriorNonAgri = rbtnlstAGNonAG.SelectedValue.Trim();
                paramss.ProjectID = ddlProject.SelectedValue.Trim();
                paramss.RequisitionNo = ddlRequisition.SelectedValue.Trim();
                paramss.FormC_ID = ddlfromc.SelectedValue.Trim();
                paramss.PresentName = txtPresent.Text.Trim();
                paramss.DraftAwardNo = txtAwardNo.Text.Trim();
                paramss.RCNo = txtRCNo.Text.Trim();

                string RCDate = txtDate.Text;
                string[] RCDateSplit = RCDate.Split('/');
                string RCDateSplitValue = RCDateSplit[2] + "-" + RCDateSplit[1] + "-" + RCDateSplit[0];
                paramss.RCDate = RCDateSplitValue;
                paramss.SubjectText = txtSubject.Text.Trim().Replace("<br />", "");
                paramss.ReadText = txtRead.Text.Trim().Replace("<br />", "");
                paramss.CustomText = txtCustom.Text.Trim().Replace("<br />", "");
                paramss.ProposedPaymentText = txtProposed.Text.Trim().Replace("<br />", "");
                paramss.SurveyNo = ddlSurveyNo.SelectedValue.Trim();
                paramss.ExtentAcres = txtExtent.Text.Trim().Replace("<br />", "");
                paramss.ApportonmentText = txtApportonmentCustom.Text.Trim().Replace("<br />", "");
                paramss.Name = lblName.Text.Trim();
                paramss.FatherName = lblFname.Text.Trim();
                paramss.DistName = lblDistName.Text.Trim();
                paramss.MandalName = lblMandal.Text.Trim();
                paramss.VillageName = lblVillage.Text.Trim();
                paramss.CreatedBy = hfuserid.Value;

                DataTable result1 = objbal.SaveAwardGenerationDetailsConsent(paramss);
                if (result1.Rows[0].ItemArray[0].ToString() == "1")
                {
                    //string path = GenerateawardFormDPdfs("");
                    //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    //WebClient req = new WebClient();
                    //HttpResponse response = HttpContext.Current.Response;
                    //string filePath = path;
                    //response.Clear();
                    //response.ClearContent();
                    //response.ClearHeaders();
                    //response.Buffer = true;
                    //response.AddHeader("Content-Disposition", "attachment;filename=" + Path.GetFileNameWithoutExtension(path) + ".pdf");
                    //byte[] data = req.DownloadData(filePath);
                    //response.BinaryWrite(data);
                    //response.End();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/AwardGenerationConsent.aspx';
                        });", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                    return;

                }
            }
            catch (Exception ex)
            {
                //AgriorNonAgri ProjectID RequisitionNo FormC_ID DraftAwardNo RCNo RCDate SubjectText
                //    ReadText CustomText FormCPublicationTable ProposedPaymentText DLNCTable SurveyNo ExtentAcres ApportonmentText
                throw ex;
            }
        }


        protected void Get_AwardGenerationDetailsConsent(string LandType, string ProjectID, string ReqNo, string PNID)
        {
            try
            {
                DataSet dtDLNC = new DataSet();
                UsersBAL objBal = new UsersBAL();
                string surveyno = ddlSurveyNo.SelectedValue.ToString();
                dtDLNC = objBal.Get_AwardGenerationDetailsConsent(LandType, ProjectID, ReqNo, PNID, surveyno);
                if (dtDLNC.Tables[0].Rows.Count > 0)
                {


                    btnSubmit.Text = "Submitted";
                    btnSubmit.Enabled = false;
                    // Agri_NonAgri,Project_ID,Requisition_No,Form_C_ID,Draft_Award_No,RC_No,
                    //--Award_Date
                    //   isnull(convert(varchar, Award_Date, 103), '') as Award_Date
                    //,[Subject],[Read],[Order],Proposed_Payment_Details,Survey_No,Extent_in_Acres,Apportionment,
                    //txtPresent txtAwardNo txtRCNo txtDate txtSubject txtRead txtCustom txtProposed ddlSurveyNo txtApportonmentCustom
                    txtPresent.Text = dtDLNC.Tables[0].Rows[0]["PresentName"].ToString();
                    txtPresent.Enabled = false;
                    txtAwardNo.Text = dtDLNC.Tables[0].Rows[0]["Draft_Award_No"].ToString();
                    txtAwardNo.Enabled = false;
                    txtRCNo.Text = dtDLNC.Tables[0].Rows[0]["RC_No"].ToString();
                    txtRCNo.Enabled = false;
                    txtDate.Text = dtDLNC.Tables[0].Rows[0]["Award_Date"].ToString();
                    txtDate.Enabled = false;
                    txtSubject.Text = dtDLNC.Tables[0].Rows[0]["Subject"].ToString();

                    txtRead.Text = dtDLNC.Tables[0].Rows[0]["Read"].ToString();
                    txtRead.Enabled = false;
                    //txtRead.ReadOnly = true;
                    txtCustom.Text = dtDLNC.Tables[0].Rows[0]["Order"].ToString();
                    txtCustom.Enabled = false;
                    txtProposed.Text = dtDLNC.Tables[0].Rows[0]["Proposed_Payment_Details"].ToString();
                    txtProposed.Enabled = false;
                    ddlSurveyNo.ClearSelection();
                    BindSurveyNos();
                    if (!string.IsNullOrEmpty(dtDLNC.Tables[0].Rows[0]["Survey_No"].ToString().Trim()))
                    {
                        ddlSurveyNo.Items.FindByValue(dtDLNC.Tables[0].Rows[0]["Survey_No"].ToString().Trim()).Selected = true;
                        // ddlSurveyNo.Enabled = false;
                    }
                    //Get_SurveyExtentDetails(ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim(), ddlfromc.SelectedValue.Trim(), ddlSurveyNo.SelectedValue.Trim());
                    //txtExtent.Text = dtDLNC.Tables[0].Rows[0]["Extent_in_Acres"].ToString();
                    txtApportonmentCustom.Text = dtDLNC.Tables[0].Rows[0]["Apportionment"].ToString();
                    txtApportonmentCustom.Enabled = false;

                    txtExtent.Text = dtDLNC.Tables[0].Rows[0]["Extent_in_Acres"].ToString();
                    //  txtExtent.Enabled = false;
                    //lblName.Text = dtDLNC.Tables[0].Rows[0]["NameOfPattadhar"].ToString();
                    lblDistName.Text = dtDLNC.Tables[0].Rows[0]["DistrictName"].ToString();
                    //string CopyName = "Smt." + dtSurvey.Rows[0]["NameOfPattadhar"].ToString() + ", W/o " + dtSurvey.Rows[0]["Father_HusbandName"].ToString() + ", of " + dtSurvey.Rows[0]["MandalName"].ToString() + ", and " + dtSurvey.Rows[0]["VillageName"].ToString();
                    //MandalName,VillageName
                    string CopyName = dtDLNC.Tables[0].Rows[0]["Name"].ToString() + " , " + dtDLNC.Tables[0].Rows[0]["FatherName"].ToString() + " , " + dtDLNC.Tables[0].Rows[0]["MandalName"].ToString() + " , " + dtDLNC.Tables[0].Rows[0]["VillageName"].ToString();
                    lblShowName.Text = CopyName.Trim();
                    //lblFname.Text = dtDLNC.Tables[0].Rows[0]["Father_HusbandName"].ToString();
                    //lblMandal.Text = dtDLNC.Tables[0].Rows[0]["MandalName"].ToString();
                    //lblVillage.Text = dtDLNC.Tables[0].Rows[0]["VillageName"].ToString();
                    lblTMandal.Text = " , " + dtDLNC.Tables[0].Rows[0]["MandalName"].ToString();

                    if (dtDLNC.Tables[1].Rows.Count > 0)
                    {

                        grdPub.DataSource = dtDLNC.Tables[1];
                        grdPub.DataBind();

                        grdPub.UseAccessibleHeader = true;
                        grdPub.HeaderRow.TableSection = TableRowSection.TableHeader;
                        grdPub.FooterRow.TableSection = TableRowSection.TableFooter;
                    }
                    if (dtDLNC.Tables[1].Rows.Count >= 0)
                    {
                        grdPub.DataSource = dtDLNC.Tables[1];
                        grdPub.DataBind();
                        //grdPub.UseAccessibleHeader = true;
                        //grdPub.HeaderRow.TableSection = TableRowSection.TableHeader;
                    }
                    if (dtDLNC.Tables[2].Rows.Count > 0)
                    {
                        grdDLNC.DataSource = dtDLNC.Tables[2];
                        grdDLNC.DataBind();

                        grdDLNC.UseAccessibleHeader = true;
                        grdDLNC.HeaderRow.TableSection = TableRowSection.TableHeader;
                        grdDLNC.FooterRow.TableSection = TableRowSection.TableFooter;
                    }
                    if (dtDLNC.Tables[2].Rows.Count >= 0)
                    {
                        grdDLNC.DataSource = dtDLNC.Tables[2];
                        grdDLNC.DataBind();
                    }
                    ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "Disable()", true);
                }
                else
                {
                   // ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "Enable()", true);
                    ClearItems();
                    if (dtDLNC.Tables[1].Rows.Count > 0)
                    {

                        grdPub.DataSource = dtDLNC.Tables[1];
                        grdPub.DataBind();

                        grdPub.UseAccessibleHeader = true;
                        grdPub.HeaderRow.TableSection = TableRowSection.TableHeader;
                        grdPub.FooterRow.TableSection = TableRowSection.TableFooter;
                    }
                    if (dtDLNC.Tables[1].Rows.Count >= 0)
                    {
                        grdPub.DataSource = dtDLNC.Tables[1];
                        grdPub.DataBind();
                        //grdPub.UseAccessibleHeader = true;
                        //grdPub.HeaderRow.TableSection = TableRowSection.TableHeader;
                    }
                    if (dtDLNC.Tables[2].Rows.Count > 0)
                    {
                        grdDLNC.DataSource = dtDLNC.Tables[2];
                        grdDLNC.DataBind();

                        grdDLNC.UseAccessibleHeader = true;
                        grdDLNC.HeaderRow.TableSection = TableRowSection.TableHeader;
                        grdDLNC.FooterRow.TableSection = TableRowSection.TableFooter;
                    }
                    if (dtDLNC.Tables[2].Rows.Count >= 0)
                    {
                        grdDLNC.DataSource = dtDLNC.Tables[2];
                        grdDLNC.DataBind();
                    }
                    txtExtent.Enabled = false;
                    ddlSurveyNo.Enabled = true;
                    txtApportonmentCustom.Enabled = true;
                    txtPresent.Enabled = true;
                    txtRCNo.Enabled = true;
                    txtAwardNo.Enabled = true;
                    txtRCNo.Enabled = true;
                    txtDate.Enabled = true;
                    txtProposed.Enabled = true;
                    txtSubject.Enabled = true;
                    txtRead.Enabled = true;
                    txtCustom.Enabled = true;

                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public void ClearItems()
        {
            try
            {
                btnSubmit.Text = "Submit";
                btnSubmit.Enabled = true;
                txtAwardNo.Text = "";
                txtRCNo.Text = "";
                txtDate.Text = "";
                txtSubject.Text = "";
                txtRead.Text = "";
                txtCustom.Text = "";
                txtProposed.Text = "";
                txtApportonmentCustom.Text = "";
                txtExtent.Text = "";
            }
            catch (Exception)
            {

                throw;
            }


        }
        public class AwardParams
        {
            public string Extent { get; set; }
            public string Name { get; set; }
            public string DistName { get; set; }
            public string CopyName { get; set; }
            public string ShowName { get; set; }
            public string Fname { get; set; }
            public string Mandal { get; set; }
            public string Village { get; set; }
            public string MandalName { get; set; }
            public string TMandalName { get; set; }
        }


        protected void ddlSurveyNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00" && ddlSurveyNo.SelectedValue.Trim() != "00")
                {
                    panelAward.Visible = true;
                    //BindPNID();
                    lblName.Visible = true;
                    lblDistName.Visible = true;
                    lblTMandal.Visible = true;
                    divExtent.Visible = true;
                    Get_AwardGenerationDetailsConsent(rbtnlstAGNonAG.SelectedValue.Trim(), ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), ddlfromc.SelectedValue.Trim());
                    Get_SurveyExtentDetails(ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), rbtnlstAGNonAG.SelectedValue.Trim(), ddlfromc.SelectedValue.Trim(), ddlSurveyNo.SelectedValue.Trim());
                }
                else
                {
                    divExtent.Visible = false;
                    panelAward.Visible = false;
                    ClearItems();
                    txtExtent.Text = "";
                    lblName.Visible = false;
                    lblDistName.Visible = false;
                    lblTMandal.Visible = false;
                    txtExtent.Text = string.Empty;
                }



            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
        //[WebMethod]
        //public static List<AwardParams> GetSurveyLabels(string ProjectID, string AppID, string LandType, string formcid, string SurveyNo)
        //{
        //    List<AwardParams> lst = new List<AwardParams>();
        //    try
        //    {
        //        DataTable dtSurvey = new DataTable();
        //        UsersBAL objBal = new UsersBAL();
        //        dtSurvey = objBal.Get_SurveyExtentDetails(ProjectID, AppID, LandType, formcid, SurveyNo);

        //        if (dtSurvey.Rows.Count > 0)
        //        {
        //            foreach (DataRow row in dtSurvey.Rows)
        //            {
        //                AwardParams lstAward = new AwardParams();
        //                lstAward.Extent = row["AreaUnderRequisition"].ToString();
        //                lstAward.Name = row["NameOfPattadhar"].ToString();
        //                lstAward.DistName = row["DistName"].ToString();
        //                string CopyName = row["NameOfPattadhar"].ToString() + " , " + row["Father_HusbandName"].ToString() + " , " + row["MandalName"].ToString() + " , " + row["VillageName"].ToString();
        //                lstAward.ShowName = CopyName;
        //                lstAward.Fname = row["Father_HusbandName"].ToString();
        //                lstAward.MandalName = row["MandalName"].ToString();
        //                lstAward.Village = row["VillageName"].ToString();
        //                lstAward.TMandalName = row["MandalName"].ToString();

        //                lst.Add(lstAward);
        //            }

        //        }

        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //    return lst;
        //}

        protected void Get_SurveyExtentDetails(string ProjectID, string AppID, string LandType, string formcid, string SurveyNo)
        {
            try
            {
                DataTable dtSurvey = new DataTable();
                UsersBAL objBal = new UsersBAL();
                dtSurvey = objBal.Get_SurveyExtentDetails_AwardConsent(ProjectID, AppID, LandType, formcid, SurveyNo);
                if (dtSurvey.Rows.Count > 0)
                {
                    lblSurveyNo.Text = dtSurvey.Rows[0]["RSR_SubDivision"].ToString();  
                    lblExtent.Text = dtSurvey.Rows[0]["AreaUnderRequisition"].ToString();
                    //AreaUnderRequisition NameOfPattadhar Father_HusbandName DistName  MandalName VillageName
                    txtExtent.Text = dtSurvey.Rows[0]["AreaUnderRequisition"].ToString();
                    lblName.Text = dtSurvey.Rows[0]["NameOfPattadhar"].ToString();
                    lblDistName.Text = dtSurvey.Rows[0]["DistName"].ToString();
                    //string CopyName = "Smt." + dtSurvey.Rows[0]["NameOfPattadhar"].ToString() + ", W/o " + dtSurvey.Rows[0]["Father_HusbandName"].ToString() + ", of " + dtSurvey.Rows[0]["MandalName"].ToString() + ", and " + dtSurvey.Rows[0]["VillageName"].ToString();
                    string CopyName = dtSurvey.Rows[0]["NameOfPattadhar"].ToString() + " , " + dtSurvey.Rows[0]["Father_HusbandName"].ToString() + " , " + dtSurvey.Rows[0]["MandalName"].ToString() + " , " + dtSurvey.Rows[0]["VillageName"].ToString();
                    lblShowName.Text = CopyName.Trim();
                    lblFname.Text = dtSurvey.Rows[0]["Father_HusbandName"].ToString();
                    lblMandal.Text = dtSurvey.Rows[0]["MandalName"].ToString();
                    lblVillage.Text = dtSurvey.Rows[0]["VillageName"].ToString();
                    lblTMandal.Text = " , " + dtSurvey.Rows[0]["MandalName"].ToString();
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public string GenerateawardFormDPdfs(string pid)
        {
            //string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=PN2023548001&ty=FormD");
            //Uri gen = new Uri(websiteurl);
            RequestsBAL rbal = new RequestsBAL();
            //DataSet ds = rbal.GetRequestsByCOLid(id);
            //string pid = ds.Tables[0].Rows[0]["Create_By"].ToString();
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string fpath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\Proceedings_" + dt + ".pdf";
            bool result = false;
            string url = string.Empty;
            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\";
            if (!Directory.Exists(Filepath))
            {
                Directory.CreateDirectory(Filepath);
            }
            if (!Directory.Exists(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\"))
            {
                Directory.CreateDirectory(ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\");
            }
            if (!File.Exists(fpath))
            {
                try
                {
                    DateTime cretaedDate = DateTime.Now.Date;
                    url = "http://localhost/Views/AwargenerationDocConsent.aspx?type=" + rbtnlstAGNonAG.SelectedValue.ToString() + "&PID=" + ddlProject.SelectedValue.ToString() + "&Appid=" + ddlRequisition.SelectedValue.ToString() + "&PNID=" + ddlfromc.SelectedValue.ToString();
                    //string strappno = "?RequestId=" + lblAppNo.Text.Trim();
                    //string strUserid = "&Userid=" + lblUserId.Text.Trim();

                    //if (report == "Requisitions")
                    //{
                    //    url = "http://localhost/Views/Form1.aspx";
                    //}
                    //else if (report == "Appendix-I")
                    //{
                    //    url = "http://localhost/Views/AppendixIReport.aspx";
                    //}
                    //else if (report == "Appendix-II")
                    //{
                    //    url = "http://localhost/Views/AppendixIIReport.aspx";
                    //}
                    //else if (report == "Appendix-III")
                    //{
                    //    url = "http://localhost/Views/AppendixIIIReport.aspx";

                    //}



                    string path = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "AwardProceedings" + "\\";


                    string pathEXE = ConfigurationManager.AppSettings["PDFEXE"];

                    var wkhtmlDir = path;
                    var wkhtml = pathEXE + "Amaravathiack.exe";
                    PdfConvertAward.ConvertHtmlToPdf(url, fpath);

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

        //TextBox tb;
        //static int i = 0;
        //private void createControls()
        //{
        //    int count = this.NumberOfControls;
        //    int count1 = this.NumberOfLabels;

        //    for (int i = 0; i < count; i++)
        //    {
        //        Label lblSno = new Label();
        //        Label lblEx = new Label();
        //        TextBox tx = new TextBox();
        //        tx.ID = "txtApportonmentCustom_" + i;
        //        //lblSno.Text = "Survey No :" + ddlSurveyNo.SelectedValue.Trim();
        //        //lblEx.Text = "Extent :" + txtExtent.Text.Trim();
        //        //Add the Controls to the container of your choice
        //        //string Sno = "Survey No :" + ddlSurveyNo.SelectedValue.Trim();
        //        //string Ex = "Extent :" + txtExtent.Text.Trim();
        //        //pnltxtBoxes.Attributes.Add("<div class='row'>" + "<div class='col-sm-3'>" + Sno + "</div>" + "<div class='col-sm-6'>" + "</div>" + "<div class='col-sm-3'>" + Ex + "</div>" + "</div>", "<div runat='server' visible='false'></div>");
        //        //pnltxtBoxes.Controls.Add(lblSno);
        //        //pnltxtBoxes.Controls.Add(lblEx);
        //        //pnltxtBoxes.Controls.Add(tx);
        //        pnltxtBoxes.Attributes.Add("<div class='row'>" + "<div class='col-sm-12'>" + "<asp:TextBox ID='" + tx.ID + "' runat='server' CssClass = 'textarea form-control mceEditor'  Style = 'padding-top: 18%' AutoComplete = 'off' ></asp:TextBox>" + " </div>", "");

        //        tx.Attributes.Add("class", "textarea form-control mceEditor");
        //        ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "Disable()", true);
        //        Literal lit = new Literal();
        //        lit.Text = "<br/>";
        //        lit.Text = "<br/>";
        //        pnltxtBoxes.Controls.Add(lit);
        //    }
        //}

        //private void AddApportonment()
        //{
        //    try
        //    {
        //        Label lblSno = new Label();
        //        Label lblEx = new Label();
        //        TextBox tx = new TextBox();
        //        //tx.ID = "txtApportonmentCustom_" + type.ToString();
        //        tx.ID = "txtApportonmentCustom_" + NumberOfControls.ToString();
        //        //tx.CssClass("style", "CssClass:textarea form-control mceEditor");
        //        string Sno = "Survey No :" + ddlSurveyNo.SelectedValue.Trim();
        //        string Ex = "Extent :" + txtExtent.Text.Trim();
        //        tx.Attributes.Add("class", "textarea form-control mceEditor");
        //        pnlLabels.Attributes.Add("<div class='row'>" + "<div class='col-sm-3'>" + Sno + "</div>" + "<div class='col-sm-6'>" + "</div>" + "<div class='col-sm-3'>" + Ex + "</div>" + "</div>", "<div runat='server' visible='false'></div>");
        //        pnltxtBoxes.Attributes.Add("<div class='row'>" + "<div class='col-sm-12'>" + "<asp:TextBox ID='" + tx.ID + "' runat='server' CssClass = 'textarea form-control mceEditor'  Style = 'padding-top: 18%' AutoComplete = 'off' ></asp:TextBox>" + " </div>", "");
        //        //pnltxtBoxes.Controls.Add(lblSno);
        //        //pnltxtBoxes.Controls.Add(lblEx);
        //        //pnltxtBoxes.Controls.Add(tx);
        //        DataTable dtA = new DataTable();
        //        dtA.Columns.AddRange(new DataColumn[1] { new DataColumn("Apportonment") }); //
        //        dtA.Rows.Add(tx.Text.Trim());
        //        ViewState["App"] = dtA;

        //        ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "Disable()", true);
        //        Literal lit = new Literal();
        //        lit.Text = "<br/>";
        //        lit.Text = "<br/>";
        //        pnltxtBoxes.Controls.Add(lit);
        //        this.NumberOfControls++;
        //    }
        //    catch (Exception ex)
        //    {

        //        throw ex;
        //    }

        //}

        //protected void btnAdd_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        AddApportonment();
        //    }
        //    catch (Exception ex)
        //    {

        //        throw ex;
        //    }
        //    // int i = 0;
        //    //addSomeControl(ddlSurveyNo.SelectedValue.Trim());

        //    //lblSurveyBind.Text = ddlSurveyNo.SelectedValue.Trim();
        //    //lblExtentBind.Text = txtExtent.Text.Trim();
        //    //int index = pnltxtBoxes.Controls.OfType<TextBox>().ToList().Count + 1;
        //    //this.CreateTextBox("txtDynamic" + index);
        //    //i++;
        //    //for (int j = 0; j <= i; j++)
        //    //{
        //    //    tb = new TextBox();
        //    //    tb.ID = j.ToString();

        //    //    pnltxtBoxes.Controls.Add(tb);
        //    //}
        //    //    int index = pnltxtBoxes.Controls.OfType<TextBox>().ToList().Count + 1;
        //    //this.CreateTextBox("txtDynamic" + index);
        //    //CreateTextBox("txtApportonmentCustom", ddlSurveyNo.SelectedValue.Trim());
        //    //i++;

        //    //throw new NotImplementedException();
        //    //Button button = (Button)sender;
        //    //if (button.ID == "btnAdd")
        //    //{
        //    //    int count = findcontrolcount("DynamicText");
        //    //    TextBox text = new TextBox();
        //    //    text.ID = "DynamicText-" + Convert.ToString(count + 1);
        //    //    pnltxtBoxes.Controls.Add(text);

        //    //    Literal lit = new Literal();
        //    //    lit.Text = "<br/>";
        //    //    pnltxtBoxes.Controls.Add(lit);
        //    //}
        //}

        //public void CreateTextBox(string id)
        //{
        //    TextBox txt = new TextBox();
        //    txt.ID = id;
        //    pnltxtBoxes.Controls.Add(txt);

        //    Literal lt = new Literal();
        //    lt.Text = "<br />";
        //    pnltxtBoxes.Controls.Add(lt);
        //}



    }

}