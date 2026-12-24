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
    public partial class BrownDataPdfsDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

                if (!IsPostBack)
                {
                    Bind_Grids();
                }
            }
            catch (Exception)
            {

                throw;
            }


        }




        public void Bind_Grids()
        {
            UsersBAL objbal = new UsersBAL();
            DataSet dtgriddata = new DataSet();

            try
            {
                dtgriddata = objbal.Get_PDFCount_BrownData();
                if (dtgriddata.Tables[0].Rows.Count > 0)
                {
                    Repeater1.DataSource = dtgriddata.Tables[0];
                    Repeater1.DataBind();
                }
                if (dtgriddata.Tables[1].Rows.Count > 0)
                {
                    rpt1.DataSource = dtgriddata.Tables[1];
                    rpt1.DataBind();
                }
                
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        protected void rpt1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "district")
            {
                string distid = Convert.ToString(e.CommandArgument);
                
                mandals.Visible = true;
                divMandals.Visible = true;
                habitations.Visible = false;
                divHabitation.Visible = false;
                divhabgrid.Visible = false;
                UsersBAL objbal = new UsersBAL();
                DataTable dtgriddata = new DataTable();

                try
                {
                    dtgriddata = objbal.Get_PDFCount_BrownData_Mandal(int.Parse(distid));
                    if (dtgriddata.Rows.Count > 0)
                    {
                        RepeaterMandal.DataSource = dtgriddata;
                        RepeaterMandal.DataBind();
                    }
                    
                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
        }

        protected void RepeaterMandal_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "mandal")
            {
                string[] commandargs = e.CommandArgument.ToString().Split(new char[] { ',' });
                string Distid = commandargs[0];
                string Manid = commandargs[1];
                string Manname = commandargs[2];

                habitations.Visible = true;
                divHabitation.Visible = true;
                divhabgrid.Visible = false;
                UsersBAL objbal = new UsersBAL();
                DataTable dtgriddata = new DataTable();

                try
                {
                    dtgriddata = objbal.Get_PDFCount_BrownData_Habitation(int.Parse(Distid), int.Parse(Manid));

                    if (dtgriddata.Rows.Count > 0)
                    {
                        RepeaterHabitation.DataSource = dtgriddata;
                        RepeaterHabitation.DataBind();
                        habitations.InnerText = Manname + " " + " " + "Habitations";
                        RepeaterHabitation.Focus();
                    }


                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
        }



        protected void RepeaterHabitation_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Habitation")
            {
                string[] commandargs = e.CommandArgument.ToString().Split(new char[] { ',' });
                string Distid = commandargs[0];
                string Manid = commandargs[1];
                string habiname = commandargs[2];
                distid.Value = Distid;
                manid.Value = Manid;
                habitation.Value = habiname;
                divhabgrid.Visible = false;
                UsersBAL objbal = new UsersBAL();
                DataTable dtgriddata = new DataTable();

                try
                {
                    dtgriddata = objbal.Get_PDF_Details_Habitation_BrownData(int.Parse(Distid), int.Parse(Manid), habiname);

                    if (dtgriddata.Rows.Count > 0)
                    {
                        divhabgrid.Visible = true;
                        grdhabitationgrid.DataSource = dtgriddata;
                        grdhabitationgrid.DataBind();
                        grdhabitationgrid.Focus();
                        grdhabitationgrid.UseAccessibleHeader = true;
                        grdhabitationgrid.HeaderRow.TableSection = TableRowSection.TableHeader;
                        grdhabitationgrid.FooterRow.TableSection = TableRowSection.TableFooter;
                    }


                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode", "SetScroll();", true);


                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
        }

        protected void grdhabitationgrid_PreRender(object sender, EventArgs e)
        {
            if (grdhabitationgrid.Rows.Count > 0)
            {
                grdhabitationgrid.UseAccessibleHeader = true;
                grdhabitationgrid.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdhabitationgrid.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void btnexcel_Click(object sender, EventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.ClearContent();
            Response.ClearHeaders();
            Response.Charset = "";
            string FileName = "HabitaionDetails" + ".xls";
            StringWriter strwritter = new StringWriter();
            HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.ContentType = "application/vnd.ms-excel";
            Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);
            grdhabitationgrid.GridLines = GridLines.Both;
            grdhabitationgrid.HeaderStyle.Font.Bold = true;
            grdhabitationgrid.RenderControl(htmltextwrtter);
            Response.Write(strwritter.ToString());
            Response.End();
        }
        public override void VerifyRenderingInServerForm(Control control)
        {
            //base.VerifyRenderingInServerForm(control);
        }
    }
}