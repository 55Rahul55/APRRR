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
    public partial class DDEntry : System.Web.UI.Page
    {
        UsersBAL objBal = new UsersBAL();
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
                            string DistID = portalUser.District_ID;
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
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
                DataTable fdt = new DataTable();
                fdt.Columns.Add("ProjectID");
                fdt.Columns.Add("Project_Name");
                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectsLAODD(did, hfuserid.Value);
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
        public void BindAppids()
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL ub = new UsersBAL();
                    DataSet ads = ub.GET_APPNO_DD(ddlProjectName.SelectedValue.ToString(), hfuserid.Value, portalUser.District_ID);
                    ddlappno.Items.Clear();
                        if (ads.Tables[0].Rows.Count > 0)
                        {
                            ddlappno.DataSource = ads.Tables[0];
                            ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                            ddlappno.DataValueField = "Registration_ID";
                            ddlappno.DataBind();
                        }
                    ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

                }

            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            try
            {
                DDEntryParams objParms = new DDEntryParams();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string pid = ddlProjectName.SelectedValue.ToString();
                string appid = ddlappno.SelectedValue.ToString();
                string pnid = ddlpn.SelectedValue.ToString();
                DataTable adt = objBal.GetPurpose(pid, appid, pnid);
                if (adt.Rows.Count > 0)
                {
                    string queryst = QStringEncDecrypt.Encrypt("idk=" + adt.Rows[0]["IDK"].ToString() + "&RCNO=" + "123" + "&Date=" + adt.Rows[0]["Date"].ToString() + "&Pid=" + ddlProjectName.SelectedValue.ToString() + "&Did=" + portalUser.District_ID.Trim());
                    Response.Redirect("/APRR/Views/DDGenerationPNWise.aspx?" + queryst);

                }
                else
                {
                    objParms.RCNo = "";
                    objParms.Date = txtDate.Text.Trim();
                    objParms.PurposeofLandAcquisition = txtPurpose.Text.Trim();
                    objParms.CreatedBy = portalUser.UserID.Trim();
                    objParms.DistId = portalUser.District_ID.Trim();
                    objParms.ProjectID = ddlProjectName.SelectedValue.ToString();
                    objParms.APPID = ddlappno.SelectedValue.ToString();
                    objParms.PNID = ddlpn.SelectedValue.ToString();
                    hdnPid.Value = portalUser.ProjectID.Trim();
                    hdnDid.Value = portalUser.District_ID.Trim();
                    DataTable result = objBal.InsertDDEntryDetails(objParms);
                    if (result.Rows.Count > 0)
                    {
                        string id = result.Rows[0][0].ToString();
                        Session["DDIDK"] = id;
                        string queryst = QStringEncDecrypt.Encrypt("idk=" + id + "&RCNO=" + "123" + "&Date=" + txtDate.Text.Trim() + "&Pid=" + objParms.ProjectID + "&Did=" + objParms.DistId.Trim());
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                title: 'Success!',
                text: 'Details Submitted',
                icon: 'success'
            
            }).then((value) => {
                window.location ='DDGenerationPNWise.aspx?" + queryst + "';}); ", true);
                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','DD Entry Submitted Successfully','success');", true);
                        //string url = "/APRR/Views/DraftDeclarationDoc.aspx?" + QStringEncDecrypt.Encrypt("RCNO=" + txtRCNo.Text.Trim() + "&Date=" + txtDate.Text.Trim());
                        //Response.Write("<script> window.open('"+ url + "','_blank');</script>");
                        //Response.Redirect("/APRR/Views/DraftDeclarationDoc.aspx?" + QStringEncDecrypt.Encrypt("RCNO=" + txtRCNo.Text.Trim() + "&Date=" + txtDate.Text.Trim()));
                        // h1Doc.NavigateUrl = "~/APRR/Views/DraftDeclarationDoc.aspx?" + QStringEncDecrypt.Encrypt("RCNO=" + txtRCNo.Text.Trim() + "&Date=" + txtDate.Text.Trim());
                        //Response.Redirect("/APRR/Views/DraftDeclarationDoc.aspx?" + QStringEncDecrypt.Encrypt("RCNO=" + txtRCNo.Text.Trim() + "&Date=" + txtDate.Text.Trim()));
                        //                string url = "/APRR/Views/DDGenerationPNWise.aspx?" + QStringEncDecrypt.Encrypt("RCNO=" + txtRCNo.Text.Trim() + "&Date=" + txtDate.Text.Trim() + "&Pid=" + objParms.ProjectID + "&Did=" + objParms.DistId.Trim());
                        //                Page.ClientScript.RegisterStartupScript(
                        //this.GetType(), "OpenWindow", "window.open('" + url + "','_newtab');", true);
                        Clearitems();

                    }
                }
            }
            catch (Exception ex)
            {

                throw;
            }
         
         
        }

        public void Clearitems()
        {
           // txtRCNo.Text = "";
            txtDate.Text = "";
            txtPurpose.Text = "";
        }

        protected void ddlpn_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString()!="00" && ddlappno.SelectedValue.ToString()!="00" && ddlpn.SelectedValue.ToString()!="00")
            {
                Bindpurpose();
            }
        }
        public void Bindpurpose()
        {
            UsersBAL objbal = new UsersBAL();
            string pid = ddlProjectName.SelectedValue.ToString();
            string appid = ddlappno.SelectedValue.ToString();
            string pnid = ddlpn.SelectedValue.ToString();
            DataTable adt = objbal.GetPurpose(pid, appid, pnid);
            txtPurpose.Text = "";
            txtDate.Text = "";
            pnlform.Visible = true;
            if (adt.Rows.Count>0)
            {
                txtPurpose.Text = adt.Rows[0]["PurposeOfLand_Acquisition"].ToString();
                txtDate.Text= adt.Rows[0]["Date"].ToString();
              
              
            }
            else
            {
              
              
            }
        }
        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindAppids();
                ddlpn.Items.Clear();
                txtDate.Text = "";
                txtPurpose.Text = "";
                pnlform.Visible = false;
            }
        }
        public void BindPn()
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlappno.SelectedValue.ToString()!="00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL objbal = new UsersBAL();
                    DataTable dtDist = new DataTable();
                    dtDist = objbal.GetLAODD(hfuserid.Value, ddlappno.SelectedValue.ToString(), portalUser.District_ID);
                    ddlpn.Items.Clear();
                    if (dtDist.Rows.Count > 0)
                    {
                       
                        ddlpn.DataSource = dtDist;
                        ddlpn.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlpn.DataValueField = "PNID";
                        ddlpn.DataBind();
                     
                        
                    }
                    ddlpn.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                 
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        protected void ddlappno_SelectedIndexChanged(object sender, EventArgs e)
        {

            BindPn();
            txtDate.Text = "";
            txtPurpose.Text = "";
            pnlform.Visible = false;
        }

        protected void btnnext_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
            //if (ddlProjectName.SelectedValue.ToString() != "00" && ddlappno.SelectedValue.ToString() != "00" && ddlpn.SelectedValue.ToString() != "00")
            //{
            //    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            //    UsersBAL objbal = new UsersBAL();
            //    string pid = ddlProjectName.SelectedValue.ToString();
            //    string appid = ddlappno.SelectedValue.ToString();
            //    string pnid = ddlpn.SelectedValue.ToString();
            //    DataTable adt = objbal.GetPurpose(pid, appid, pnid);
            //    if (adt.Rows.Count>0)
            //    {
            //        string queryst = QStringEncDecrypt.Encrypt("idk=" + adt.Rows[0]["IDK"].ToString() + "&RCNO=" + "123" + "&Date=" + adt.Rows[0]["Date"].ToString() + "&Pid=" + ddlProjectName.SelectedValue.ToString() + "&Did=" + portalUser.District_ID.Trim());
            //        Response.Redirect("/APRR/Views/DDGenerationPNWise.aspx?" +queryst);

            //    }

            //}
        }
    }
}