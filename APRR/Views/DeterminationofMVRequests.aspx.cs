using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class DeterminationofMVRequests : System.Web.UI.Page
    {
        Appendix1Bal rbal = new Appendix1Bal();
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
                        string ProjectID = "", DistID = "";
                        if (portalUser != null)
                        {
                            Session.Remove("Apptype");
                            Session.Remove("AppNo");
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.UserID.ToString();
                            DistID = portalUser.District_ID;
                            BindRequests(ProjectID);

                        }
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
            

        }

        private void BindRequests(string ProjectID)
        {
            try
            {
                DataTable dtMV = new DataTable();
                dtMV = rbal.GetDMVRequests(ProjectID);
                if (dtMV.Rows.Count > 0)
                {
                    gvMVRequests.DataSource = dtMV;
                    gvMVRequests.DataBind();
                    //Session["Mobileno"] = ds.Tables[0].Rows[0]["Mobile"].ToString();
                }
                else
                {
                    gvMVRequests.DataSource = dtMV;
                    gvMVRequests.DataBind();
                    gvMVRequests.UseAccessibleHeader = true;
                    gvMVRequests.HeaderRow.TableSection = TableRowSection.TableHeader;

                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void gvMVRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    
                    Session["AppNo"] = tid;
                    Session["Apptype"] = "O";
                    Response.Redirect("/APRR/Views/Appendix1.aspx?" + QStringEncDecrypt.Encrypt("apendix = " + tid));
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void gvMVRequests_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnStatus");
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    Button btnDelete = (Button)e.Row.FindControl("btnDelete");
                    btnDelete.Enabled = true;
                    if (Recivedstatus.Value == "N")
                    {
                        lblstatus.Text = "Not Submitted";

                    }

                    if (Recivedstatus.Value == "Y")
                    {
                        //LinkButton lnkupdate = (LinkButton)e.Row.FindControl("lnkupdate");


                        //Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                        lblstatus.Text = "Submitted";
                        btnDelete.Enabled = false;
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
            
        }

        protected void gvMVRequests_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvMVRequests.Rows.Count > 0)
                {
                    gvMVRequests.UseAccessibleHeader = true;
                    gvMVRequests.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvMVRequests.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }
            
        }

        protected void lnkupdate_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as LinkButton).NamingContainer as GridViewRow;
                Label lblProjectID = (Label)item.FindControl("lblProjectID");
                Label lblRequisitionNo = (Label)item.FindControl("lblRequisitionNo");
                Label lblPIN = (Label)item.FindControl("lblPIN");
                Label lblDD_Id = (Label)item.FindControl("lblDD_Id");
                Label lblDeterminationOfMarketValueBy = (Label)item.FindControl("lblDeterminationOfMarketValueBy");
                Label lblLand_Parcel_SurveyNo = (Label)item.FindControl("lblLand_Parcel_SurveyNo");
                Label lblLandType = (Label)item.FindControl("lblLandType");
                //

                string values = lblProjectID.Text+"|"+ lblRequisitionNo.Text+"|"+lblPIN.Text+"|"+lblDD_Id.Text+"|"+ lblDeterminationOfMarketValueBy.Text+"|"+
                    lblLand_Parcel_SurveyNo.Text+"|"+ lblLandType.Text+"|"+"grid";
                Session["PageFrom"] = "grid";

                Response.Redirect("/APRR/Views/DeterminationofMV.aspx?" + QStringEncDecrypt.Encrypt(values));


            }

            catch (Exception)
            {

                throw;
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as Button).NamingContainer as GridViewRow;
                Label lblProjectID = (Label)item.FindControl("lblProjectID");
                Label lblRequisitionNo = (Label)item.FindControl("lblRequisitionNo");
                Label lblPIN = (Label)item.FindControl("lblPIN");
                Label lblDD_Id = (Label)item.FindControl("lblDD_Id");
                Label lblDeterminationOfMarketValueBy = (Label)item.FindControl("lblDeterminationOfMarketValueBy");
                Label lblLand_Parcel_SurveyNo = (Label)item.FindControl("lblLand_Parcel_SurveyNo");
                Label lblAward_No = (Label)item.FindControl("lblAward_No");

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string ProjectID = "", DistID = "";
                if (portalUser != null)
                {
                    DistID = portalUser.District_ID;

                    int result = rbal.DeleteDeterminationofMV(DistID, lblProjectID.Text.Trim(), lblRequisitionNo.Text.Trim(), lblPIN.Text.Trim(),
                        lblDD_Id.Text.Trim(), lblLand_Parcel_SurveyNo.Text.Trim(), lblAward_No.Text.Trim(), hfuserid.Value.Trim());

                    if (result>0)
                    {
                        BindRequests(hfuserid.Value.Trim());
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Deleted Successfully','success');", true);
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            try
            {
                Session["PageFrom"] = "new";
                Response.Redirect("/APRR/Views/DeterminationofMV.aspx");
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}