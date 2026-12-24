using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace APRR.Views
{
    public partial class ViewsesSurveyDataWOMP : System.Web.UI.Page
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
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                    if (portalUser != null)
                    {
                      
                    }
                    BindSESSurveyReportDataforPS(portalUser.UserID.ToString());

                }
            }
        }

        protected void grdReqReport_PreRender1(object sender, EventArgs e)
        {
            if (grdReqReport1.Rows.Count > 0)
            {
                grdReqReport1.UseAccessibleHeader = true;
                grdReqReport1.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdReqReport1.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }


        protected void grdReqReport_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Submitview")
                {


                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    //string RowId = row.Cells[1].Text;
                    //string HHId = row.Cells[2].Text;
                    //Response.Redirect("~/Views/SeS/SesHHDetailsView.aspx?" + QStringEncDecrypt.Encrypt("ID=" + tid + "&RowId=" + RowId));
                    Response.Redirect("~/Views/SeS/SesHHDetailsView.aspx?" + QStringEncDecrypt.Encrypt("RowId=" + tid));


                 //   DataSet ds = rbal.GetRequestsByCOLid(tid);


                }

                if (e.CommandName == "FamilyTag")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();

                    Response.Redirect("~/Views/SeS/Ses_Familytagging.aspx?" + QStringEncDecrypt.Encrypt("HHSID=" + tid));


                }
                if (e.CommandName == "pdfpafupdate")
                {


                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();

                    Response.Redirect("~/Views/Sesv2/HHSfamilyConformation.aspx?" + QStringEncDecrypt.Encrypt("HHSID=" + tid));


                }
            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }


        protected void BindSESSurveyReportDataforPS(string UserID)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                DataSet ds = new DataSet();
                UsersBAL objBal = new UsersBAL();

                ds = objBal.BindSESSurveyReportDataforPS(UserID);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    grdReqReport1.DataSource = ds.Tables[0];
                    grdReqReport1.DataBind();

                }
                else
                {
                    grdReqReport1.DataSource = ds.Tables[0];
                    grdReqReport1.DataBind();
                    //grdReqReport.UseAccessibleHeader = true;
                    //grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                    //grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
                }


             
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }


        }
    }
}