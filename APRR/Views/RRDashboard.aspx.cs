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
    public partial class RRDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

                //divhabgrid
                //string targetId = Page.Request.Params.Get("__EVENTTARGET");
                //Page.ClientScript.RegisterStartupScript(this.GetType(), "focusthis", "document.getElementById('" + targetId + "').focus()", true);
                //this.Page.MaintainScrollPositionOnPostBack = true;
                
                if (!IsPostBack)
                {
                   // BindProjects();
                    Bind_Grids();
                }
            }
            catch (Exception)
            {

                throw;
            }
           
           
        }

        public void BindProjects()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlprojectname.Items.Clear();
                    dtDist = objbal.GetProjectsRRDashboard();
                    if (dtDist.Rows.Count > 0)
                    {
                    //ddlprojectname.SelectedValue = "CRR00002";
                    //ddlprojectname.SelectedItem.Text = "Povalaram Irrigation Project";
                    ddlprojectname.DataSource = dtDist;
                    ddlprojectname.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlprojectname.DataValueField = "ProjectID";
                    ddlprojectname.DataBind();
                }

                ddlprojectname.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
      

        public void Bind_Grids()
        {
            UsersBAL objbal = new UsersBAL();
            DataSet dtgriddata = new DataSet();

            try
            {
                dtgriddata = objbal.BindGrids("0","0");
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
                if (dtgriddata.Tables[2].Rows.Count > 0)
                {
                    Repeater2.DataSource = dtgriddata.Tables[2];
                    Repeater2.DataBind();
                }
                if (dtgriddata.Tables[3].Rows.Count > 0)
                {
                    Repeater3.DataSource = dtgriddata.Tables[3];
                    Repeater3.DataBind();
                }


            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        protected void rpt1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if(e.CommandName == "district")
            {
                string distid =Convert.ToString(e.CommandArgument);
                UsersBAL objbal = new UsersBAL();
                DataSet dtgriddata = new DataSet();

                try
                {
                    dtgriddata = objbal.BindGrids(distid, "0");
                    if (dtgriddata.Tables[2].Rows.Count > 0)
                    {
                        Repeater2.DataSource = dtgriddata.Tables[2];
                        Repeater2.DataBind();
                    }
                    if (dtgriddata.Tables[3].Rows.Count > 0)
                    {
                        Repeater3.DataSource = dtgriddata.Tables[3];
                        Repeater3.DataBind();
                    }


                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
        }

        protected void Repeater2_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "mandal")
            {
                string[] commandargs = e.CommandArgument.ToString().Split(new char[] { ',' });
                string Distid = commandargs[0];
                string Manid = commandargs[1];
                string Manname = commandargs[2];
                UsersBAL objbal = new UsersBAL();
                DataSet dtgriddata = new DataSet();

                try
                {
                    dtgriddata = objbal.BindGrids(Distid, Manid);

                    if (dtgriddata.Tables[3].Rows.Count > 0)
                    {
                        Repeater3.DataSource = dtgriddata.Tables[3];
                        Repeater3.DataBind();
                        habitations.InnerText = Manname +" "+ " " + "Habitations";
                        Repeater3.Focus();
                    }


                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
        }

      

        protected void btngetdetails_Click(object sender, EventArgs e)
        {
            UsersBAL objbal = new UsersBAL();
            DataSet dtgriddata = new DataSet();
            grdhabitationgrid.DataSource = null;
            grdhabitationgrid.DataBind();
            divhabgrid.Visible = false;
            try
            {
                if(ddlprojectname.SelectedValue=="00"|| ddlprojectname.SelectedValue==null)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Select Project Name','Error');", true);
                    return;
                }
                else
                {
                    dtgriddata = objbal.BindProjectwiseGrids("0", "0", ddlprojectname.SelectedValue.Trim());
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
                    if (dtgriddata.Tables[2].Rows.Count > 0)
                    {
                        Repeater2.DataSource = dtgriddata.Tables[2];
                        Repeater2.DataBind();
                    }
                    if (dtgriddata.Tables[3].Rows.Count > 0)
                    {
                        Repeater3.DataSource = dtgriddata.Tables[3];
                        Repeater3.DataBind();
                    }

                }


            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void Repeater3_ItemCommand(object source, RepeaterCommandEventArgs e)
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
                UsersBAL objbal = new UsersBAL();
                DataTable dtgriddata = new DataTable();
                
                try
                {
                    dtgriddata = objbal.BindHabitationGrids(Distid, Manid, habiname);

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