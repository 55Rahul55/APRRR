using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class LtrSIAExemption : System.Web.UI.Page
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
        public string GetIP()
        {
            string ipaddress = string.Empty; ;
            ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            if (ipaddress == "" || ipaddress == null)
                ipaddress = Request.ServerVariables["REMOTE_ADDR"];

            return ipaddress;
        }

        #region GridBinding

        protected void BindSIAReport(string ProjectID)
        {
            try
            {
                DataTable dtSIAReport = new DataTable();
                UsersBAL objBal = new UsersBAL();

                dtSIAReport = objBal.GetSIAGrid(ProjectID);
                if (dtSIAReport.Rows.Count > 0)
                {
                    string exem = dtSIAReport.Rows[0]["NonExemption_Flag"].ToString();
                    if (dtSIAReport.Rows[0]["Exemption_Flag"].ToString() == "Y" || dtSIAReport.Rows[0]["NonExemption_Flag"].ToString() == "Y")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','SIA Details Already Submitted','error');", true);
                        return;
                    }
                    else
                    {
                        divgrid.Visible = true;
                        Label1.Visible = false;
                        grdReport.DataSource = dtSIAReport;
                        grdReport.DataBind();
                    }
                 

                }
                else
                {
                    divgrid.Visible = false;
                    grdReport.DataSource = null;
                    grdReport.DataBind();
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
        }

      
        #endregion
        public void BindProjects(string did)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                UsersBAL objbal = new UsersBAL();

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
                ddlRequisitonNo.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd-MM-yyyy");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRSIALetter"] + ddlproj.SelectedValue + "\\" + ddlRequisitonNo.SelectedValue + "\\" + filetype + "\\";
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

        protected void btnsubmit_Click(object sender, EventArgs e)
        {

            try
            {

                //  ProjectId,UploadLetterForSIAExemption,Remarks,CreatedBy,CreatedDate,UpdatedBY,UpdatedDate,SystemIP
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                UsersBAL obj = new UsersBAL();
                SIAExemption_Params objparams = new SIAExemption_Params();
                objparams.ProjectId = ddlproj.SelectedValue;
                objparams.ApplicationNumber = ddlRequisitonNo.SelectedValue.ToString();
                objparams.UploadLetterForSIAExemption = savefile("", FileExeemption);
                objparams.Remarks = txtremarks.Text.Trim();
                objparams.SystemIP = GetIP();
                objparams.CreatedBy = portalUser.UserID.ToString();
                objparams.UpdatedBY = "";
                objparams.UpdatedDate = "";
                int result = obj.SaveSIAExemption(objparams);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                   // Response.Redirect("LtrSIAExemption.aspx");
                    ClearControls();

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
            ddlproj.Text = "";
            txtremarks.Text = "";
            ddlRequisitonNo.ClearSelection();
            divgrid.Visible = false;


        }

        protected void grdReport_RowDataBound(object sender, GridViewRowEventArgs e)
        {

        }

        protected void ddlproj_SelectedIndexChanged(object sender, EventArgs e)
        {

            BindRequesition(ddlproj.SelectedValue);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("LtrSIAExemption.aspx");
        }

        protected void ddlRequisitonNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindSIAReport(ddlRequisitonNo.SelectedValue);
        }
    }
}
