using System;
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
    public partial class TreesStructsCorpsForestDept : System.Web.UI.Page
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
                        divdetails.Visible = false;

                        BindDistricts();
                        string DistID = "";
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();

                            DistID = portalUser.District_ID;
                        }
                        BindProjects();

                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(DistID).Selected = true;
                        ddlDistrict.Enabled = false;
                        Bindtoken();
                    }
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
        public void Bindtoken()
        {
            SignBAL sbal = new SignBAL();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

            if (portalUser.Sign_Flag == "Y")
            {
                hfSignEnable.Value = "Y";
            }
            else
            {
                hfSignEnable.Value = "N";
            }
            //  hfSignEnable.Value = ConfigurationManager.AppSettings["SignEnable"].ToString();
            DataTable dt = sbal.ValidateSign(hfuserid.Value, "");
            if (dt.Rows.Count > 0)
            {
                hdntokentype.Value = dt.Rows[0]["TokenType"].ToString();
            }
            else
            {
                hdntokentype.Value = "";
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


                dtDist = objbal.GetProjectsTreesDetailsForestDept(portalUser.District_ID, portalUser.Depid);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindAppids()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                DataTable ads = objbal.GetRequisitionsTreesDetailsForestDept(portalUser.District_ID, portalUser.Depid, ddlProjectName.SelectedValue.ToString());
                ddlappno.Items.Clear();
                if (ads.Rows.Count > 0)
                {

                    ddlappno.DataSource = ads;
                    ddlappno.DataTextField = "RegistrationID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlappno.DataValueField = "RegistrationID";
                    ddlappno.DataBind();


                }
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDistricts()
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


            }

        }
        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlPNID.Items.Clear();
            ddlappno.Items.Clear();
            ddlMandal.Items.Clear();
            ddlVillage.Items.Clear();
            BindAppids();
        }

        protected void ddlappno_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlPNID.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];


                dtDist = objbal.GetPNIDTreesTreesDetailsForestDept(portalUser.District_ID, portalUser.Depid, ddlProjectName.SelectedValue.ToString(),ddlappno.SelectedValue.ToString());
                if (dtDist.Rows.Count > 0)
                {
                    ddlPNID.DataSource = dtDist;
                    ddlPNID.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlPNID.DataValueField = "PNID";
                    ddlPNID.DataBind();
                }
                ddlPNID.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlPNID_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindMandals();
            }
            catch (Exception)
            {

                throw;
            }
        }
        private void BindMandals()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtMandal = new DataTable();
                dtMandal = objbal.GetMandalsTrees(ddlProjectName.SelectedValue.Trim(), ddlappno.SelectedValue.Trim(),
                                                                ddlPNID.SelectedValue.Trim(), ddlDistrict.SelectedValue.Trim());
                ddlMandal.Items.Clear();
                ddlVillage.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {

                    ddlMandal.DataSource = dtMandal;
                    ddlMandal.DataTextField = "MandalName"; // //MandalID,MandalName
                    ddlMandal.DataValueField = "MandalID";
                    ddlMandal.DataBind();

                }

                ddlMandal.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void Binddetails()
        {
            try
            {
               // divdetails.Visible = false;
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtTrees = new DataTable();
                dtTrees = objbal.GetPNwiseTreesDetailsForestDept(ddlPNID.SelectedValue.Trim(), portalUser.District_ID, portalUser.Depid,ddlProjectName.SelectedValue.ToString(),ddlappno.SelectedValue.ToString(),ddlMandal.SelectedValue.ToString(),ddlVillage.SelectedValue.ToString(),rbtnlstAGNonAG.SelectedValue.ToString());
                //if (dtTrees.Rows.Count > 0)
                //{
                if (dtTrees.Rows.Count > 0)
                {
                    divdetails.Visible = true;
                    gvTreeStructCorpDetails.DataSource = dtTrees;
                    gvTreeStructCorpDetails.DataBind();
                    pnlupload.Visible = true;
                }
                else
                {
                    divdetails.Visible = true;
                    gvTreeStructCorpDetails.DataSource = dtTrees;
                    gvTreeStructCorpDetails.DataBind();
                    gvTreeStructCorpDetails.UseAccessibleHeader = true;
                    gvTreeStructCorpDetails.HeaderRow.TableSection = TableRowSection.TableHeader;
                    //gvTreeStructCorpDetails.FooterRow.TableSection = TableRowSection.TableFooter;
                    pnlupload.Visible = false;
                }
                //gvTreeStructCorpDetails.UseAccessibleHeader = true;
                //gvTreeStructCorpDetails.HeaderRow.TableSection = TableRowSection.TableHeader;
                //gvTreeStructCorpDetails.FooterRow.TableSection = TableRowSection.TableFooter;

                //}
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtvill = objbal.GetVillagesTrees(ddlProjectName.SelectedValue.Trim(), ddlappno.SelectedValue.Trim(), ddlPNID.SelectedValue.Trim(),
                                                                ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim());
                ddlVillage.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillage.DataSource = dtvill; //VillageID,VillageName
                    ddlVillage.DataTextField = "VillageName";
                    ddlVillage.DataValueField = "VillageID";
                    ddlVillage.DataBind();
                }
                ddlVillage.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnGetDetails_Click(object sender, EventArgs e)
        {
            Binddetails();
        }
        public string savefile(FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + ddlappno.SelectedValue.ToString() + "\\" + ddlPNID.SelectedValue.ToString() + "\\";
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


                pathsave = path + "\\" + ret + dt + ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }
        protected void btnaccept_Click(object sender, EventArgs e)

        {
            try
            {
             
                bool ischecked = false;
                Appendix1Dal appendix1 = new Appendix1Dal();
                foreach (GridViewRow row in gvTreeStructCorpDetails.Rows)
                {
                    if (row.RowType == DataControlRowType.DataRow)
                    {
                        CheckBox chkSelect = row.Cells[0].FindControl("chkSelect") as CheckBox;
                        if (chkSelect.Checked == true)
                        {
                            ischecked = true;
                        }
                    }
                }
                if (!ischecked)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please check atleast one record','success');", true);
                    return;
                }
                string surveyreportpath = savefile(filesurveyrep);
                string estmation = savefile(fileestimation);
                string signedpath = savefile(filesignedcopy);
                #region " Table Type "

                DataTable dtAGData = new DataTable();

                dtAGData.Columns.Add("IDK");
                dtAGData.Columns.Add("TypeofArea");
                dtAGData.Columns.Add("Field_Survey_Conducted_Date");
                dtAGData.Columns.Add("IsCompensation_Applicability");
                dtAGData.Columns.Add("Compensation_Desc");
                dtAGData.Columns.Add("Estimated_Compensation");
                dtAGData.Columns.Add("DeptRemarks");
                dtAGData.Columns.Add("Field_Survey_Report_Filepath");
                dtAGData.Columns.Add("Estimation_Procedure_Filepath");
                dtAGData.Columns.Add("Final_Report_Signed_Copy_Filepath");
                
                if (gvTreeStructCorpDetails.Rows.Count > 0)
                {
                    foreach (GridViewRow row in gvTreeStructCorpDetails.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            CheckBox chkSelect = row.Cells[0].FindControl("chkSelect") as CheckBox;
                            if (chkSelect.Checked == true)
                            {
                                HiddenField hdnidk = row.FindControl("hdnidk") as HiddenField;
                                DropDownList ddlarea = row.FindControl("ddlarea") as DropDownList;
                                TextBox txtfeilddate = row.FindControl("txtfeilddate") as TextBox;
                                DropDownList ddlcompen = row.FindControl("ddlcompen") as DropDownList;
                                TextBox txtdesc = row.FindControl("txtdesc") as TextBox;
                                TextBox txtestamt = row.FindControl("txtestamt") as TextBox;
                                TextBox txtRemarks = row.FindControl("txtRemarks") as TextBox;
                                string[] wary = txtfeilddate.Text.Split('/');
                                string WhatDate = "";
                                if (wary != null && wary.Length > 0)
                                {
                                    WhatDate = wary[2] + "-" + wary[1] + "-" + wary[0];
                                }
                                dtAGData.Rows.Add(hdnidk.Value.Trim(), ddlarea.SelectedValue.ToString(), WhatDate, ddlcompen.SelectedValue.ToString(), txtdesc.Text, txtestamt.Text, txtRemarks.Text, surveyreportpath,estmation,signedpath);

                            }
                        }
                    }
                }
                #endregion

                appendix1.PNwiseType_RR_TRESS_FLOW = dtAGData;
                appendix1.CreatedBy = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();

                int result = objbal.SavePNwiseTreesDetailsForestDept(appendix1);
                if (result > 0)
                {

                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to Deputy Inspector of Survey');", true);
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Submitted to LAO Successfully','success');", true);
                    Binddetails();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Saved Un-Successfully');", true);
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnreject_Click(object sender, EventArgs e)
        {
            try
            {
                bool ischecked = false;
                Appendix1Dal appendix1 = new Appendix1Dal();
                foreach (GridViewRow row in gvTreeStructCorpDetails.Rows)
                {
                    if (row.RowType == DataControlRowType.DataRow)
                    {
                        CheckBox chkSelect = row.Cells[0].FindControl("chkSelect") as CheckBox;
                        if (chkSelect.Checked == true)
                        {
                            ischecked = true;
                        }
                    }
                }
                if (!ischecked)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please check atleast one record','success');", true);
                    return;
                }

                DataTable dtAGData = new DataTable();

                dtAGData.Columns.Add("IDK");

                appendix1.PNwiseType_RR_TRESS_FLOW = dtAGData;
                appendix1.CreatedBy = hfuserid.Value.Trim();

            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void gvTreeStructCorpDetails_PreRender(object sender, EventArgs e)
        {
            if (gvTreeStructCorpDetails.Rows.Count > 0)
            {
                gvTreeStructCorpDetails.UseAccessibleHeader = true;
                gvTreeStructCorpDetails.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvTreeStructCorpDetails.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }
    }
}