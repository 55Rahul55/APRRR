using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class AgriLandStatus : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["LoginUserName"] == null)
            {
                Response.Redirect("/APRR/Views/Login.aspx");
            }
            else
            {
                if (!IsPostBack)
                {

                }
            }
        }
        protected void btngetdetails_Click(object sender, EventArgs e)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtgriddata = new DataTable();
            grdagrilandstatus.DataSource = null;
            grdagrilandstatus.DataBind();
            divlatobeprocessed.Visible = true;
            try
            {
                if (ddlprojectname.SelectedValue == "00" || ddlprojectname.SelectedValue == null)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Select Project Name','Error');", true);
                    return;
                }
                else
                {
                    dtgriddata = objbal.BindAgrilandstatus(ddlprojectname.SelectedValue.Trim());
                    if (dtgriddata.Rows.Count > 0)
                    {
                        grdagrilandstatus.DataSource = dtgriddata;
                        grdagrilandstatus.DataBind();
                        grdagrilandstatus.UseAccessibleHeader = true;
                        grdagrilandstatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                    }
                    else
                    {
                        DataTable dt = new DataTable();
                        grdagrilandstatus.DataSource = dt;
                        grdagrilandstatus.DataBind();
                        grdagrilandstatus.UseAccessibleHeader = true;
                        grdagrilandstatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        protected void btnexcel_Click(object sender, ImageClickEventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.ClearContent();
            Response.ClearHeaders();
            Response.Charset = "";
            string FileName = "AgriLandStatus" + ".xls";
            StringWriter strwritter = new StringWriter();
            HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.ContentType = "application/vnd.ms-excel";
            Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);
            grdagrilandstatus.GridLines = GridLines.Both;
            grdagrilandstatus.HeaderStyle.Font.Bold = true;
            grdagrilandstatus.RenderControl(htmltextwrtter);
            Response.Write(strwritter.ToString());
            Response.End();
        }
        public override void VerifyRenderingInServerForm(Control control)
        {
            //base.VerifyRenderingInServerForm(control);
        }
        protected void grdagrilandstatus_PreRender(object sender, EventArgs e)
        {
            if (grdagrilandstatus.Rows.Count > 0)
            {
                grdagrilandstatus.UseAccessibleHeader = true;
                grdagrilandstatus.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdagrilandstatus.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }
    }
}