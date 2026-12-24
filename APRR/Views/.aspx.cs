using BAL;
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
    public partial class BrownDataEntryAward_V2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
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
                    BindDistrictsForLandDetailsSection();
                }
            }
        }
        public void BindDistrictsForLandDetailsSection()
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
                throw ex;
            }
        }
        public void BindMandalForLandDetailsSection()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                ddlMandal.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandal.DataSource = dtMandal;
                    ddlMandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandal.DataValueField = "MandalID";
                    ddlMandal.DataBind();
                }
                ddlMandal.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void BindVillagesForLandDetailsSection()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim());
                ddlVillage.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillage.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillage.DataTextField = "VillageName";
                    ddlVillage.DataValueField = "VillageID";
                    ddlVillage.DataBind();
                }
                ddlVillage.Items.Insert(0, new ListItem("Select", ""));
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindMandalForLandDetailsSection();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindVillagesForLandDetailsSection();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                if (flUpload.HasFile && !string.IsNullOrEmpty(ddlDistrict.SelectedValue) && !string.IsNullOrEmpty(ddlMandal.SelectedValue) && !string.IsNullOrEmpty(ddlVillage.SelectedValue))
                {
                    string fileDbPath = string.Empty;

                  
                  
                    string serverpath = "E:\\APRRPackagesDocs\\";
                    if (Directory.Exists(serverpath))
                    {

                    
                        fileDbPath = serverpath + "/AHK_" + flUpload.FileName.ToString();
                        flUpload.SaveAs(fileDbPath);
                    }
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", "alert('Data Saved Successfully')", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "Message", "alert('Please Validate All The Fields')", true);
                }
            }
            catch(Exception ex)
            {
                throw ex;
            }
        }
    }
}