using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class PNDeclared_Villages : System.Web.UI.Page
    {
        UsersBAL objbsal = new UsersBAL();
        Appendix1Bal objbal = new Appendix1Bal();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string userid = ""; string ProjectID = "";
                if (portalUser != null)
                {
                    //hfname.Value = portalUser.UserName.ToString();
                    //hfdesignation.Value = portalUser.Designation.ToString();
                    userid = portalUser.UserID.ToString();
                    //hfrole.Value = portalUser.RoleID.ToString();
                    ProjectID = portalUser.ProjectID.ToString();

                    string landtype = rbtnlstAGNonAG.SelectedValue.Trim();
                    BindProjects(landtype, userid);
                    BindSubmitteddate();
                    // BindGrid(userid);
                }


            }
        }



        public void BindProjects(string landtype, string userid)
        {
            try
            {


                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectspndeclared(landtype, userid);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "Project_ID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindGrid(string userid, string landtype, string projectid)
        {
            DataSet ds = objbsal.GetPNDeclaredvillages(userid, landtype, projectid);
            ViewState["pnvillbindgrid"] = ds.Tables[0];
            if (ds.Tables[0].Rows.Count > 0)
            {

                divpndeclared.Visible = true;
                Grdpndeclaredvillages.DataSource = ds.Tables[0];
                Grdpndeclaredvillages.DataBind();
                Grdpndeclaredvillages.UseAccessibleHeader = true;
                Grdpndeclaredvillages.HeaderRow.TableSection = TableRowSection.TableHeader;
                Grdpndeclaredvillages.FooterRow.TableSection = TableRowSection.TableFooter;
            }
            else
            {
                divpndeclared.Visible = false;

            }

            
        }



        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string userid = portalUser.UserID.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.Trim();
            string projectid = ddlProjectName.SelectedValue.Trim();
            //BindSubmitteddate();
            BindGrid(userid, landtype, projectid);
            comparedata();
        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            divpndeclared.Visible = false;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string userid = portalUser.UserID.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.Trim();
            BindProjects(landtype, userid);
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            UsersBAL objbsal = new UsersBAL();
            PnVillages pnvillage = new PnVillages();
            DataTable result;
            int rescount = 0;
            int callcount = 0;
            bool status = false;

            pnvillage.LandType = rbtnlstAGNonAG.SelectedValue.Trim();
            pnvillage.ProjectName = ddlProjectName.SelectedValue.Trim();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            pnvillage.CreatedBy = portalUser.UserID.ToString();

            DataTable dtvillage = new DataTable();
            //           @LandType varchar(100)
            //, @ProjectName  varchar(250)
            //, @DistrictID int
            //, @MandalID  int
            //, @VillageID  bigint
            //, @ScheduleCategory varchar(100)
            //, @CreatedBy varchar(50)
            dtvillage.Columns.AddRange(new DataColumn[4] {
                     new DataColumn("DistrictID"),
                    new DataColumn("MandalID"),
                    new DataColumn("VillageID"),
                    new DataColumn("ScheduleCategory")
                    //new DataColumn("weft_text")

                     });
            foreach (GridViewRow gr in Grdpndeclaredvillages.Rows)
            {

                CheckBox chkbox1 = (CheckBox)gr.Cells[0].FindControl("CheckBox1");
                DropDownList ddsh = (DropDownList)gr.Cells[0].FindControl("ddlschedule");
                if (chkbox1.Checked)
                {
                    if (chkbox1.Checked)
                    {

                        Label distid = (Label)gr.Cells[0].FindControl("lbldistrictid");
                        Label mandalid = (Label)gr.Cells[1].FindControl("lblmandalid");
                        Label villageid = (Label)gr.Cells[2].FindControl("lblvillageid");
                        DropDownList ddlschedule = (DropDownList)gr.Cells[3].FindControl("ddlschedule");
                        if (ddlschedule.SelectedValue == "0")
                        {

                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Please Select Schedule / Unschedule!','error');", true);
                            Grdpndeclaredvillages.UseAccessibleHeader = true;
                            Grdpndeclaredvillages.HeaderRow.TableSection = TableRowSection.TableHeader;
                            Grdpndeclaredvillages.FooterRow.TableSection = TableRowSection.TableFooter;
                            return;
                        }
                        pnvillage.DistrictID = distid.Text;
                        pnvillage.MandalID = mandalid.Text;
                        pnvillage.VillageID = villageid.Text;
                        pnvillage.ScheduleCategory = ddlschedule.SelectedValue;
                        callcount++;
                    }
                    result = objbsal.SavePndeclaredvillages(pnvillage);
                    if (result.Rows[0]["ID"].ToString() == "1")
                    {
                        rescount++;

                    }
                }




            }

            if (rescount == callcount)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success','Successfully Inserted','success');", true);
                BindSubmitteddate();
                Grdpndeclaredvillages.UseAccessibleHeader = true;
                Grdpndeclaredvillages.HeaderRow.TableSection = TableRowSection.TableHeader;
                Grdpndeclaredvillages.FooterRow.TableSection = TableRowSection.TableFooter;
            }

            else
            {

                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Already Inserted!','error');", true);
                Grdpndeclaredvillages.UseAccessibleHeader = true;
                Grdpndeclaredvillages.HeaderRow.TableSection = TableRowSection.TableHeader;
                Grdpndeclaredvillages.FooterRow.TableSection = TableRowSection.TableFooter;
                return;
            }
        }

        //protected void Grdpndeclaredvillages_RowDataBound(object sender, GridViewRowEventArgs e)
        //{
            
            
        //}

        public void comparedata()
        {
            try
            {
                DataTable dtpn = ViewState["pnvillbindgrid"] as DataTable;
                DataTable dtpn1 = ViewState["Villagesubdata"] as DataTable;
                foreach (GridViewRow gr in Grdpndeclaredvillages.Rows)
                {
                    Label villid = (Label)gr.Cells[2].FindControl("lblvillageid");
                    for (int i = 0; i <= dtpn1.Rows.Count-1; i++)
                    {
                        if (dtpn1.Rows[i]["VillageID"].ToString() == villid.Text)
                        {

                            DropDownList ddlschedule = (DropDownList)gr.Cells[5].FindControl("ddlschedule");
                            CheckBox chkbox1 = (CheckBox)gr.Cells[0].FindControl("CheckBox1");
                            chkbox1.Enabled = false;
                            // ddlschedule.Text = scheduleget;
                            ddlschedule.Items.FindByValue(dtpn1.Rows[i]["ScheduleCategory"].ToString()).Selected = true;
                            ddlschedule.Enabled = false;
                        }
                    }

                }
               
                Grdpndeclaredvillages.HeaderRow.TableSection = TableRowSection.TableHeader;
                Grdpndeclaredvillages.FooterRow.TableSection = TableRowSection.TableFooter;
            }
            catch(Exception ex)
            {
                throw ex;
            }
           
        }
        public void BindSubmitteddate()
        {


            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string userid1 = portalUser.UserID.ToString();

            DataSet ds = objbsal.GetPNDeclaredvillages_sub(userid1);
            ViewState["Villagesubdata"] = ds.Tables[0];
            
            //foreach (GridViewRow gr in Grdpndeclaredvillages.Rows)
            //{
            //    Label distid = (Label)gr.Cells[0].FindControl("lbldistrictid");
            //    Label mandalid = (Label)gr.Cells[1].FindControl("lblmandalid");
            //    Label villageid = (Label)gr.Cells[2].FindControl("lblvillageid");
            //    //CheckBox chkbox1 = (CheckBox)gr.Cells[0].FindControl("CheckBox1");
            //    //if (chkbox1.Checked)
            //    //{
            //        DataSet ds = objbsal.GetPNDeclaredvillages_sub(distid.Text, mandalid.Text, villageid.Text, userid1);
            //        ViewState["Villagesubdata"] = ds.Tables[0];

            //    //}
            //}


        }

    }
}