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
    public partial class TreesStructsCorpsDetailsLAO : System.Web.UI.Page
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




                dtDist = objbal.GetProjectsTreesDetailsLAO(hfuserid.Value.Trim(), hfrole.Value.Trim());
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

                DataTable ads = objbal.GetRequisitionsTreesDetailsLAO(portalUser.UserID, ddlProjectName.SelectedValue.ToString());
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
            try
            {
                ddlPNID.Items.Clear();
                ddlappno.Items.Clear();
                ddlMandal.Items.Clear();
                ddlVillage.Items.Clear();
                BindAppids();
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlappno_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlPNID.Items.Clear();


                dtDist = objbal.GetPNIDTreesTreesDetailsLAO(ddlappno.SelectedValue.Trim());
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
            try
            {
                BindData();
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindData()
        {
            try
            {
                divdetails.Visible = false;

                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtTrees = new DataTable();
                dtTrees = objbal.GetPNwiseTreesDetailsLAO(ddlPNID.SelectedValue.Trim(), ddlDistrict.SelectedValue.ToString().Trim(),
                                                                ddlMandal.SelectedValue.ToString().Trim(), ddlVillage.SelectedValue.ToString().Trim(), ddlStatus.SelectedValue.Trim());
                gvTreeStructCorpDetails.DataSource = dtTrees;
                gvTreeStructCorpDetails.DataBind();

                if (dtTrees.Rows.Count > 0)
                {
                    divdetails.Visible = true;


                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnaccept_Click(object sender, EventArgs e)

        {
            try
            {
                Appendix1Dal appendix1 = new Appendix1Dal();


                #region " Table Type "

                DataTable dtAGData = new DataTable();

                dtAGData.Columns.Add("IDK");
                dtAGData.Columns.Add("DeptID");
                //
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
                                DropDownList ddlDept = row.FindControl("ddlDept") as DropDownList;
                                dtAGData.Rows.Add(hdnidk.Value.Trim(), ddlDept.SelectedValue.Trim());

                            }
                        }
                    }
                }
                #endregion

                appendix1.PNwiseType_RR_TRESS_FLOW = dtAGData;
                appendix1.CreatedBy = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();

                int result = objbal.SavePNwiseTreesDetailsLAO(appendix1);
                if (result > 0)
                {
                    BindData();
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to Deputy Inspector of Survey','success');", true);
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //        title: 'Saved!',
                    //        text: 'Details Forwarded to concerned Department',
                    //        icon: 'success'

                    //    }).then((value) => {
                    //        window.location ='/APRR/Views/TreesStructsCorpsDetailsLAO.aspx';
                    //    });", true);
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

        protected void gvTreeStructCorpDetails_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {

                    //Label lblLAO_Flag = e.Row.FindControl("lblLAO_Flag") as Label;
                    gvTreeStructCorpDetails.Columns[0].Visible = true;
                    if (ddlStatus.SelectedValue.Trim().ToUpper() == "Y")
                    {
                        //chkSelect.Visible = false;
                        gvTreeStructCorpDetails.Columns[0].Visible = false;
                    }
                    //Label lblDateofreceived = e.Row.FindControl("lblDateofreceived") as Label;
                    //DateTime dateR = Convert.ToDateTime(lblDateofreceived.Text);
                    //lblDateofreceived.Text = dateR.ToString("dd/MM/yyyy");

                    //Label lblDateofForward = e.Row.FindControl("lblDateofForward") as Label;
                    //DateTime dateF = Convert.ToDateTime(lblDateofForward.Text);
                    //lblDateofForward.Text = dateF.ToString("dd/MM/yyyy");

                    Label lblDeptID = e.Row.FindControl("lblDeptID") as Label;
                    if (!string.IsNullOrEmpty(lblDeptID.Text))
                    {
                        DropDownList ddlDept = e.Row.FindControl("ddlDept") as DropDownList;
                        ddlDept.ClearSelection();
                        ddlDept.Items.FindByValue(lblDeptID.Text.Trim()).Selected = true;
                    }
                    //lblDeptID

                }
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}