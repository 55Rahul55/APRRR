using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace APRR.Views
{
    public partial class Test3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                divgrid.Visible = true;
              
            }
        }
       

        protected void btngroup_Click(object sender, EventArgs e)
        {
            secondgrid.Visible = true;
            div1.Visible = true;
            DataTable dt = new DataTable();

            dt.Columns.AddRange(new DataColumn[3] { new DataColumn("RowID"), new DataColumn("FamilyMemberName"), new DataColumn("Relation") });
            foreach (GridViewRow row in grddisplay.Rows)
            {
                if (row.RowType == DataControlRowType.DataRow)
                {
                    CheckBox chkrow = (row.Cells[0].FindControl("chselect") as CheckBox);
                    if (chkrow.Checked == true & chkrow != null)
                    {

                        string Dist = row.Cells[1].Text;
                        string Division = row.Cells[2].Text;
                        string Const = row.Cells[3].Text;
                        
                        dt.Rows.Add(Dist, Division, Const);
                    }

                }
            }

            secondgrid.DataSource = dt;
            secondgrid.DataBind();
        }

    }
}
 