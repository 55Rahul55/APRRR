using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class SampleHeader : System.Web.UI.Page
    {
        string ProjectId = "CRR00024";
        protected void Page_Load(object sender, EventArgs e)
        {
            //Bind_TahsildarDetails(ProjectId);
        }  


        //protected void Bind_TahsildarDetails(string ProjectID)
        //{
        //    try
        //    {
        //        DataTable dtRes = new DataTable();
        //        UsersBAL objBal = new UsersBAL();
        //        dtRes = objBal.GetTahsildarDetails(ProjectID);
        //        if (dtRes.Rows.Count > 0)
        //        {

        //            GridNew.DataSource = dtRes;
        //            GridNew.DataBind();

                   
        //        }
        //        else
        //        {

        //            GridNew.DataSource = dtRes;
        //            GridNew.DataBind();

                  

        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //    }


        //}

        protected void GridNew_RowCreated(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header) // If header created
            {
                GridView Projectgrid = (GridView)sender;
                GridViewRow row = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);
                // Creating a Row
                GridViewRow HeaderRow = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
                e.Row.Cells[0].Visible = false;
                e.Row.Cells[1].Visible = false;
                e.Row.Cells[2].Visible = false;

                TableCell HeaderCell = new TableCell();
                HeaderCell.Text = "S.No";
                HeaderCell.VerticalAlign = VerticalAlign.Middle;
                HeaderCell.RowSpan = 2;
                HeaderCell.ColumnSpan = 1;
                //HeaderCell.CssClass = "HeaderStyle";
                HeaderRow.Cells.Add(HeaderCell);


                HeaderCell = new TableCell();
                HeaderCell.Text = "Project Name";
                HeaderCell.VerticalAlign = VerticalAlign.Middle;
                HeaderCell.RowSpan = 2;
                HeaderCell.ColumnSpan = 1;
                //HeaderCell.CssClass = "HeaderStyle";
                HeaderRow.Cells.Add(HeaderCell);


                HeaderCell = new TableCell();
                HeaderCell.Text = "Name of  the Agency / Department";
                HeaderCell.VerticalAlign = VerticalAlign.Middle;
                HeaderCell.RowSpan = 2;
                HeaderCell.ColumnSpan = 1;
                //HeaderCell.CssClass = "HeaderStyle";
                HeaderRow.Cells.Add(HeaderCell);


                HeaderCell = new TableCell();
                HeaderCell.Text = "Total Land Area Required";
                HeaderCell.VerticalAlign = VerticalAlign.Middle;
                HeaderCell.ColumnSpan = 2;
                //HeaderCell.CssClass = "HeaderStyle";
                HeaderRow.Cells.Add(HeaderCell);

                //Adding the Row at the 0th position (first row) in the Grid
                Projectgrid.Controls[0].Controls.AddAt(0, HeaderRow);
                row.BackColor = ColorTranslator.FromHtml("#2C587E");
            }
        }

        protected void GridNew_PreRender(object sender, EventArgs e)
        {
            if (GridNew.Rows.Count > 0)
            {
                GridNew.UseAccessibleHeader = true;
                //GridNew.HeaderRow.TableSection = TableRowSection.TableHeader;
                //GridNew.FooterRow.TableSection = TableRowSection.TableFooter;

            }
        }
    }
    
}