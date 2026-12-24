using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BAL;
using DAL;

namespace APRR.Views
{
    public partial class History : System.Web.UI.Page
    {
        UsersBAL objBAL = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["PortalUser"] == null)
            {

                //string DeptLogin = System.Configuration.ConfigurationManager.AppSettings["DeptLogin"];
                //Response.Redirect(DeptLogin);
                Response.Redirect("/APRR/Views/Login.aspx");
            }
            else
            {

            }
            if (!IsPostBack)
            {

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string userID = portalUser.UserID;
                
            }
            divGrid.Visible = false;
        }


        protected void btnGetDetails_Click(object sender, EventArgs e)
        {
            btnexport.Visible = true;
            //btnpdf.Visible = true;
            BindGrd();
        }

        public void BindGrd()
        {
            string FromDateSplit = txtFromDate.Text.Trim();
            string ToDateSplit = txttoDate.Text.Trim();
            string[] FromDate = FromDateSplit.Split('/');
            string FromDateFormat = FromDate[2] + "-" + FromDate[1] + "-" + FromDate[0];
            string[] ToDate = ToDateSplit.Split('/');
            string ToDateFormat = ToDate[2] + "-" + ToDate[1] + "-" + ToDate[0];

            DataTable dt = new DataTable();
            dt = objBAL.Get_HistoryReport(FromDateFormat, ToDateFormat);
            if (dt.Rows.Count > 0)
            {
                gridDetails.DataSource = dt;
                gridDetails.DataBind();
                gridDetails.UseAccessibleHeader = true;
                gridDetails.HeaderRow.TableSection = TableRowSection.TableHeader;
                divGrid.Visible = true;
                btnexport.Visible = true;
            }
            else
            {
                btnexport.Visible = false;
                gridDetails.DataSource = dt;
                gridDetails.DataBind();
                gridDetails.UseAccessibleHeader = true;
                divGrid.Visible = true;
                gridDetails.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

        protected void gridDetails_PreRender(object sender, EventArgs e)
        {
            if (gridDetails.Rows.Count > 0)
            {
                gridDetails.UseAccessibleHeader = true;
                gridDetails.HeaderRow.TableSection = TableRowSection.TableHeader;
                gridDetails.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void gridDetails_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "btnview")
            {
                string Photodata = e.CommandArgument.ToString();
                // string url = "/HNDM/Views/ADTempLoomDocument.aspx?" + QStringEncDecrypt.Encrypt(Photodata.ToString().Trim());
                Response.Clear();
                Response.ContentType = "application/vnd.android.package-archive";
                Response.AddHeader("Content-Disposition", "attachment; filename=History Report.pdf");
                Response.TransmitFile(Photodata);
                Response.End();
            }
        }

        protected void btnexport_Click(object sender, ImageClickEventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.ClearContent();
            Response.ClearHeaders();
            Response.Charset = "";
            string FileName = " History Report" + ".xls";

            StringWriter strwritter = new StringWriter();
            HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.ContentType = "application/vnd.ms-excel";
            Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);
            gridDetails.GridLines = GridLines.Both;
            gridDetails.HeaderStyle.Font.Bold = true;
            //  GrdDistReport.RowStyle.VerticalAlign =;
            gridDetails.RenderControl(htmltextwrtter);
            Response.Write(strwritter.ToString());
            Response.End();
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            //base.VerifyRenderingInServerForm(control);
        }





    }
}