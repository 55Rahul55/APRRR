using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class testLAtoBeProcess : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

            }
        }

        protected void grdlatobeprocessed_PreRender(object sender, EventArgs e)
        {
            if (grdlatobeprocessed.Rows.Count > 0)
            {
                grdlatobeprocessed.UseAccessibleHeader = true;
                grdlatobeprocessed.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdlatobeprocessed.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void btngetdetails_Click(object sender, EventArgs e)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtgriddata = new DataTable();
            grdlatobeprocessed.DataSource = null;
            grdlatobeprocessed.DataBind();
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
                    dtgriddata = objbal.BindLATobeprocessed(ddlprojectname.SelectedValue.Trim());
                    if (dtgriddata.Rows.Count > 0)
                    {
                        grdlatobeprocessed.DataSource = dtgriddata;
                        grdlatobeprocessed.DataBind();
                        grdlatobeprocessed.UseAccessibleHeader = true;
                        grdlatobeprocessed.HeaderRow.TableSection = TableRowSection.TableHeader;
                        grdlatobeprocessed.FooterRow.TableSection = TableRowSection.TableFooter;
                    }


                }


            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void grdlatobeprocessed_DataBound(object sender, EventArgs e)
        {
            for (int i= grdlatobeprocessed.Rows.Count-1;i>0;i--)
            {
                GridViewRow row = grdlatobeprocessed.Rows[i];
                GridViewRow previousRow = grdlatobeprocessed.Rows[i - 1];
                for(int j=0;j<row.Cells.Count;j++)
                {
                    if(row.Cells[j].Text==previousRow.Cells[j].Text)
                    {
                        if(previousRow.Cells[j].RowSpan==0)
                        {
                           if(row.Cells[j].RowSpan==0)
                            {
                                previousRow.Cells[j].RowSpan += 2;
                            }
                           else
                            {
                                previousRow.Cells[j].RowSpan=row.Cells[j].RowSpan + 1;
                            }
                            row.Cells[j].Visible = false;
                        }
                    }
                }
            }
        }


        decimal Pre_PN = 0;
        decimal PN = 0;
        decimal DD = 0;
        decimal Award = 0;
        decimal Total = 0;
        protected void grdlatobeprocessed_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {

                

                if (e.Row.RowType == DataControlRowType.DataRow)
                {

                    


                    Pre_PN += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Pre_PN"));
                    PN += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "PN"));
                    DD += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "DD"));
                    Award += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Award"));
                    Total += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Total_Extent"));


                    for (int i = grdlatobeprocessed.Rows.Count - 1; i > 0; i--)
                    {
                        GridViewRow row = grdlatobeprocessed.Rows[i];
                        GridViewRow previousRow = grdlatobeprocessed.Rows[i - 1];
                        for (int j = 0; j < row.Cells.Count; j++)
                        {
                            if (row.Cells[j].Text == previousRow.Cells[j].Text)
                            {
                                if (previousRow.Cells[j].RowSpan == 0)
                                {
                                    if (row.Cells[j].RowSpan == 0)
                                    {
                                        previousRow.Cells[j].RowSpan += 2;
                                    }
                                    else
                                    {
                                        previousRow.Cells[j].RowSpan = row.Cells[j].RowSpan + 1;
                                    }
                                    row.Cells[j].Visible = false;
                                }
                            }
                        }
                    }
                }
                if (e.Row.RowType == DataControlRowType.Footer)
                {
                    Label prepn = (Label)e.Row.FindControl("lblprepn1");
                    Label pn = (Label)e.Row.FindControl("lblpn1");
                    Label dd = (Label)e.Row.FindControl("lbldd1");
                    Label award = (Label)e.Row.FindControl("lblaward1");
                    Label Total1 = (Label)e.Row.FindControl("lbltotal");

                    prepn.Text = Pre_PN.ToString();
                    pn.Text = PN.ToString();
                    dd.Text = DD.ToString();
                    award.Text = Award.ToString();
                    Total1.Text = Total.ToString();
                }
            }
            catch (Exception Ex)
            {
                throw Ex;
            }
        }
    }
}