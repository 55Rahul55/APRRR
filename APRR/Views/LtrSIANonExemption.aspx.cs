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
    public partial class LtrSIANonExemption : System.Web.UI.Page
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
                        string did = "";
                        if (portalUser != null)
                        {
                            did = portalUser.District_ID.ToString();


                        }
                        BindProjects(did);
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        #region project Name Binding
        public void BindProjects(string did)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlproj.Items.Clear();

                dtDist = objbal.GetProjectIDSIACoLApprovel(did, portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlproj.DataSource = dtDist;
                    ddlproj.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                    ddlproj.DataValueField = "ProjectID";
                    ddlproj.DataBind();
                }
                ddlproj.Items.Insert(0, new ListItem("Select", ""));
                ddlRequisitonNo.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception)
            {

                throw;
            }
        }

        #endregion

        public void BindRequesition(string ProjectID)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlRequisitonNo.Items.Clear();

                dtDist = objbal.Get_Requisiton_Requests_By_ProjectID(ddlproj.SelectedValue,portalUser.District_ID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlRequisitonNo.DataSource = dtDist;
                    ddlRequisitonNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                    ddlRequisitonNo.DataValueField = "Registration_ID";
                    ddlRequisitonNo.DataBind();
                }
                ddlRequisitonNo.Items.Insert(0, new ListItem("Select Requisiton Number", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }
        #region  Getting Ip Adreess
        public string GetIP()
        {
            string ipaddress = string.Empty; ;
            ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            if (ipaddress == "" || ipaddress == null)
                ipaddress = Request.ServerVariables["REMOTE_ADDR"];

            return ipaddress;
        }
        #endregion

        #region Saving File with Project name 
        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd-MM-yyyy");
            string pathsave = string.Empty;
            //  string path = ConfigurationManager.AppSettings["APRRRBRDOCs"] + "\\" + dt + "\\";
            string path = ConfigurationManager.AppSettings["APRRSIALetter"] +ddlproj.SelectedValue + "\\" +ddlRequisitonNo.SelectedValue+ "\\" + filetype + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }


        #endregion

        #region Clear Controls
        public void ClearControls()
        {
            ddlproj.Text = "";
            ddlRequisitonNo.ClearSelection();
            txtremarks.Text = "";
            divgrid.Visible = false;

        }
        #endregion

        #region Inserting Values

        protected void btnsubmit_Click(object sender, EventArgs e)
        {

            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                UsersBAL obj = new UsersBAL();
                SIANonExemption_Params objparams = new SIANonExemption_Params();
                objparams.CreatedBy = portalUser.UserID.ToString();
                objparams.UploadLetterForSIAExemption = savefile("SIA_Agency_Letter_to_Comm", FileExeemption);
                objparams.Remarks = txtremarks.Text.Trim();
                objparams.ApplicationNumber = ddlRequisitonNo.SelectedValue.ToString();
                int result = obj.UpdateSIANonExemptionCOL(objparams);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                title: 'Saved!',
                                text: 'Forwarded to Commissioner Successfully',
                                icon: 'success'

                            }).then((value) => {
                                window.location ='LtrSIANonExemption.aspx';
                            });", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                    return;
                }
                //    //  ProjectId,UploadLetterForSIAExemption,Remarks,CreatedBy,CreatedDate,UpdatedBY,UpdatedDate,SystemIP
                //    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                //    UsersBAL obj = new UsersBAL();
                //    SIANonExemption_Params objparams = new SIANonExemption_Params();
                //    objparams.ProjectId = ddlproj.SelectedValue;
                //    objparams.UploadLetterForSIAExemption = savefile("", FileExeemption);
                //    objparams.Remarks = txtremarks.Text.Trim();
                //    objparams.SystemIP = GetIP();
                //    objparams.CreatedBy = portalUser.UserID.ToString();
                //    objparams.UpdatedBY = "";
                //    objparams.UpdatedDate = "";
                //    objparams.ApplicationNumber = ddlRequisitonNo.SelectedValue.ToString();
                //    int result = obj.SaveSIANonExemption(objparams);
                //    if (result > 0)
                //    {
                //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                //        //Response.Redirect("LtrSIANonExemption.aspx");
                //        ClearControls();

                //    }
                //    else
                //    {
                //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                //        return;
                //    }
                //}
                //catch (Exception ex)
                //{
                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','" + ex.Message.ToString() + "','error');", true);

                //}
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','" + ex.Message.ToString() + "','error');", true);

            }
        }

        protected void btnnonexesubmit_Click(object sender, EventArgs e)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                UsersBAL obj = new UsersBAL();
                SIAExemption_Params objparams = new SIAExemption_Params();
                objparams.ProjectId = ddlproj.SelectedValue.ToString();
                objparams.ApplicationNumber = ddlRequisitonNo.SelectedValue.ToString();
                objparams.Status = "17";
                objparams.SystemIP = GetIP();
                objparams.Remarks = "";
                objparams.CreatedBy = portalUser.UserID.ToString();
                objparams.UpdatedBY = portalUser.UserID.ToString();
                objparams.Gramasabharesolution = savefile("Gramasabharesolution",filegramasabha);
                objparams.Expertcommitteereport = savefile("Expert_Committee_Report",fileexpert);
                objparams.SIAFinalreport = savefile("Sia_Final_Report",filesiafinalreport);
                int result = obj.UpdateSIANonExemptionFinalApprovalCOL(objparams);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                title: 'Saved!',
                                text: 'Submitted Successfully',
                                icon: 'success'

                            }).then((value) => {
                                window.location ='LtrSIANonExemption.aspx';
                            });", true);

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                    return;
                }

            }
            catch (Exception ex)
            {

                throw;
            }
        }
        #endregion

        #region GridBinding

        protected void BindSIAReport(string ProjectID)
        {
            try
            {
                UsersBAL ubal = new UsersBAL();
                DataTable dtSIAReport = new DataTable();
                UsersBAL objBal = new UsersBAL();

                dtSIAReport = objBal.GetSIANonGrid(ProjectID);
                if (dtSIAReport.Rows.Count > 0)
                {
                    if (dtSIAReport.Rows[0]["Exemption_Flag"].ToString() == "Y" || dtSIAReport.Rows[0]["NonExemption_Flag"].ToString() == "Y")
                    {
                        if (dtSIAReport.Rows[0]["NonExemption_Flag"].ToString() == "Y")
                        {
                            DataTable dt = ubal.GetNonsiaExcempbyID(ProjectID);
                            divgrid.Visible = true;
                            Label1.Visible = false;
                            grdReport.DataSource = dtSIAReport;
                            grdReport.DataBind();
                            lnknonexmsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                            lnknonexmsubmit.Enabled = false;
                            lblremarkscol.Text = "Remarks by Commissioner";
                          
                            hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COMM_Approval_Path"].ToString());
                            txtremarks.Text = dt.Rows[0]["NE_COMM_Approval_Remarks"].ToString();
                         
                            hyfileexemp.Visible = true;
                            txtremarks.ReadOnly = true;
                            FileExeemption.Visible = false;
                            lnkexempsubmit.Visible = false;
                            //  lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                            pnluploadcol.Visible = true;
                            fileexpert.Visible = false;
                            filegramasabha.Visible = false;
                            filesiafinalreport.Visible = false;
                            hyexpert.Visible = true;
                            hygramasabha.Visible = true;
                            hysiafinalreport.Visible = true;
                            hyexpert.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Expert_Report_Path"].ToString());
                            hysiafinalreport.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_SIA_Final_Report_Path"].ToString());
                            hygramasabha.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Gramasabha_Resolution_Path"].ToString());

                        }
                        if (dtSIAReport.Rows[0]["Exemption_Flag"].ToString() == "Y")
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','SIA Details Already Submitted','error');", true);
                            return;
                        }
                     
                    }
                    else
                    {
                        DataTable dt = ubal.GetNonsiaExcempbyID(ProjectID);
                        if (dt.Rows.Count > 0)
                        {
                            if (dt.Rows[0]["NE_COL_Status"].ToString() == "3")
                            {
                                divgrid.Visible = true;
                                Label1.Visible = false;
                                grdReport.DataSource = dtSIAReport;
                                grdReport.DataBind();
                                lblremarkscol.Text = "Remarks";
                                hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_letter_Path"].ToString());

                                txtremarks.Text = dt.Rows[0]["NE_COL_Remarks"].ToString();
                             
                                hyfileexemp.Visible = true;
                                txtremarks.ReadOnly = true;
                                FileExeemption.Visible = false;
                                lnkexempsubmit.Enabled = false;
                                lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                                pnluploadcol.Visible = false;
                            }
                            else if (dt.Rows[0]["NE_COL_Status"].ToString() == "4")
                            {
                                divgrid.Visible = true;
                                Label1.Visible = false;
                                grdReport.DataSource = dtSIAReport;
                                grdReport.DataBind();
                                lnknonexmsubmit.Text = "Submit";
                                lnknonexmsubmit.Enabled = true;
                                lblremarkscol.Text = "Commissioner Remarks";
                             
                                hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COMM_Approval_Path"].ToString());
                                txtremarks.Text = dt.Rows[0]["NE_COMM_Approval_Remarks"].ToString();
                              
                                hyfileexemp.Visible = true;
                                txtremarks.ReadOnly = true;
                                FileExeemption.Visible = false;
                                lnkexempsubmit.Enabled = false;
                                lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                                pnluploadcol.Visible = true;
                                fileexpert.Visible = true;
                                filegramasabha.Visible = true;
                                filesiafinalreport.Visible = true;
                                hyexpert.Visible = false;
                                hygramasabha.Visible = false;
                                hysiafinalreport.Visible = false;
                            }
                            else if (dt.Rows[0]["NE_COL_Status"].ToString() == "17")
                            {
                                divgrid.Visible = true;
                                Label1.Visible = false;
                                grdReport.DataSource = dtSIAReport;
                                grdReport.DataBind();
                                lnknonexmsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                                lnknonexmsubmit.Enabled = false;
                                lblremarkscol.Text = "Commissioner Remarks";
                             
                                hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COMM_Approval_Path"].ToString());
                                txtremarks.Text = dt.Rows[0]["NE_COMM_Approval_Remarks"].ToString();
                             
                                hyfileexemp.Visible = true;
                                txtremarks.ReadOnly = true;
                                FileExeemption.Visible = false;
                                lnkexempsubmit.Visible = false;
                                // lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                                pnluploadcol.Visible = true;
                                fileexpert.Visible = false;
                                filegramasabha.Visible = false;
                                filesiafinalreport.Visible = false;
                                hyexpert.Visible = true;
                                hygramasabha.Visible = true;
                                hysiafinalreport.Visible = true;
                                hyexpert.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Expert_Report_Path"].ToString());
                                hysiafinalreport.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_SIA_Final_Report_Path"].ToString());
                                hygramasabha.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Gramasabha_Resolution_Path"].ToString());

                            }
                        }
                        else
                        {
                            divgrid.Visible = true;
                            Label1.Visible = false;
                            grdReport.DataSource = dtSIAReport;
                            grdReport.DataBind();
                            lnkexempsubmit.Visible = true;
                            txtremarks.ReadOnly = false;
                            txtremarks.Text = "";
                            FileExeemption.Visible = true;
                            hyfileexemp.NavigateUrl = "";
                            hyfileexemp.Visible = false;
                          
                            lnkexempsubmit.Enabled = true;
                            pnluploadcol.Visible = false;
                            lnkexempsubmit.Text = "Submit";
                        }
                           
                    }
                   
                    //string exem = dtSIAReport.Rows[0]["Exemption_Flag"].ToString();
                    //if (dtSIAReport.Rows[0]["Exemption_Flag"].ToString() == "Y" || dtSIAReport.Rows[0]["NonExemption_Flag"].ToString() == "Y")
                    //{
                    //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','SIA Details Already Submitted','error');", true);
                    //    return;
                    //}
                    //else 
                    //{
                    //    divgrid.Visible = true;
                    //    Label1.Visible = false;
                    //    grdReport.DataSource = dtSIAReport;
                    //    grdReport.DataBind();
                    //}

                }
                else
                {
                    divgrid.Visible = false;
                    grdReport.DataSource = null;
                    grdReport.DataBind();
                    pnluploadcol.Visible = false;
                    //Label1.Visible = true;
                    //Label1.Text = "No Records Found";
                }
            }
            catch (Exception ex)
            {
            }


        }

        protected void grdReport_PreRender(object sender, EventArgs e)
        {
            if (grdReport.Rows.Count > 0)
            {
                grdReport.UseAccessibleHeader = true;
                grdReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReport.FooterRow.TableSection = TableRowSection.TableFooter;
            }
            else
            {

            }
        }


        #endregion

        protected void grdReport_RowDataBound(object sender, GridViewRowEventArgs e)
        {

        }

        protected void ddlproj_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindRequesition(ddlproj.SelectedValue);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("LtrSIANonExemption.aspx");
        }

        protected void ddlRequisitonNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindSIAReport(ddlRequisitonNo.SelectedValue);
        }
    }
}