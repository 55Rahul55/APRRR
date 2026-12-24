using APRR.Utillities;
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
    public partial class PossessionHanded : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        Appendix1Bal objAppendix = new Appendix1Bal();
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
                        //string ProjectID = "", DistID = "";



                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }
                        BindProjects();
                        #region Comment
                        //#region "Projects"
                        //DataTable dtDist = new DataTable();
                        //ddlProjectName.Items.Clear();
                        //if (portalUser != null)
                        //{
                        //    dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                        //    if (dtDist.Rows.Count > 0)
                        //    {
                        //        ddlProjectName.DataSource = dtDist;
                        //        ddlProjectName.DataTextField = "Project_Name"; // ProjectID	Project_Name
                        //        ddlProjectName.DataValueField = "ProjectID";
                        //        ddlProjectName.DataBind();
                        //    }
                        //}
                        //ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));
                        //ddlProjectName.ClearSelection();
                        //ddlProjectName.Items.FindByValue(ddlProjectName.SelectedValue.Trim()).Selected = true;
                        //ddlProjectName.Enabled = false;
                        //#endregion
                        //#region "Requisition"
                        //DataTable dtReq = new DataTable();
                        //if (portalUser != null)
                        //{
                        //    dtReq = objbal.Get_RequisitionId_6B(ddlProjectName.SelectedItem.Value, hfuserid.Value.Trim(), hdndistid.Value.Trim());
                        //    if (dtReq.Rows.Count > 0)
                        //    {
                        //        ddlreqNo.DataSource = dtReq;
                        //        ddlreqNo.DataTextField = "Registration_ID"; // ProjectID	Project_Name
                        //        ddlreqNo.DataValueField = "Registration_ID";
                        //        ddlreqNo.DataBind();
                        //    }
                        //}
                        //ddlreqNo.Items.Insert(0, new ListItem("Select", "00"));
                        //ddlreqNo.ClearSelection();
                        //ddlreqNo.Items.FindByValue(ddlreqNo.SelectedValue.Trim()).Selected = true;
                        //ddlreqNo.Enabled = false;
                        //#endregion
                        //#region "PNID"
                        //DataTable dtpin = new DataTable();
                        //if (portalUser != null)
                        //{
                        //    dtpin = objbal.Get_PnID_By_Requisition(ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedItem.Value.Trim());
                        //    if (dtpin.Rows.Count > 0)
                        //    {
                        //        string PNId = dtpin.Rows[0]["PNID"].ToString();
                        //        ddlPNID.DataSource = dtpin;
                        //        Session["PNData"] = dtpin;
                        //        ddlPNID.DataTextField = "PNID"; // PNID
                        //        ddlPNID.DataValueField = "PNID";
                        //        ddlPNID.DataBind();
                        //    }
                        //}
                        //ddlPNID.Items.Insert(0, new ListItem("Select", "00"));
                        //ddlPNID.ClearSelection();
                        //ddlPNID.Items.FindByValue(ddlPNID.SelectedValue.Trim()).Selected = true;
                        //ddlPNID.Enabled = false;
                        //#endregion
                        //#region "DDID"
                        //DataTable dtDD = new DataTable();
                        //ddlDDID.Items.Clear();
                        //if (portalUser != null)
                        //{
                        //    dtDD = objAppendix.GetDDAwardFormIX(hdndistid.Value, ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(),
                        //                                        ddlPNID.SelectedValue.Trim());
                        //    if (dtDD.Rows.Count > 0)
                        //    {
                        //        ddlDDID.DataSource = dtDD;
                        //        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        //        ddlDDID.DataValueField = "DDID";
                        //        ddlDDID.DataBind();
                        //    }
                        //}
                        //ddlDDID.Items.Insert(0, new ListItem("Select", "00"));
                        //ddlDDID.ClearSelection();
                        //ddlDDID.Items.FindByValue(ddlDDID.SelectedValue.Trim()).Selected = true;
                        //ddlDDID.Enabled = false;
                        //#endregion
                        //string LandType = "";
                        //string LandTypeID = "1";
                        //if (LandType.Trim() == "Non Agriculture")
                        //{
                        //    LandTypeID = "2";
                        //}

                        //rbtnlstAGNonAG.ClearSelection();
                        ////LandType
                        //if (!string.IsNullOrEmpty(LandType.ToString()))
                        //{
                        //    rbtnlstAGNonAG.Items.FindByText(LandType.ToString().Trim()).Selected = true;
                        //}
                        //#region "Award"
                        //string did = hdndistid.Value;
                        //string pid = ddlProjectName.SelectedValue.ToString();
                        //string Appid = ddlreqNo.SelectedValue.ToString();
                        //string PNID = ddlPNID.SelectedValue.ToString();
                        //string DDID = ddlDDID.SelectedValue.ToString();
                        //string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
                        //DataSet adt = objbal.GetAwardNo(hdndistid.Value, pid, Appid, PNID, DDID, landtype);
                        //ddlAward.Items.Clear();
                        //if (adt.Tables[0].Rows.Count > 0)
                        //{
                        //    ddlAward.DataSource = adt.Tables[0];
                        //    ddlAward.DataTextField = "Award_No"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        //    ddlAward.DataValueField = "Award_No";
                        //    ddlAward.DataBind();
                        //}
                        //ddlAward.Items.Insert(0, new ListItem("Select", "00"));
                        //#endregion
                        //#region "MainGrid"
                        //#endregion

                        #endregion
                    }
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
                BindRequisitionID();
            }

            catch (Exception)
            {

                throw;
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
        public void BindAwards()
        {
            UsersBAL ubal = new UsersBAL();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlreqNo.SelectedValue.ToString();
            string PNID = ddlPNID.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
            DataTable adt = ubal.GetAwardNo_PossessionHandedOver(did, pid, Appid, PNID, DDID, landtype);
            ddlAward.Items.Clear();
            if (adt.Rows.Count > 0)
            {
                ddlAward.DataSource = adt;
                ddlAward.DataTextField = "Award_No"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlAward.DataValueField = "Award_No";
                ddlAward.DataBind();
            }
            ddlAward.Items.Insert(0, new ListItem("Select", "00"));
        }
        public void BindPossessionDetails()
        {
            DataTable dtPossession = new DataTable();

            dtPossession = objbal.Get_PossessionHandedDetails(Convert.ToInt32(rbtnlstAGNonAG.SelectedValue.Trim()), ddlProjectName.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(), ddlPNID.SelectedValue.Trim(), ddlDDID.SelectedValue.Trim(), ddlAward.SelectedValue.Trim());
            if (dtPossession.Rows.Count > 0)
            {
                panelPossessionHanded.Visible = true;
                grdPossessionOver.DataSource = dtPossession;
                grdPossessionOver.DataBind();
                ViewState["PossessionHanded"] = dtPossession;
                grdPossessionOver.UseAccessibleHeader = true;
                grdPossessionOver.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdPossessionOver.FooterRow.TableSection = TableRowSection.TableFooter;
            }
            else
            {
                grdPossessionOver.DataSource = dtPossession;
                grdPossessionOver.DataBind();
                panelPossessionHanded.Visible = true;
                //divPossessionHanded.Visible = false;
                //grdPossessionOver.DataSource = null;
                //grdPossessionOver.DataBind();
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','No Data Found!','error');", true);
                //grdPossessionOver.UseAccessibleHeader = true;
                //grdPossessionOver.HeaderRow.TableSection = TableRowSection.TableHeader;
                //grdPossessionOver.FooterRow.TableSection = TableRowSection.TableFooter;
            }


        }

        public void comparedata()
        {
            try
            {
                DataTable dtpn1 = ViewState["PossessionHanded"] as DataTable;
                if (dtpn1 != null)
                {
                    foreach (GridViewRow gr in grdPossessionOver.Rows)
                    {
                        for (int i = 0; i <= dtpn1.Rows.Count - 1; i++)
                        {
                            CheckBox chkbox1 = (CheckBox)gr.Cells[0].FindControl("CheckBox1");
                            CheckBox chkbox2 = (CheckBox)grdPossessionOver.HeaderRow.Cells[0].FindControl("checkAll");
                            if (dtpn1.Rows[i]["Possession_Handed_taken"].ToString() == "Yes")
                            {
                                chkbox1.Enabled = false;
                                chkbox2.Enabled = false;
                                //chkbox1.Checked = true;
                                //chkbox2.Visible = false;

                            }
                            else
                            {
                                //CheckBox chkbox1 = (CheckBox)gr.Cells[0].FindControl("CheckBox1");
                                //CheckBox chkbox2 = (CheckBox)grdPossessionOver.HeaderRow.Cells[0].FindControl("checkAll");
                                // chkbox1.Checked = false;
                                chkbox1.Enabled = true;
                                chkbox2.Enabled = false;
                                //chkbox2.Visible = false;
                            }
                        }

                    }
                    grdPossessionOver.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdPossessionOver.FooterRow.TableSection = TableRowSection.TableFooter;
                }
                else
                {
                    panelPossessionHanded.Visible = true;
                    grdPossessionOver.DataSource = null;
                    grdPossessionOver.DataBind();
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','No Data Found!','error');", true);
                }

            }
            catch (Exception ex)
            {
                throw ex;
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
                    ClearItems();

                }
            }
            catch (Exception ex)
            {

                ex.Message.ToString();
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
                ClearItems();
            }
        }

        protected void ddlPNID_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00")
            {
                ddlDDID.Items.Clear();
                ClearItems();
                BindDDID();
            }
            else
            {
                ClearItems();
                ddlDDID.Items.Clear();
                //divPossessionHanded.Visible = false;
            }



        }

        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00")
                {
                    ddlAward.Items.Clear();
                    BindAwards();
                }
                else
                {
                    ClearItems();
                    ddlAward.Items.Clear();
                    panelPossessionHanded.Visible = false;
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        protected void ddlAward_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlPNID.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00" && ddlAward.SelectedValue.ToString() != "00")
            {
                // divPossessionHanded.Visible = true;
                BindPossessionDetails();
                //comparedata();
            }
            else
            {
                panelPossessionHanded.Visible = false;

            }
        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlProjectName.SelectedIndex = 0;
            ddlreqNo.Items.Clear();
            ddlPNID.Items.Clear();
            ddlDDID.Items.Clear();
            ddlAward.Items.Clear();
            BindProjects();
            txtDesignation.Text = "";
            txtPossesionDate.Text = "";
            txtAuthorizedName.Text = "";
            txtRequisitionName.Text = "";
            panelPossessionHanded.Visible = false;

        }

        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["PossessionHandedOverDocument"] + ddlDDID.SelectedValue.Trim() + "\\" + ddlAward.SelectedValue.Trim() + filetype + "\\";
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
        public void ClearItems()
        {

        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                PossessionHandedParams objPossession = new PossessionHandedParams();
                #region GetDB Possession Values
                DataTable dtPossessionChild = new DataTable();
                dtPossessionChild.Columns.AddRange(new DataColumn[8]
                {
                            new DataColumn("IDK"),new DataColumn("Possession_Handed_taken"),
                            new DataColumn("Possession_Handed_Date"), new DataColumn("Possession_Handed_Certificate"),
                            new DataColumn("Possession_Handed_Requisition_Dept_Name"),new DataColumn("Possession_Handed_Auothorised_Name"),
                            new DataColumn("Possession_Handed_Designation"),new DataColumn("Possession_Handed_Createdby")
                        });
                foreach (GridViewRow gvr in grdPossessionOver.Rows)
                {
                    //string IDK = "";

                    string Possession_Handed_taken = "Y";
                    string PosDate = txtPossesionDate.Text.Trim();
                    string[] PosDate2Split = txtPossesionDate.Text.Split('/');
                    string PossessionDate = "";
                    if (PosDate2Split != null && PosDate2Split.Length > 0)
                    {
                        PossessionDate = PosDate2Split[2] + "-" + PosDate2Split[1] + "-" + PosDate2Split[0];
                    }
                    string PosCertificate = savefile("", filePosHanded);
                    string PosReqDeptName = txtRequisitionName.Text.Trim();
                    string PosAuthorizedName = txtAuthorizedName.Text.Trim();
                    string PosDesignation = txtDesignation.Text.Trim();
                    string CreatedBy = hfuserid.Value.Trim();
                    CheckBox chkbox1 = (CheckBox)gvr.Cells[0].FindControl("CheckBox1");
                    Label PossessionStatus = (Label)gvr.Cells[2].FindControl("lblStatus");

                    string Status = PossessionStatus.Text.Trim();
                    if (chkbox1.Checked && Status == "No")
                    {
                        Label IDK = (Label)gvr.Cells[0].FindControl("lblIDK");
                        dtPossessionChild.Rows.Add(IDK.Text, Possession_Handed_taken, PossessionDate, PosCertificate, PosReqDeptName, PosAuthorizedName, PosDesignation, CreatedBy);
                        objPossession.PossessionHandedOverTable = dtPossessionChild;
                    }

                }
                #endregion
                //objPossession.PossessionHandedOverTable = dtPossessionChild;
                objPossession.ProjectID = ddlProjectName.SelectedValue.Trim();
                objPossession.RequisitionId = ddlreqNo.SelectedValue.Trim();
                objPossession.PNID = ddlPNID.SelectedValue.Trim();
                objPossession.DDID = ddlDDID.SelectedValue.Trim();
                objPossession.AwardNo = ddlAward.SelectedValue.Trim();
                DataTable result = objbal.Save_PossessionHandedDetails(objPossession);
                //if (result.Rows.Count > 0)
                //{
                if (result.Rows[0].ItemArray[0].ToString() == "1")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/PossessionHanded.aspx';
                        });", true);

                }
                //}
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                    return;
                }
            }

            catch (Exception ex)
            {

                throw;
            }
        }

        protected void grdPossessionOver_PreRender(object sender, EventArgs e)
        {
            if (grdPossessionOver.Rows.Count > 0)
            {
                grdPossessionOver.UseAccessibleHeader = true;
                grdPossessionOver.HeaderRow.TableSection = TableRowSection.TableHeader;
                grdPossessionOver.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        protected void grdPossessionOver_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label Status = e.Row.FindControl("lblStatus") as Label;
                    CheckBox chk = e.Row.FindControl("CheckBox1") as CheckBox;
                    //CheckBox checkAll = e.Row.FindControl("checkAll") as CheckBox;

                    if (Status.Text.Trim() == "Yes")
                    {
                        chk.Enabled = false;
                        chk.Checked = true;
                        //checkAll.Visible = false;
                    }
                    else
                    {
                        chk.Checked = false;
                        chk.Enabled = true;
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