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
    public partial class SColReqRpt : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        string DistId = string.Empty;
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
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            DistId = portalUser.District_ID.ToString();
                        }
                        BindColRequestReport("");

                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void BindColRequestReport(string status)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.GetColRequestReport(DistId, status,portalUser.UserID);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdstatus.DataSource = ds.Tables[0];
                    grdstatus.DataBind();
                    // lbltotal.Text = ds.Tables[0].Rows[0]["Total_Requests"].ToString();
                    // lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                    //// lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                    // lblapproved.Text = ds.Tables[0].Rows[0]["Forwarded_TO_JC"].ToString();

                }
                if (ds.Tables[1].Rows.Count > 0)
                {
                    grdReqReport.DataSource = ds.Tables[1];
                    grdReqReport.DataBind();

                }
                else
                {
                    grdReqReport.DataSource = ds.Tables[1];
                    grdReqReport.DataBind();
                }
            }
            catch (Exception ex)
            {
            }


        }
        protected void grdReqReport_PreRender(object sender, EventArgs e)
        {
            if (grdReqReport.Rows.Count > 0)
            {
                grdReqReport.UseAccessibleHeader = true;
                grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }


        protected void grdReqReport_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            //if (e.Row.RowType == DataControlRowType.DataRow)
            //{
            //    HiddenField hdnregid = (HiddenField)e.Row.FindControl("hdnregid");
            //    if (hdnregid.Value != "")
            //    {
            //        HyperLink lnkupdate = (HyperLink)e.Row.FindControl("hlDocumentView");
            //        lnkupdate.NavigateUrl = "~/Views/AppendixDocuments.aspx?t=" + Encrypted.EncyptIt(hdnregid.Value);
            //    }
            //}
        }

        protected void lnktotal_Click(object sender, EventArgs e)
        {
            BindColRequestReport("");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            BindColRequestReport("1");
        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            BindColRequestReport("2");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            BindColRequestReport("3");
        }

        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    DataSet ds = rbal.GetRequestsByCOLid(tid);

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        hdnregid.Value = tid;
                        lblAgentname.Text = ds.Tables[0].Rows[0]["Agent_Dept_Name"].ToString();
                        lblprojectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                        lbldepttype.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                        lbldeptcatg.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                        lblcost.Text = ds.Tables[0].Rows[0]["EstimatedCostOfProject"].ToString();
                        lbldate.Text = ds.Tables[0].Rows[0]["Date"].ToString();
                        Session["ProjectID"] = tid;
                        if (ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString() != "")
                        {
                            hlagricombined.Visible = true;
                            hlagricombined.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString());
                        }
                        else
                        {
                            hlagricombined.Visible = false;
                        }
                        if (ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString() != "")
                        {
                            hlagridpr.Visible = true;
                            hlagridpr.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString());
                        }
                        else
                        {
                            hlagridpr.Visible = false;
                        }
                        if (ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString() != "")
                        {
                            hlnonagricombined.Visible = true;
                            hlnonagricombined.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString());
                        }
                        else
                        {
                            hlnonagricombined.Visible = false;
                        }
                        if (ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString() != "")
                        {
                            hlnonagridpr.Visible = true;
                            hlnonagridpr.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString());
                        }
                        else
                        {
                            hlnonagridpr.Visible = false;
                        }
                        //  ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["File_Path"].ToString());
                        // bytes = FileToByteArray(ds.Tables[0].Rows[0]["File_Path"].ToString());
                        //if (ds.Tables[0].Rows[0]["Status_Name"].ToString() == "Approved" || ds.Tables[0].Rows[0]["Status_Name"].ToString() == "Clarification Needed")
                        //{
                        //    btnaccept.Visible = false;
                        //    btnreject.Visible = false;
                        //}
                        //else
                        //{
                        //    btnaccept.Visible = true;
                        //    btnreject.Visible = true;
                        //}
                        pnlgrid.Visible = false;
                        pnlform.Visible = true;
                        if (ds.Tables[0].Rows[0]["status_ID"].ToString() == "2")
                        {
                            ddlforwardto.Enabled = true;
                            txtremarks.Enabled = true;
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                        }
                        else
                        {
                            txtremarks.Text = ds.Tables[0].Rows[0]["Status_Name"].ToString();
                            ddlforwardto.SelectedValue = ds.Tables[0].Rows[0]["COL_Forwarded"].ToString();
                            ddlforwardto.Enabled = false;
                            txtremarks.Enabled = false;
                            //Updatestatus(tid, "2", "");
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                        }



                        //txtremarks.Text = "";
                        //if (ds.Tables[0].Rows[0]["Status_ID"].ToString() == "6")
                        //{
                        //    pnljdremarks.Visible = true;
                        //    lbljdremarks.Text = ds.Tables[0].Rows[0]["JD_Remarks"].ToString();
                        //}
                        //else
                        //{
                        //    pnljdremarks.Visible = false;
                        //    rbal.UpdateApproverejectstatusSUP("2", tid, "", "");
                        //}

                    }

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
                string forward = ddlforwardto.SelectedValue.ToString();
                if (forward == "1")
                {
                    Updatestatus(hdnregid.Value, "3", txtremarks.Text, "1");
                }
                else if (forward == "2")
                {
                    Updatestatus(hdnregid.Value, "4", txtremarks.Text, "2");
                }
                else if (forward == "3")
                {
                    Updatestatus(hdnregid.Value, "5", txtremarks.Text, "3");

                }

            }
            catch (Exception ex)
            {

            }
        }
        public void Updatestatus(string regid, string status, string remarks, string fstatus)
        {

            string user = hfuserid.Value;
            bool res = rbal.UpdateCOLApproverejectstatus(status, regid, remarks, user, fstatus,"");
            if (res)
            {

                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to " + ddlforwardto.SelectedItem.Text + " Successfully','success');", true);
                //sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                BindColRequestReport("");
                pnlgrid.Visible = true;
                pnlform.Visible = false;


            }
        }
        protected void lnkback_Click(object sender, EventArgs e)
        {
            pnlgrid.Visible = true;
            pnlform.Visible = false;
            BindColRequestReport("");
        }

        protected void grdstatus_PreRender(object sender, EventArgs e)
        {
            if (grdstatus.Rows.Count > 0)
            {
                grdstatus.UseAccessibleHeader = true;
                grdstatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdstatus.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void grdstatus_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Total")
                {
                    BindColRequestReport("");
                }
                else if (e.CommandName == "Opened")
                {
                    BindColRequestReport("2");
                }
                else if (e.CommandName == "ForwardedtoJC")
                {
                    BindColRequestReport("3");
                }
                else if (e.CommandName == "ForwardedtoSplCollector")
                {
                    BindColRequestReport("4");
                }
                else if (e.CommandName == "ForwardedtoDRO")
                {
                    BindColRequestReport("5");
                }
                else if (e.CommandName == "ReturnedfromJC")
                {
                    BindColRequestReport("6");
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}