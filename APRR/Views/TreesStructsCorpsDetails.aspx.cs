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
    public partial class TreesStructsCorpsDetails : System.Web.UI.Page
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
                     
                        BindProjects();
                        BindDistricts();
                        string DistID = "";
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();

                            DistID = portalUser.District_ID;
                        }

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




                dtDist = objbal.GetProjectsLAO(hfuserid.Value.Trim(), hfrole.Value.Trim());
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

                DataTable ads = objbal.GetRequisitionsDTAHEDIT(portalUser.UserID, ddlProjectName.SelectedValue.ToString());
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

        public void BindPNID(string PNID)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlPNID.Items.Clear();

                //dtDist = objbal.GetProjects(ProjectID); //
                //dtDist = objbal.GetPNIDAG(ddlDistrict.SelectedValue.Trim(), ddlProjectName.SelectedValue.Trim(), hfappid.Value.Trim(), hfrole.Value.Trim());
                //if (dtDist.Rows.Count > 0)
                //{
                //    ddlPNID.DataSource = dtDist;
                //    ddlPNID.DataTextField = "PN_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                //    ddlPNID.DataValueField = "PN_ID";
                //    ddlPNID.DataBind();
                //}
                ddlPNID.Items.Insert(0, new ListItem("Select", ""));
                ddlPNID.Items.Insert(1, new ListItem(PNID, PNID));
                ddlPNID.Items.FindByValue(PNID).Selected = true;
                ddlPNID.Enabled = false;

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


                dtDist = objbal.GetPNIDTrees(ddlappno.SelectedValue.Trim());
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
                dtTrees = objbal.GetPNwiseTreesDetails(ddlPNID.SelectedValue.Trim(), ddlDistrict.SelectedValue.ToString().Trim(),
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
                appendix1.LandType = rbtnlstAGNonAG.SelectedItem.Value.Trim();
                appendix1.ProjectID = ddlProjectName.SelectedValue;
                appendix1.ReqID = ddlappno.SelectedValue.Trim();
                appendix1.PNID = ddlPNID.SelectedValue.Trim();
                appendix1.DistrictID = ddlDistrict.SelectedValue.Trim();
                appendix1.MandalID = ddlMandal.SelectedValue.Trim();
                appendix1.VillageID = ddlVillage.SelectedValue.Trim();


                #region " Table Type "

                DataTable dtAGData = new DataTable();

                dtAGData.Columns.AddRange(new DataColumn[12] {
                            new DataColumn("Rowid"), new DataColumn("NameOfFarmer"), new DataColumn("AadharNo"),new DataColumn("RSR_SurveyNo"),new DataColumn("Extent"),
                            new DataColumn("Catagery"),new DataColumn("Type_of_Catagery"),new DataColumn("Catagery_Cnt"),new DataColumn("Received_Date"),
                            new DataColumn("Forword_Date"),new DataColumn("Status"), new DataColumn("Remarks")
                        });
                if (gvTreeStructCorpDetails.Rows.Count > 0)
                {
                    foreach (GridViewRow row in gvTreeStructCorpDetails.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            CheckBox chkSelect = row.Cells[0].FindControl("chkSelect") as CheckBox;
                            if (chkSelect.Checked == true)
                            {
                                Label lblUnique_Rowid = row.FindControl("lblUnique_Rowid") as Label;
                                Label lblTableName = row.FindControl("lblTableName") as Label;
                                Label lblNameOfPattadhar = row.FindControl("lblNameOfPattadhar") as Label;
                                Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                                Label lblRSR_SubDivision = row.FindControl("lblRSR_SubDivision") as Label;
                                Label lblExtent = row.FindControl("lblExtent") as Label;
                                Label lblStructures = row.FindControl("lblStructures") as Label;
                                Label lblType_of_Structure = row.FindControl("lblType_of_Structure") as Label;
                                TextBox txtTreesCount = row.FindControl("txtTreesCount") as TextBox;
                                Label lblDateofreceived = row.FindControl("lblDateofreceived") as Label;
                                Label lblDateofForward = row.FindControl("lblDateofForward") as Label;
                                Label lblStatus = row.FindControl("lblStatus") as Label;
                                TextBox txtRemarks = row.FindControl("txtRemarks") as TextBox;

                                //dtAGData.Rows.Add(lblUnique_Rowid.Text.Trim(), lblNameOfPattadhar.Text.Trim(), lblAadharNo.Text.Trim(), lblRSR_SubDivision.Text.Trim(),
                                //lblExtent.Text.Trim(), lblStructures.Text.Trim(), lblType_of_Structure.Text.Trim(), txtTreesCount.Text.Trim(), 
                                //lblDateofreceived.Text.Trim(),lblDateofForward.Text.Trim(), lblStatus.Text, txtRemarks.Text
                                //);
                                string Date = "2023-08-22";

                                dtAGData.Rows.Add(lblUnique_Rowid.Text.Trim(), lblNameOfPattadhar.Text.Trim(), lblAadharNo.Text.Trim(), lblRSR_SubDivision.Text.Trim(),
                                    lblExtent.Text.Trim(), lblStructures.Text.Trim(), lblType_of_Structure.Text.Trim(), txtTreesCount.Text.Trim(),
                                    Date.Trim(), Date.Trim(), lblStatus.Text, txtRemarks.Text
                                    );

                            }
                        }
                    }
                }
                #endregion

                appendix1.PNwiseType_RR_TRESS_FLOW = dtAGData;
                appendix1.CreatedBy = hfuserid.Value.Trim();

                Appendix1Bal objbal = new Appendix1Bal();

                int result = objbal.SavePNwiseTreesDetails(appendix1);
                if (result > 0)
                {

                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to Deputy Inspector of Survey');", true);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Saved!',
                            text: 'Details Forwarded to Deputy Inspector of Survey Successfully',
                            icon: 'success'
            
                        }).then((value) => {
                            window.location ='/APRR/Views/TreesStructsCorpsDetails.aspx';
                        });", true);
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

                }
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}