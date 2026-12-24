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
    public partial class BrownDataEntry : System.Web.UI.Page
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


                        //divDetails.Visible = false;
                        divSPCol.Visible = false;
                        divLAO.Visible = false;


                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        hfSignEnable.Value = ConfigurationManager.AppSettings["SignEnable"].ToString();
                        string ProjectID = "", DistID = "";
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            DistID = portalUser.District_ID;
                        }
                       // BindProjects();



                        //BindAppendix1ADetails(ProjectID);
                    }



                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        #region " PN "

        protected void btnPN_Click(object sender, EventArgs e)
        {
            try
            {
                divPN.Visible = true;
                divDD.Visible = false;
                divAward.Visible = false;

                btnPN.Style["background-color"] = "#043860";
                btnDD.Style["background-color"] = "#216599";
                btnAward.Style["background-color"] = "#216599";

                divSIA.Visible = false;
                //divSIANot.Visible = false;
                rdsia.ClearSelection();

            }
            catch (Exception)
            {

                throw;
            }
        }
        #endregion


        #region " DD "
        protected void btnDD_Click(object sender, EventArgs e)
        {
            try
            {
                divPN.Visible = false;
                divDD.Visible = true;
                divAward.Visible = false;

                btnPN.Style["background-color"] = "#216599";
                btnDD.Style["background-color"] = "#043860";
                btnAward.Style["background-color"] = "#216599";

                //BindDocType();

            }
            catch (Exception)
            {

                throw;
            }
        }

        //public void BindDocType()
        //{
        //    try
        //    {
        //        Appendix1Bal objbal = new Appendix1Bal();

        //        DataTable dtDist = new DataTable();
        //        ddlSelecrDocName.Items.Clear();
        //        dtDist = objbal.GetDocTypeAG();
        //        if (dtDist.Rows.Count > 0)
        //        {
        //            ddlSelecrDocName.DataSource = dtDist;
        //            ddlSelecrDocName.DataTextField = "Patta_Type"; //id Patta_Type
        //            ddlSelecrDocName.DataValueField = "id";
        //            ddlSelecrDocName.DataBind();
        //        }
        //        //ddlSelecrDocName.Items.Insert(0, new ListItem("Select", ""));


        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        //protected void btnUpload_Click(object sender, EventArgs e)
        //{
        //    try
        //    {


        //        if (ViewState["Docs"] == null)
        //        {
        //            DataTable dt1 = new DataTable();
        //            dt1.Columns.AddRange(new DataColumn[5] { new DataColumn("DocID"), new DataColumn("DocName"), new DataColumn("DocPath")
        //                                                    , new DataColumn("DocNo"), new DataColumn("DocDate")});

        //            ViewState["Docs"] = dt1;
        //        }

        //        DataTable dtspace = new DataTable();
        //        DataTable dt = (DataTable)ViewState["Docs"];
        //        if (dt != null && dt.Rows.Count > 0)
        //        {
        //            bool itemExists = false;
        //            if (dt != null && dt.Rows.Count > 0)
        //            {
        //                for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
        //                {
        //                    if (dt.Rows[intdex]["DocID"].ToString().Trim().ToUpper() == ddlSelecrDocName.SelectedValue.Trim().ToUpper())
        //                    {
        //                        itemExists = true;
        //                        break;
        //                    }
        //                }
        //            }

        //            if (itemExists)
        //            {
        //                string script = "alert('Document Already Uploaded');";
        //                ScriptManager.RegisterStartupScript(this, this.GetType(), "ServerControlScript", script, true);
        //            }
        //            else
        //            {
        //                string docpath = "";
        //                if (flDoc.HasFile)
        //                {
        //                    docpath = savefile("DD\\Docs\\1A\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
        //                }

        //                dt.Rows.Add(ddlSelecrDocName.SelectedValue, ddlSelecrDocName.SelectedItem.Text, docpath, txtDocNo.Text, txtDocDate.Text);
        //                ViewState["Docs"] = dt;
        //                gvDocs.DataSource = dt;
        //                gvDocs.DataBind();
        //            }
        //        }
        //        else
        //        {
        //            string docpath = "";
        //            if (flDoc.HasFile)
        //            {
        //                docpath = savefile("DD\\Docs\\1A\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
        //            }

        //            dt.Rows.Add(ddlSelecrDocName.SelectedValue, ddlSelecrDocName.SelectedItem.Text, docpath, txtDocNo.Text, txtDocDate.Text);
        //            ViewState["Docs"] = dt;
        //            BindDocsGridView();
        //        }

        //        ddlSelecrDocName.ClearSelection();
        //        txtDocNo.Text = ""; txtDocDate.Text = "";

        //    }
        //    catch (Exception ex)
        //    {
        //    }
        //}

        //public void BindDocsGridView()
        //{
        //    try
        //    {

        //        DataTable dtBG = (DataTable)ViewState["Docs"];
        //        //if (dtBG != null && dtBG.Rows.Count > 0)
        //        //{
        //        gvDocs.DataSource = dtBG;
        //        gvDocs.DataBind();
        //        //}

        //    }
        //    catch (Exception ex)
        //    {

        //    }
        //}

        //protected void DeleteDocDetails(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        DataTable dt = ViewState["Docs"] as DataTable;
        //        LinkButton lnk = (LinkButton)sender;
        //        GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
        //        int index = gvr.RowIndex;
        //        dt.Rows.RemoveAt(index);
        //        ViewState["Docs"] = dt;
        //        BindDocsGridView();
        //    }
        //    catch (Exception ex)
        //    {

        //    }
        //}

        //protected void gvDocs_RowDataBound(object sender, GridViewRowEventArgs e)
        //{
        //    try
        //    {
        //        if (e.Row.RowType == DataControlRowType.DataRow)
        //        {
        //            Label lblDocPath = e.Row.FindControl("lblDocPath") as Label;

        //            HyperLink hlAppendix1DocView = e.Row.FindControl("hlAppendix1DocView") as HyperLink;

        //            string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblDocPath.Text.ToString().Trim());
        //            hlAppendix1DocView.NavigateUrl = url;


        //        }


        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        #endregion

        #region " Award "
        protected void btnAward_Click(object sender, EventArgs e)
        {
            try
            {
                divPN.Visible = false;
                divDD.Visible = false;
                divAward.Visible = true;

                btnPN.Style["background-color"] = "#216599";
                btnDD.Style["background-color"] = "#216599";
                btnAward.Style["background-color"] = "#043860";
            }
            catch (Exception)
            {

                throw;
            }
        }
        #endregion

        protected void btnAPTSPCol_Click(object sender, EventArgs e)
        {
            try
            {
                divSPCol.Visible = true;
                divLAO.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnAPTLAO_Click(object sender, EventArgs e)
        {
            try
            {
                divSPCol.Visible = false;
                divLAO.Visible = true;
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}