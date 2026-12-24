using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views.SesV2
{
    public partial class HabitationWiseReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Get_Habitation_Wise_Details();
                
            }

        }
        
        public void Get_Habitation_Wise_Details()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dt = objbal.Get_Habitation_Wise_Details();
                grdhabitationreport.DataSource = dt;
                grdhabitationreport.DataBind();
                DateTime currentdate = DateTime.Now;
                string formatdate = currentdate.ToString("dd.MM.yyyy hh:mm tt");
                datelbl.Text = formatdate;

            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void grdhabitationreport_PreRender(object sender, EventArgs e)
        {
            if (grdhabitationreport.Rows.Count > 0)
            {
                grdhabitationreport.UseAccessibleHeader = true;
                grdhabitationreport.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdhabitationreport.FooterRow.TableSection = TableRowSection.TableFooter;

            }
        }
        public override void VerifyRenderingInServerForm(Control control)
        {
          
        }
        decimal familytotal = 0,familymemtotal=0,hhsidfamicompletetotal=0,surveycompletetotal;
        protected void grdhabitationreport_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                familytotal += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Total_HHSID"));
                familymemtotal += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Total_Family_Members"));
                hhsidfamicompletetotal += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "All_Family_Members_Completed_HHSID_Cnt"));
                surveycompletetotal += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Ses_Survey_Completed_Members"));

            }
            if(e.Row.RowType == DataControlRowType.Footer)
            {
                Label lbltotal = (Label)e.Row.FindControl("lblfamilycnttotal");
                lbltotal.Text = familytotal.ToString();
                Label lblfammemtotal = (Label)e.Row.FindControl("lblfamilymemcnttotal");
                lblfammemtotal.Text = familymemtotal.ToString();
                Label lblhhsidfamilytotal = (Label)e.Row.FindControl("lblfamilycnthhscomptotal");
                lblhhsidfamilytotal.Text = hhsidfamicompletetotal.ToString();
                Label lblsurveycompletetotal = (Label)e.Row.FindControl("lblfamilymemcnthhscomptotal");
                lblsurveycompletetotal.Text = surveycompletetotal.ToString();
            }
        }
       

        //protected void btnexport_Click(object sender, EventArgs e)
        //{
        //    Response.Clear();
        //    Response.Buffer = true;
        //    string FileName = DateTime.Now + ".xls";
        //    Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);
        //    Response.Charset = "";
        //    Response.ContentType = "application/vnd.ms-excel";
        //    StringWriter strwritter = new StringWriter();
        //    HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
        //    grdhabitationreport.HeaderRow.BackColor = Color.White;
        //    foreach (TableCell cell in grdhabitationreport.HeaderRow.Cells)
        //    {
        //        if (!string.IsNullOrEmpty(cell.Text))
        //        {
        //            cell.BackColor = Color.Green;
        //        }
        //    }    
        //    grdhabitationreport.RenderControl(htmltextwrtter);
        //    Response.Write(strwritter.ToString());
        //    Response.End();
        //}
    }
}