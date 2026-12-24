using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class PossessionTaken : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                Page.MaintainScrollPositionOnPostBack = true;
                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }

                        BindProjects();


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindGrid()
        {
            DataTable dtAG = new DataTable();
            //Possession_taken
            //Yes
            dtAG = objbal.getpossessiontaken(Convert.ToInt32(rbtnlstAGNonAG.SelectedValue.Trim()), ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(), ddlPNID.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim(), ddlaward.SelectedValue.Trim());
            if (dtAG.Rows.Count > 0)
            {
                divpossession.Visible = true;
                Grdpossessiontaken.DataSource = dtAG;
                Grdpossessiontaken.DataBind();
                ViewState["possessiontaken"] = dtAG;
                Grdpossessiontaken.UseAccessibleHeader = true;
                Grdpossessiontaken.HeaderRow.TableSection = TableRowSection.TableHeader;
                Grdpossessiontaken.FooterRow.TableSection = TableRowSection.TableFooter;
            }
            else
            {
                divpossession.Visible = false;
                //Grdpossessiontaken.DataSource = null;
                //Grdpossessiontaken.DataBind();
                


            }


        }

        public void comparedata()
        {
            try
            {
                //DataTable dtpn = ViewState["pnvillbindgrid"] as DataTable;
                DataTable dtpn1 = ViewState["possessiontaken"] as DataTable;
                if (dtpn1 != null)
                {
                    foreach (GridViewRow gr in Grdpossessiontaken.Rows)
                    {
                        //Label villid = (Label)gr.Cells[2].FindControl("lblvillageid");
                        for (int i = 0; i <= dtpn1.Rows.Count - 1; i++)
                        {
                           
                            if (dtpn1.Rows[i]["Possession_taken"].ToString() == "Yes")
                            {
                                CheckBox chkbox1 = (CheckBox)gr.Cells[0].FindControl("CheckBox1");
                                CheckBox chkbox2 = (CheckBox)Grdpossessiontaken.HeaderRow.Cells[0].FindControl("checkAll");
                                chkbox1.Enabled = false;
                                //chkbox2.Enabled = false;
                                //chkbox1.Checked = true;
                                //chkbox2.Visible = false;
                            }
                            else
                            {
                                CheckBox chkbox1 = (CheckBox)gr.Cells[0].FindControl("CheckBox1");
                                CheckBox chkbox2 = (CheckBox)Grdpossessiontaken.HeaderRow.Cells[0].FindControl("checkAll");
                                chkbox1.Checked = false;
                                //chkbox1.Enabled = true;
                               // chkbox2.Enabled = false;
                                // chkbox2.Visible = false;
                            }
                        }

                    }
                    Grdpossessiontaken.HeaderRow.TableSection = TableRowSection.TableHeader;
                    Grdpossessiontaken.FooterRow.TableSection = TableRowSection.TableFooter;
                }
                else
                {
                    divpossession.Visible = true;
                    Grdpossessiontaken.DataSource = null;
                    Grdpossessiontaken.DataBind();
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        public void BindProjects()
        {
            try
            {

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.Get_ProjectName_PossessionTaken(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name"; // ProjectID	Project_Name 
                        ddlProjectName.DataValueField = "ProjectID";
                        ddlProjectName.DataBind();
                    }
                }
                //ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));
                BindRequisitionID();

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00")
                {
                    BindRequisitionID();
                    ddlPNID.Items.Clear();
                    ddlDDID.Items.Clear();

                }
                else
                {
                    ddlreqNo.Items.Clear();
                    ddlPNID.Items.Clear();
                    ddlDDID.Items.Clear();


                }
            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        public void BindRequisitionID()
        {
            try
            {

                DataTable dtDist = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.Get_RequisitionId_PossessionTaken(ddlProjectName.SelectedItem.Value, hfuserid.Value.Trim(), hdndistid.Value.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlreqNo.DataSource = dtDist;
                        ddlreqNo.DataTextField = "Registration_ID"; // ProjectID	Project_Name
                        ddlreqNo.DataValueField = "Registration_ID";
                        ddlreqNo.DataBind();
                    }
                }
                ddlreqNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlreqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00")
            {
                NewBindPNID(ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim());
                ddlDDID.Items.Clear();
            }
            else
            {
                ddlPNID.Items.Clear();
                ddlDDID.Items.Clear();
            }
        }


        public void NewBindPNID(string ProjectID, string ReqNo)
        {
            try
            {

                DataTable dtpin = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtpin = objbal.Get_PnID_By_RequisitionPossessionTaken(ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedItem.Value.Trim());
                    if (dtpin.Rows.Count > 0)
                    {
                        string PNId = dtpin.Rows[0]["PNID"].ToString();
                        ddlPNID.DataSource = dtpin;
                        Session["PNData"] = dtpin;
                        ddlPNID.DataTextField = "PNID"; // PNID
                        ddlPNID.DataValueField = "PNID";
                        ddlPNID.DataBind();
                    }
                }
                ddlPNID.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        protected void ddlPNID_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00")
            {
                ddlDDID.Items.Clear();
                divpossession.Visible = false;
                BindDDID();


            }
            else
            {

                ddlDDID.Items.Clear();


            }



        }

        public void BindDDID()
        {
            try
            {
                //Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlDDID.Items.Clear();


                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetDDPossessionTaken(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(),
                                                        ddlPNID.SelectedValue.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlDDID.DataSource = dtDist;
                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlDDID.DataValueField = "DDID";
                        ddlDDID.DataBind();

                    }
                }
                ddlDDID.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }



        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlProjectName.SelectedIndex = 0;
            ddlreqNo.Items.Clear();
            ddlPNID.Items.Clear();
            ddlDDID.Items.Clear();
            ddlaward.Items.Clear();
            BindProjects();
   
            txtPossesiontakenDate.Text = "";
            txtName.Text = "";
            txtdesignation.Text = "";
            divpossession.Visible = false;

        }

        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00")
            {
                divpossession.Visible = false;
                BindAwards();


            }
        }

        public void BindAwards()
        {
            UsersBAL ubal = new UsersBAL();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlreqNo.SelectedValue.ToString();
            string PNID = ddlPNID.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet adt = ubal.GetAwardNoPossessionTaken(did, pid, Appid, PNID, DDID, landtype);
            ddlaward.Items.Clear();
            if (adt.Tables[0].Rows.Count > 0)
            {
                ddlaward.DataSource = adt.Tables[0];
                ddlaward.DataTextField = "Award_No"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlaward.DataValueField = "Award_No";
                ddlaward.DataBind();

            }
            ddlaward.Items.Insert(0, new ListItem("Select", "00"));
        }

        protected void ddlaward_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindGrid();
            //comparedata();

        }

        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["PossessionTakenOverDocument"] + ddlDDID.SelectedValue.Trim() + "\\" + ddlaward.SelectedValue.Trim() + filetype + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileNameWithoutExtension(file.FileName);
                String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret + dt + Path.GetExtension(file.FileName);
                file.SaveAs(pathsave);
            }

            return pathsave;

        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dtupdate = new DataTable();
                PossessionTakenUpdate pt = new PossessionTakenUpdate();
                

                pt.Landtype = rbtnlstAGNonAG.SelectedValue.Trim();
                pt.ProjectId = ddlProjectName.SelectedValue.Trim();
                pt.Req_id = ddlreqNo.SelectedValue.Trim();
                pt.PNID = ddlPNID.SelectedValue.Trim();
                pt.DDID = ddlDDID.SelectedValue.Trim();
                pt.AwardNo = ddlaward.SelectedValue.Trim();



                DataTable dtgrid = new DataTable();
                dtgrid.Columns.AddRange(new DataColumn[7] {
                     new DataColumn("IDK"),new DataColumn("Possession_taken"),
                            new DataColumn("Possession_Date"), new DataColumn("Possession_Certificate"),
                            new DataColumn("Possession_Name"),new DataColumn("Possession_Designation"),
                            new DataColumn("Possession_Createdby")
//IDK  Possession_taken Possession_Date Possession_Certificate  Possession_Name Possession_Designation Possession_Createdby
                     });
                foreach (GridViewRow gvr in Grdpossessiontaken.Rows)
                {
                    //string txtdate = txtPossesiontakenDate.Text;
                    //string PosDate = txtPossesiontakenDate.Text.Trim();
                    string[] PosDate2Split = txtPossesiontakenDate.Text.Split('/');
                    string PossessionTakenDate = "";
                    if (PosDate2Split != null && PosDate2Split.Length > 0)
                    {
                        PossessionTakenDate = PosDate2Split[2] + "-" + PosDate2Split[1] + "-" + PosDate2Split[0];
                    }
                    string PosCertificate = savefile("", filePosTaken);
                    string possessionName = txtName.Text;
                    string possessionDesignation = txtdesignation.Text;
                    string userid = hfuserid.Value;

                    CheckBox chkbox1 = (CheckBox)gvr.Cells[0].FindControl("CheckBox1");
                    Label possessionstatus = (Label)gvr.Cells[2].FindControl("lblPossessionTaken");
                    string status = possessionstatus.Text;
                    if (chkbox1.Checked && status=="No")
                    {
                        Label idk = (Label)gvr.Cells[0].FindControl("lblidk");

                        dtgrid.Rows.Add(idk.Text, "Y", PossessionTakenDate, PosCertificate, possessionName, possessionDesignation, userid);
                        pt.Type_Possession_Taken_Update = dtgrid;
                    }
                   
                }

                dtupdate = objbal.UpdatePossession(pt);
                if (dtupdate.Rows[0].ItemArray[0].ToString() == "1")
                {
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success','Successfully Updated','success');", true);
                    Grdpossessiontaken.UseAccessibleHeader = true;
                    Grdpossessiontaken.HeaderRow.TableSection = TableRowSection.TableHeader;
                    Grdpossessiontaken.FooterRow.TableSection = TableRowSection.TableFooter;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/PossessionTaken.aspx';
                        });", true);

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Update Faild!','error');", true);
                    return;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        protected void Grdpossessiontaken_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label Status = e.Row.FindControl("lblPossessionTaken") as Label;
                    CheckBox chk = e.Row.FindControl("CheckBox1") as CheckBox;
                    CheckBox checkAll = e.Row.FindControl("CheckBox1") as CheckBox;

                    if (Status.Text.Trim() == "Yes")
                    {
                        chk.Enabled = false;
                        checkAll.Checked = true;
                        //checkAll.Visible = true;
                    }
                    else
                    {
                        chk.Enabled = true;
                        checkAll.Checked = false;
                        //checkAll.Visible = false;
                    }


                }
            }
            catch (Exception ex)
            {

            }
        }
    }
}