using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class SanctionsCOLApproval : System.Web.UI.Page
    {
        Appendix1Bal objbal = new Appendix1Bal();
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
                        string ProjectID = "", DistID = "", RegistrationID = "";
                        if (portalUser != null)
                        {


                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString(); 
                            //hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID.ToString();

                            BindProjects(DistID);
                            
                        }


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindProjects(string did)
        {
            try
            {

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetSanctionsProjectID(did);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //a.ProjectID,R.Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindRequesition(string ProjectID)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlappno.Items.Clear();

                dtDist = objbal.GetSanctionsRequisitionNo(ProjectID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlappno.DataSource = dtDist;
                    ddlappno.DataTextField = "ReqID"; //ReqID
                    ddlappno.DataValueField = "ReqID";
                    ddlappno.DataBind();
                }
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00")
                {
                    BindRequesition(ddlProjectName.SelectedValue.Trim());
                 
                    //pnlremarks.Visible = false; commented for build
                }
            }
            catch (Exception ex)
            {

                throw;
            }
            

        }


        protected void ddlapp_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindGrid();
            }
            catch (Exception ex)
            {
                throw;
            }
            
        }
        public void Bindremarks(DataSet ds)
        {

            if (ds.Tables[0].Rows.Count > 0)
            {
                string dynamictag = string.Empty;
                if (ds.Tables[0].Rows[0]["LAO_Remarks_ASTS"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div  class='col-md-12'> <p class='m-0 green' style='text-align:justify'>" + ds.Tables[0].Rows[0]["LAO_Remarks_ASTS"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["LAO_Date_ASTS"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[0].Rows[0]["LAO_Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[0].Rows[0]["LAO_Desig"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                if (ds.Tables[0].Rows[0]["COL_Remarks_ASTS"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green' style='text-align:justify'>" + ds.Tables[0].Rows[0]["COL_Remarks_ASTS"].ToString() + "</p>" +
                                         "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["COL_Date_ASTS"].ToString() + "</p>" +
                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[0].Rows[0]["ColName"].ToString() + "</p>" +
                                             "<p class='m-0'>(" + ds.Tables[0].Rows[0]["COL_Desig"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                         "</div> </div> </div> </div> <hr />";
                }
                if (ds.Tables[0].Rows[0]["LAO_Remarks_BS"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green' style='text-align:justify'>" + ds.Tables[0].Rows[0]["LAO_Remarks_BS"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["LAO_Date_BS"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[0].Rows[0]["LAO_Name"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[0].Rows[0]["LAO_Desig"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }
                if (ds.Tables[0].Rows[0]["COL_Remarks_BS"].ToString() != "")
                {
                    dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green' style='text-align:justify'>" + ds.Tables[0].Rows[0]["COL_Remarks_BS"].ToString() + "</p>" +
                                          "<p class='m-0'><b>Date:</b> " + ds.Tables[0].Rows[0]["COL_Date_BS"].ToString() + "</p>" +
                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + ds.Tables[0].Rows[0]["ColName"].ToString() + "</p>" +
                                              "<p class='m-0'>(" + ds.Tables[0].Rows[0]["COL_Desig"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                          "</div> </div> </div> </div> <hr />";
                }


                liremarks.Text = dynamictag;
            }
        }
        public void BindGrid()
        {
            try
            {

                if (ddlappno.SelectedItem.Value != "00")
                {

                    txtASOrderNo.Text = ""; txtASDate.Text = ""; txtASAmount.Text = "";
                    txtTSOrderNo.Text = ""; txtTSDate.Text = ""; txtTSAmount.Text = "";
                    txtBSOrderNo.Text = ""; txtBSDate.Text = ""; txtBSAmount.Text = "";
                    hlASDocView.Visible = false; hlTSDocView.Visible = false; hlBSDocView.Visible = false;

                    Appendix1Bal objbal = new Appendix1Bal();
                    DataSet dtSanctions = objbal.GetBudgetSanctionDetails(ddlProjectName.SelectedValue.Trim(), ddlappno.SelectedValue.Trim());
                    txtremarks.Text = "";

                    if (dtSanctions.Tables[0].Rows.Count > 0)
                    {
                        pnlform.Visible = true;
                        //GO_AS_OrderNO	AS_Date	AS_Amount	AS_FilePath	GO_TS_OrderNO	TS_Date	TS_Amount	TS_FilePath	
                        //GO_BS_OrderNO	BS_Date	BS_Amount	BS_FilePath
                        txtASOrderNo.Text = dtSanctions.Tables[0].Rows[0]["GO_AS_OrderNO"].ToString();
                        txtASDate.Text = dtSanctions.Tables[0].Rows[0]["AS_Date"].ToString();
                        txtASAmount.Text = dtSanctions.Tables[0].Rows[0]["AS_Amount"].ToString();
                        if (!string.IsNullOrEmpty(dtSanctions.Tables[0].Rows[0]["AS_FilePath"].ToString()))
                        {
                            hlASDocView.Visible = true;
                            hdnASFilepath.Value = dtSanctions.Tables[0].Rows[0]["AS_FilePath"].ToString();
                            string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtSanctions.Tables[0].Rows[0]["AS_FilePath"].ToString().Trim());
                            hlASDocView.NavigateUrl = url;
                        }

                        txtTSOrderNo.Text = dtSanctions.Tables[0].Rows[0]["GO_TS_OrderNO"].ToString();
                        txtTSDate.Text = dtSanctions.Tables[0].Rows[0]["TS_Date"].ToString();
                        txtTSAmount.Text = dtSanctions.Tables[0].Rows[0]["TS_Amount"].ToString();
                        if (!string.IsNullOrEmpty(dtSanctions.Tables[0].Rows[0]["TS_FilePath"].ToString()))
                        {
                            hlTSDocView.Visible = true;
                            hdnTSFilepath.Value = dtSanctions.Tables[0].Rows[0]["TS_FilePath"].ToString();
                            string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtSanctions.Tables[0].Rows[0]["TS_FilePath"].ToString().Trim());
                            hlTSDocView.NavigateUrl = url;
                        }
               
                            
                        if (dtSanctions.Tables[0].Rows[0]["LAO_Flag_BS"].ToString() == "Y")
                        {
                            pnlbs.Visible = true;
                            txtBSOrderNo.Text = dtSanctions.Tables[0].Rows[0]["GO_BS_OrderNO"].ToString();
                            txtBSDate.Text = dtSanctions.Tables[0].Rows[0]["BS_Date"].ToString();
                            txtBSAmount.Text = dtSanctions.Tables[0].Rows[0]["BS_Amount"].ToString();
                            if (!string.IsNullOrEmpty(dtSanctions.Tables[0].Rows[0]["BS_FilePath"].ToString()))
                            {
                                hlBSDocView.Visible = true;
                                hdnBSFilepath.Value = dtSanctions.Tables[0].Rows[0]["BS_FilePath"].ToString();
                                string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtSanctions.Tables[0].Rows[0]["BS_FilePath"].ToString().Trim());
                                hlBSDocView.NavigateUrl = url;
                            }
                            //if (dtSanctions.Tables[0].Rows[0]["COL_Flag_BS"].ToString() == "Y")
                            //{
                            //    btnBSSubmit.Visible = true;
                            //    btnBSSubmit.Enabled = false;
                            //    btnBSSubmit.Text = "Budget Sanctions Submitted";
                            //    lnkaddnotes.Visible = false;
                            //    pnlsign.Visible = true;
                            //    txtremarks.Visible = false;
                            //    lnkviewpdf.Visible = true;

                            //}
                            //else
                            //{
                            //    btnBSSubmit.Visible = true;
                            //    btnBSSubmit.Enabled = true;
                            //    btnBSSubmit.Text = "Submit Budget Sanctions";
                            //    lnkaddnotes.Visible = true;
                            //    pnlsign.Visible = true;
                            //    txtremarks.Visible = false;
                            //    lnkviewpdf.Visible = true;
                            //}


                        }
                        else
                        {
                            pnlbs.Visible = false;
                        }
                        hdnstatus.Value = dtSanctions.Tables[0].Rows[0]["LAO_Flag_BS"].ToString();

                        if (dtSanctions.Tables[0].Rows[0]["LAO_Flag_BS"].ToString() == "Y" && dtSanctions.Tables[0].Rows[0]["COL_Flag_BS"].ToString() == "Y")
                        {
                            btnBSSubmit.Visible = true;
                            btnBSSubmit.Enabled = false;
                            btnBSSubmit.Text = "Submitted Budget Sanctions";
                            btnSubmit.Enabled = false;
                            btnSubmit.Text = "Submitted AS & TS";
                            lnkaddnotes.Visible = false;
                            pnlsign.Visible = true;
                            txtremarks.Visible = false;
                            lnkviewpdf.Visible = true;
                        }
                        else if (dtSanctions.Tables[0].Rows[0]["LAO_Flag_BS"].ToString() == "Y" && dtSanctions.Tables[0].Rows[0]["COL_Flag_BS"].ToString() == "N")
                        {
                            btnBSSubmit.Visible = true;
                            btnBSSubmit.Enabled = true;
                            btnBSSubmit.Text = "Submit Budget Sanctions";
                            btnSubmit.Visible = true;
                            btnSubmit.Enabled = false;
                            btnSubmit.Text = "AS & TS Submitted";
                            lnkaddnotes.Visible = true;
                            pnlsign.Visible = false;
                            txtremarks.Visible = true;
                            lnkviewpdf.Visible = true;
                        }
                        else if (dtSanctions.Tables[0].Rows[0]["COL_Flag_ASTS"].ToString() == "Y" && dtSanctions.Tables[0].Rows[0]["LAO_Flag_ASTS"].ToString() == "Y")
                        {
                            btnSubmit.Visible = true;
                            btnSubmit.Enabled = false;
                            btnSubmit.Text = "Submited AS & TS";

                            btnBSSubmit.Visible = false;
                            lnkaddnotes.Visible = false;
                            pnlsign.Visible = true;
                            txtremarks.Visible = false;
                            lnkviewpdf.Visible = true;

                        }
                        else if (dtSanctions.Tables[0].Rows[0]["COL_Flag_ASTS"].ToString() == "N" && dtSanctions.Tables[0].Rows[0]["LAO_Flag_ASTS"].ToString() == "Y")
                        {
                            btnSubmit.Enabled = true;
                            btnSubmit.Text = "Submit AS & TS";

                            btnBSSubmit.Visible = false;
                            lnkaddnotes.Visible = true;
                            pnlsign.Visible = false;
                            txtremarks.Visible = true;
                            lnkviewpdf.Visible = true;

                        }
                  
              
                        

                        






                        Bindremarks(dtSanctions);
                    }
                    else
                    {
                      
                     
                        pnlform.Visible = false;
                    
                    }
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnstatus.Value=="Y")
            {
                btnBSSubmit.Visible = true;
            }
            else
            {
                btnBSSubmit.Visible = false;
            }
            btnSubmit.Visible = true;
            txtremarks.Visible = true;
            pnlsign.Visible = false;
            //if (hdnflow.Value == "F")
            //{
            //    txtremarks.Visible = true;
            //    pnlsign.Visible = false;
            //    //ipdf.Visible = false;
            //    txtremarks.Focus();
            //    if (hdnstatus.Value == "1" || hdnstatus.Value == "2")
            //    {
            //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
            //    }
            //    else
            //    {
            //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
            //    }
            //}
            //if (hdnflow.Value == "R")
            //{

            //    if (hdnstatus.Value == "4" || hdnstatus.Value == "14")
            //    {
            //        txtremarks.Visible = true;

            //        txtremarks.Focus();
            //        pnlsign.Visible = false;
            //        //ipdf.Visible = false;
            //        if (hdnstatus.Value == "4")
            //        {
            //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('show');", true);
            //        }
            //        else if (hdnstatus.Value == "14")
            //        {
            //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidelaobutton('show');", true);
            //        }
            //    }
            //    else
            //    {
            //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidereturnbutton('hide');", true);
            //    }

            //}
        }

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            btnBSSubmit.Visible = false;
            btnSubmit.Visible = false;
            txtremarks.Visible = false;
            pnlsign.Visible = true;
            //  ipdf.Visible = true;
            //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

        }
     

        protected void btnBSSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                Appendix1Dal appendix1 = new Appendix1Dal();
                appendix1.COL_Remarks_Sanctions = txtremarks.Text;
                appendix1.Sanctionstype = "BS";
                appendix1.Create_By = hfuserid.Value.Trim();
                appendix1.ProjectID = ddlProjectName.SelectedItem.Value.Trim();
                appendix1.ReqID = ddlappno.SelectedValue.Trim();
                DataTable result = objbal.UpdateSanctionDetailsCOL(appendix1);

                if (result.Rows.Count > 0)
                {
                    if (result.Rows[0]["ID"].ToString() == "1")
                    {

                        ClearValues();
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Budget Sanctions Details Saved Successfully','success');", true);
                        return;
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Budget Sanctions Details Saved Un-Successfully','error');", true);
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Sanctions Details Saved Un-Successfully','error');", true);
                }
            }
            catch (Exception)
            {

                throw;
            }
        
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                Appendix1Dal appendix1 = new Appendix1Dal();
                appendix1.ProjectID = ddlProjectName.SelectedItem.Value.Trim();
                appendix1.ReqID = ddlappno.SelectedValue.Trim();
                appendix1.COL_Remarks_Sanctions = txtremarks.Text;
                appendix1.Sanctionstype = "ASTS";
                appendix1.Create_By = hfuserid.Value.Trim();
                DataTable result = objbal.UpdateSanctionDetailsCOL(appendix1);
                
                if (result.Rows.Count > 0)
                {
                    if (result.Rows[0]["ID"].ToString() == "1")
                    {

                        ClearValues();
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Budget Sanctions Details Saved Successfully','success');", true);
                        return;
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Budget Sanctions Details Saved Un-Successfully','error');", true);
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Sanctions Details Saved Un-Successfully','error');", true);
                }
            }
            catch (Exception)
            {

              
            }
         
        }

        private void ClearValues()
        {
            try
            {
                ddlappno.Items.Clear();
                ddlProjectName.ClearSelection();
                txtremarks.Text = "";
                txtASOrderNo.Text = ""; txtASDate.Text = ""; txtASAmount.Text = "";
                txtTSOrderNo.Text = ""; txtTSDate.Text = ""; txtTSAmount.Text = "";
                txtBSOrderNo.Text = ""; txtBSDate.Text = ""; txtBSAmount.Text = "";
                hlASDocView.Visible = false; hlTSDocView.Visible = false; hlBSDocView.Visible = false;
                pnlform.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}