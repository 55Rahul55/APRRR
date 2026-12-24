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
using System.Xml;
using System.Net;
using System.Web.Services;
using BAL;
using DAL;
using System.Diagnostics;
using APRR.Utillities;




namespace APRR.Views
{
    public partial class Form6A : System.Web.UI.Page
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
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            string did = portalUser.District_ID.ToString();
                          //  Get2018ActDetails();
                            BindProjects(did);
                            //txtproject.Text = portalUser.ProjectName.ToString();
                            // txtproject.Text = portalUser.RoleID.ToString();
                        }

                    }
                }
            }
            catch (Exception)
            {

                throw;
            }

        }
        public void Get2018ActDetails()
        {
            Appendix1Bal objbal = new Appendix1Bal();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            DataTable dt = objbal.Check2018Flag(portalUser.UserID);
            if (dt.Rows.Count > 0)
            {
                if (dt.Rows[0]["2018Act_Flag"].ToString() == "Y")
                {
                    Response.Redirect("/APRR/Views/Form6A18ACT.aspx");
                }
            }
        }
        public void BindProjects(string did)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectsLAOPN(did, hfuserid.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public string GetIP()
        {
            string ipaddress = string.Empty; ;
            ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            if (ipaddress == "" || ipaddress == null)
                ipaddress = Request.ServerVariables["REMOTE_ADDR"];

            return ipaddress;
        }

        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            try
            {
                UsersBAL obj = new UsersBAL();
                Form6A_Params objparams = new Form6A_Params();
                objparams.ProjectID = ddlProjectName.SelectedValue.ToString().Trim();
                objparams.ApplicationNo = ddlappno.SelectedValue.ToString().Trim();
                objparams.RC_No ="";
                hdnRcNo.Value ="";
                objparams.Date = txtDate.Text.Trim();
                hdnDate.Value = txtDate.Text.Trim();
                objparams.SummaryOfSocialImpactAssessmentRTP = txtSummary.Text.Trim();
                objparams.NoOFLandAcquisition = txtTotalFamilies.Text.Trim();
                objparams.ReasonsForDisplacement = txtReasons.Text.Trim();
                objparams.Saction_43_1ActJCAdminstratorIssused = txtSectionsAct.Text.Trim();
                // objparams.Saction_43_1ActJCAdminstratorIssused_Date = DateTime.ParseExact(txtDate2.Text, "dd/MM/yyyy", null).ToString();
                objparams.Saction_43_1ActJCAdminstratorIssused_Date = txtDate2.Text.Trim();
                objparams.IsLandAcquiredProvisionsSaction_40Act = radioLand.SelectedValue.ToString().Trim();
                if (radioLand.SelectedValue.ToString().Trim() == "1")
                {
                    objparams.UnderSubSaction_4OF40Act_DC = txtSub.Text.Trim();
                }
                else
                {
                    objparams.UnderSubSaction_4OF40Act_DC = "";
                }
                objparams.SystemIp = GetIP();
                objparams.CreatedBy = hfuserid.Value;

                DataTable result = obj.Save_Form6A(objparams);
                if (result.Rows.Count > 0)
                {

                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);

                    Response.Redirect("/APRR/Views/PNSelection.aspx?" + QStringEncDecrypt.Encrypt("PID=" + ddlProjectName.SelectedValue.ToString() + "&Appid=" + ddlappno.SelectedValue.ToString() + "&IDK=" + result.Rows[0]["IDK"].ToString() + "&DID=" + result.Rows[0]["DistrictID"].ToString()));

                    //     ClearControls();
                    //    // Response.Redirect("FormVI.aspx?RCNo=" + hdnRcNo.Value + "&Date=" + hdnDate.Value);

                    //   // ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "MyFunctionn()", true);
                    //    UsersBAL objbal = new UsersBAL();
                    //    DataTable dtData = new DataTable();
                    ////    dtData = objbal.GetForm6Data();
                    //    string RcNo = "";
                    //    string Date = "";

                    //    string idk = result.Rows[0]["IDK"].ToString();

                    //    string Pid = "CRR00024";
                    //    string url = "/APRR/Views/Form6ADoc.aspx?" + QStringEncDecrypt.Encrypt("PID=" + Pid.ToString().Trim() + "&idk=" + idk);
                    //   // h1Doc.NavigateUrl = url;
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                    return;
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','" + ex.Message.ToString() + "','error');", true);

            }
        }

        public void ClearControls()
        {
            pnlsub.Visible = false;
           // txtRCNo.Text = "";
            txtDate.Text = "";
            txtSummary.Text = "";
            txtTotalFamilies.Text = "";
            txtReasons.Text = "";
            txtSectionsAct.Text = "";
            txtDate2.Text = "";
            radioLand.ClearSelection();
            checkOne.Checked = false;
            txtSub.Text = "";
        }
        public void BindDetails()
        {
            UsersBAL ub = new UsersBAL();
            DataSet dt = ub.GET_Form6A(ddlappno.SelectedValue.ToString());

            if (dt.Tables[0].Rows.Count > 0)
            {
                ClearControls();
                //txtRCNo.Text = dt.Tables[0].Rows[0]["RC.No"].ToString().Trim();
                txtDate.Text = dt.Tables[0].Rows[0]["DateCol"].ToString().Trim();
                txtSummary.Text = dt.Tables[0].Rows[0]["SummaryOfSocialImpactAssessmentRTP"].ToString().Trim();
                txtTotalFamilies.Text = dt.Tables[0].Rows[0]["NoOFLandAcquisition"].ToString().Trim();
                txtReasons.Text = dt.Tables[0].Rows[0]["ReasonsForDisplacement"].ToString().Trim();
                txtSectionsAct.Text = dt.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused"].ToString().Trim();
                txtDate2.Text = dt.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused Date"].ToString().Trim();
                btnGenerate.Visible = true;
                btnGenerate.Enabled = false;
                btnnext.Visible = true;
                radioLand.SelectedValue = dt.Tables[0].Rows[0]["IsLandAcquiredProvisionsSaction-40Act"].ToString().Trim();
                if (dt.Tables[0].Rows[0]["IsLandAcquiredProvisionsSaction-40Act"].ToString().Trim() == "1")
                {
                    pnlsub.Visible = true;

                    txtSub.Text = dt.Tables[0].Rows[0]["UnderSubSaction-(4)OF(40)Act DC- Study under Sact-4ActBeExempted"].ToString();
                }
                else
                {

                    pnlsub.Visible = false;
                }
            }
            else
            {
                ClearControls();
                btnGenerate.Visible = true;
                btnGenerate.Enabled = true;
                btnnext.Visible = false;

            }


        }
        protected void ddlappno_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlappno.SelectedValue.ToString() != "00")
                {
                    BindDetails();
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void radioLand_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (radioLand.SelectedValue.ToString() == "1")
            {
                pnlsub.Visible = true;
            }
            else
            {
                pnlsub.Visible = false;
            }
        }

        protected void btnnext_Click(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                UsersBAL ub = new UsersBAL();
                DataSet dt = ub.GET_Form6A(ddlappno.SelectedValue.ToString());
                if (dt.Tables[0].Rows.Count > 0)
                {
                    Response.Redirect("/APRR/Views/PNSelection.aspx?" + QStringEncDecrypt.Encrypt("PID=" + ddlProjectName.SelectedValue.ToString() + "&Appid=" + ddlappno.SelectedValue.ToString() + "&IDK=" + dt.Tables[0].Rows[0]["IDK"].ToString() + "&DID=" + dt.Tables[0].Rows[0]["DistrictID"].ToString()));
                }



            }

        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL ub = new UsersBAL();
                    DataSet ads = ub.GET_Form6A_APPNO(ddlProjectName.SelectedValue.ToString(), hfuserid.Value, portalUser.District_ID);
                    if (ads.Tables[0].Rows.Count > 0)
                    {
                        if (ads.Tables[0].Rows.Count > 0)
                        {
                            ddlappno.DataSource = ads.Tables[0];
                            ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                            ddlappno.DataValueField = "Registration_ID";
                            ddlappno.DataBind();
                        }
                       
                    }
                    ddlappno.Items.Insert(0, new ListItem("Select", "00"));
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}