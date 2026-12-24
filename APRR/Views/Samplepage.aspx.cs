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
    public partial class Samplepage : System.Web.UI.Page
    {
        string ProjectId = "CRR00024";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)

            {
                //Bind_TahsildarDetails(ProjectId);

                //DataTable dt = new DataTable();
                //dt.Columns.AddRange(new DataColumn[4] { new DataColumn("ProjectName1"), new DataColumn("ProjectName2"), new DataColumn("ProjectName3"), new DataColumn("ProjectName4") });
                //dt.Rows.Add("1", "P1", "P2", "p3");
                //dt.Rows.Add("2", "P1", "P2", "p3");
                //dt.Rows.Add("3", "P1", "P2", "p3");
                //dt.Rows.Add("1", "P1", "P2", "p3");
                //GridView1.DataSource = dt;
                //GridView1.DataBind();

            }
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

        //            //GridView1.DataSource = dtRes;
        //            //GridView1.DataBind();



        //        }
        //        else
        //        {

        //            GridNew.DataSource = dtRes;
        //            GridNew.DataBind();

        //            //GridView1.DataSource = dtRes;
        //            //GridView1.DataBind();

        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //    }


        //}

        //protected void GridNew_DataBound(object sender, GridViewRowEventArgs e)
        //{


        //}

        protected void GridNew_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            GridViewRow grow = e.Row;
            if (grow.RowType == DataControlRowType.Header)
            {
                if (grow.Cells[0].Text == "S.No")
                {
                    grow.Cells.Remove(grow.Cells[0]);
                    GridViewRow gvheader = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
                    TableCell headercello = new TableCell()
                    {
                        Text = "S.No",
                        HorizontalAlign = HorizontalAlign.Center,
                        
                        RowSpan = 2
                    };
                    if (grow.Cells[0].Text == "Project Name")
                    {
                        grow.Cells.Remove(grow.Cells[0]);
                        GridViewRow gvheader1 = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
                        TableCell headercell1 = new TableCell()
                        {
                            Text = "Project Name",
                            HorizontalAlign = HorizontalAlign.Center,
                            RowSpan = 2
                        };
                        if (grow.Cells[0].Text == "Total Land area Required")
                        {
                            grow.Cells.Remove(grow.Cells[0]);
                            GridViewRow gvheader2 = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
                            TableCell headercell2 = new TableCell()
                            {
                                Text = "Total Land area Required",
                                HorizontalAlign = HorizontalAlign.Center,
                                //RowSpan = 2,
                                //ColumnSpan = 2,
                               

                            };
                            headercell2.ColumnSpan = 2;
                            headercell2.RowSpan = 2;
                            TableCell headercell3 = new TableCell()
                            {
                                Text = "Agriculture",
                                HorizontalAlign = HorizontalAlign.Center,
                                //RowSpan = 2,
                                ColumnSpan = 2

                            };
                            gvheader.Cells.Add(headercello);
                            gvheader.Cells.Add(headercell1);
                            gvheader.Cells.Add(headercell2);
                            //gvheader.Cells.Add(headercell3);
                            GridNew.Controls[0].Controls.AddAt(0, gvheader);

                        }
                    }
                }
            }
        }

        //protected void GridView1_DataBound(object sender, EventArgs e)
        //{
        //    GridViewRow row = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);
        //    TableHeaderCell cell = new TableHeaderCell();
        //    //cell.Text = "Customers";
        //    //cell.ColumnSpan = 2;
        //    //row.Controls.Add(cell);

        //    cell = new TableHeaderCell();
        //    cell.ColumnSpan = 2;

        //    cell.Text = "Total Land area Required";
        //    row.Controls.Add(cell);

        //    row.BackColor = ColorTranslator.FromHtml("#3AC0F2");
        //    GridView1.HeaderRow.Parent.Controls.AddAt(0, row);

        //}

        //protected void GridNew_RowCreated(object sender, GridViewRowEventArgs e)
        //    {
        //        if (e.Row.RowType == DataControlRowType.Header)
        //        {
        //            GridView HeaderGrid = (GridView)sender;
        //            GridViewRow HeaderGridRow = new GridViewRow(0, 2, DataControlRowType.Header, DataControlRowState.Insert);
        //            //GridViewRow HeaderGridRow1 = new GridViewRow(2, 2, DataControlRowType.Header, DataControlRowState.Insert);
        //            TableCell HeaderCell = new TableCell();
        //            //GridNew.Columns[5].HeaderText = "";
        //            //HeaderCell.Text = "Department";
        //            HeaderCell.ColumnSpan = 2;
        //            //HeaderCell.RowSpan = 2;
        //            HeaderGridRow.Cells.Add(HeaderCell);

        //            HeaderCell = new TableCell();
        //            HeaderCell.Text = "Total Land Area Required";
        //            HeaderCell.ColumnSpan = 2;
        //            HeaderGridRow.Cells.Add(HeaderCell);

        //            GridNew.Controls[0].Controls.AddAt(0, HeaderGridRow);
        //        }
        //    }

    }
}
