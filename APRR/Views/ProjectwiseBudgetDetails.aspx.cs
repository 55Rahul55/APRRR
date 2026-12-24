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
    public partial class ProjectwiseBudgetDetails : System.Web.UI.Page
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
                        //divNotes.Visible = false;
                      
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string ProjectID = "", DistID = "";

                        string DistID = "", ProjectID = "";


                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }
                        BindProjects();

                        //ProjectID = "CRR00099";

                        ddlProjectName.ClearSelection();
                        ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                        ddlProjectName.Enabled = false;

                        BindReqNo();

                    }
                }
            }
            catch (Exception ex)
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
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindReqNo();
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
        protected void ddlReqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
             
                if (ddlReqNo.SelectedItem.Value != "00")
                {
                   
                    txtASOrderNo.Text = ""; txtASDate.Text = ""; txtASAmount.Text = "";
                    txtTSOrderNo.Text = ""; txtTSDate.Text = ""; txtTSAmount.Text = "";
                    txtBSOrderNo.Text = ""; txtBSDate.Text = ""; txtBSAmount.Text = "";
                    hlASDocView.Visible = false; hlTSDocView.Visible = false; hlBSDocView.Visible = false;
                 
                    Appendix1Bal objbal = new Appendix1Bal();
                    DataSet dtSanctions = objbal.GetBudgetSanctionDetails(ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim());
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
                        if (dtSanctions.Tables[0].Rows[0]["LAO_Flag_BS"].ToString()=="Y" && dtSanctions.Tables[0].Rows[0]["LAO_Flag_ASTS"].ToString() == "Y")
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
                            btnBSSubmit.Visible = true;
                            btnBSSubmit.Enabled = false;
                            btnBSSubmit.Text = "Budget Sanctions Submitted";
                            btnSubmit.Visible = true;
                            btnSubmit.Enabled = false;
                            btnSubmit.Text = "Submitted AS & TS";
                            lnkaddnotes.Visible = false;
                            pnlsign.Visible = true;
                            txtremarks.Visible = false;
                            lnkviewpdf.Visible = true;
                        }
                        else if(dtSanctions.Tables[0].Rows[0]["LAO_Flag_BS"].ToString() == "N" && dtSanctions.Tables[0].Rows[0]["LAO_Flag_ASTS"].ToString() == "Y")
                        {
                            pnlbs.Visible = true;
                            btnBSSubmit.Visible = true;
                            btnBSSubmit.Enabled = true;
                            txtBSOrderNo.Text ="";
                            txtBSDate.Text = "";
                            txtBSAmount.Text = "";
                            btnSubmit.Visible = true;
                            btnSubmit.Enabled = false;
                            btnSubmit.Text = "Submitted AS & TS";
                            hlBSDocView.Visible = false;
                            lnkaddnotes.Visible = true;
                            lnkviewpdf.Visible = true;
                            pnlsign.Visible = false;
                            txtremarks.Visible = true;
                        }
                        else
                        {

                        }
                      
                      
                     
                      
                        Bindremarks(dtSanctions);
                    }
                    else
                    {
                        lnkaddnotes.Visible = true;
                        lnkviewpdf.Visible = false;
                        txtremarks.Visible = true;
                        pnlsign.Visible = false;
                        btnBSSubmit.Visible = false;
                        pnlform.Visible = true;
                        btnSubmit.Enabled = true;
                    }
                }
            }
            catch (Exception ex)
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
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                //if (ViewState["SavedData"] != null && ViewState["SavedData"].ToString() == "1")
                //{
                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Sanctions Details already exists','error');", true);
                //}
                //else
                //{
                Appendix1Dal appendix1 = new Appendix1Dal();
                appendix1.ProjectID = ddlProjectName.SelectedItem.Value.Trim();
                appendix1.ReqID = ddlReqNo.SelectedValue.Trim();
                appendix1.GO_AS_OrderNO = txtASOrderNo.Text;
                string ASDate = "";
                string[] ASary = txtASDate.Text.Split('/');
                if (ASary != null && ASary.Length > 0)
                {
                    ASDate = ASary[2] + "-" + ASary[1] + "-" + ASary[0];
                }
                appendix1.AS_Date = ASDate;
                appendix1.AS_Amount = txtASAmount.Text;// ddlHabitation.SelectedValue.Trim();
                if (flASFile.HasFile)
                {
                    appendix1.AS_FilePath = savefile("AS", flASFile);
                }
                else if (!string.IsNullOrEmpty(hdnASFilepath.Value))
                {
                    appendix1.AS_FilePath = hdnASFilepath.Value;
                }
                appendix1.GO_TS_OrderNO = txtTSOrderNo.Text;
                string TSDate = "";
                string[] TSary = txtTSDate.Text.Split('/');
                if (TSary != null && TSary.Length > 0)
                {
                    TSDate = TSary[2] + "-" + TSary[1] + "-" + TSary[0];
                }
                appendix1.TS_Date = TSDate;
                appendix1.TS_Amount = txtTSAmount.Text;// ddlHabitation.SelectedValue.Trim();
                if (flTSFile.HasFile)
                {
                    appendix1.TS_FilePath = savefile("TS", flTSFile);
                }
                else if (!string.IsNullOrEmpty(hdnTSFilepath.Value))
                {
                    appendix1.TS_FilePath = hdnTSFilepath.Value;
                }

                //appendix1.GO_BS_OrderNO = txtBSOrderNo.Text;
                //string BSDate = "";
                //if (!string.IsNullOrEmpty(txtBSDate.Text))
                //{
                //    string[] BSary = txtBSDate.Text.Split('/');
                //    if (BSary != null && BSary.Length > 0)
                //    {
                //        BSDate = BSary[2] + "-" + BSary[1] + "-" + BSary[0];
                //    }
                //}
                
                //appendix1.BS_Date = BSDate;
                //appendix1.BS_Amount = txtBSAmount.Text;// ddlHabitation.SelectedValue.Trim();
                //string BSFilepath = "";
                //if (flBSFile.HasFile)
                //{
                //    BSFilepath = savefile("BS", flBSFile);
                //}
                //else if (!string.IsNullOrEmpty(hdnBSFilepath.Value))
                //{
                //    BSFilepath = hdnBSFilepath.Value;
                //}

                //appendix1.BS_FilePath = BSFilepath;
                appendix1.Create_By = hfuserid.Value.Trim();
                appendix1.LAO_Remarks_Sanctions = txtremarks.Text;
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable result = objbal.SaveASTSDetails(appendix1);
                if (result.Rows.Count > 0)
                {
                    if (result.Rows[0]["ID"].ToString() == "1")
                    {

                        ClearValues();
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','AS & TS Details Saved Successfully','success');", true);
                        return;
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','AS & TS Details Saved Un-Successfully','error');", true);
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','AS & TS Details Saved Un-Successfully','error');", true);
                }
                //}
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["SanctionDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + filetype + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileNameWithoutExtension(file.FileName);
                String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret + dt + Path.GetExtension(file.FileName);
                file.SaveAs(pathsave);
            }

            return pathsave;

        }

        private void ClearValues()
        {
            try
            {
                ddlReqNo.ClearSelection();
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
        protected void btnclear_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {

                throw;
            }

        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = true;
            txtremarks.Text = "";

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
            txtremarks.Visible = false;
            btnBSSubmit.Visible = false;
            btnSubmit.Visible = false;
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
                appendix1.ProjectID = ddlProjectName.SelectedItem.Value.Trim();
                appendix1.ReqID = ddlReqNo.SelectedValue.Trim();
                appendix1.GO_BS_OrderNO = txtBSOrderNo.Text;
                string BSDate = "";
                if (!string.IsNullOrEmpty(txtBSDate.Text))
                {
                    string[] BSary = txtBSDate.Text.Split('/');
                    if (BSary != null && BSary.Length > 0)
                    {
                        BSDate = BSary[2] + "-" + BSary[1] + "-" + BSary[0];
                    }
                }

                appendix1.BS_Date = BSDate;
                appendix1.BS_Amount = txtBSAmount.Text;// ddlHabitation.SelectedValue.Trim();
                string BSFilepath = "";
                if (flBSFile.HasFile)
                {
                    BSFilepath = savefile("BS", flBSFile);
                }
                else if (!string.IsNullOrEmpty(hdnBSFilepath.Value))
                {
                    BSFilepath = hdnBSFilepath.Value;
                }

                appendix1.BS_FilePath = BSFilepath;
                appendix1.LAO_Remarks_Sanctions = txtremarks.Text;
                appendix1.Create_By = hfuserid.Value.Trim();
                DataTable result = objbal.SaveBSDetails(appendix1);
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
    }
}