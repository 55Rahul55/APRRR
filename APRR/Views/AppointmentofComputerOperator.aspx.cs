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
    public partial class AppointmentofComputerOperator : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        string Dval = string.Empty;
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
                        string Pid = "";
                        if (portalUser != null)
                        {

                            Pid = portalUser.ProjectID.ToString();
                            hdnDistrict.Value = portalUser.District_ID.ToString();

                        }
                        BindProjects(hdnDistrict.Value);
                        Bind_Appointment_CO(portalUser.ProjectID, hdnDistrict.Value);
                    }
                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public void BindProjects(string SecId)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlProject.Items.Clear();
                dtDist = objbal.GetProjectIDForwardedCO(SecId, portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProject.DataSource = dtDist;
                    ddlProject.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name   ProjectID Project_Name
                    ddlProject.DataValueField = "ProjectID";
                    ddlProject.DataBind();
                }
                ddlProject.Items.Insert(0, new ListItem("Select Project", ""));



            }
            catch (Exception)
            {

                throw;
            }
        }




        public void BindDistrictNames(string ProjectId)
        {
            try
            {
                //UsersBAL objbal = new UsersBAL();
                //DataTable dtDist = new DataTable();
                //dtDist = objbal.GetProjectBasedDistricts(ProjectId);
                //txtDistrictName.Text = "";
                //if (dtDist.Rows.Count > 0)
                //{
                //    hdnDistrict.Value = dtDist.Rows[0]["DistrictID"].ToString();
                //    txtDistrictName.Text = dtDist.Rows[0]["DistName"].ToString();

                //}
                //else
                //{
                //    txtDistrictName.Text = "";
                //}

            }
            catch (Exception)
            {

                throw;
            }
        }
        public string GetIP()
        {
            try
            {
                string ipaddress = string.Empty;
                ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
                if (ipaddress == "" || ipaddress == null)
                    ipaddress = Request.ServerVariables["REMOTE_ADDR"];

                return ipaddress;
            }
            catch (Exception)
            {

                throw;
            }

        }



        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                // BindRequisition(ddlProject.SelectedValue.Trim());
                BindDistrictNames(ddlProject.SelectedItem.Value.Trim());
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void ClearControls()
        {
            //chkrequest.Items.Clear();
            ddlProject.ClearSelection();
            //ddlRequisitionNo.ClearSelection();
            // ddlRequisitionNo.SelectedIndex = 0;
            ddlProject.SelectedIndex = 0;
            // txtDistrictName.Text = "";
            txtconame.Text = "";
            txtPresentDes.Text = "";
            txtPhoneNo.Text = "";
            txtConPhoneNo.Text = "";
            txtEmail.Text = "";
            txtConfirmEmail.Text = "";

        }

        public void ClearPage()
        {
            Response.Redirect("AppointmentofComputerOperator.aspx");

        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                SaveAppointment_CO();
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        public void SaveAppointment_CO()
        {

            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                string Pid = "";
                if (portalUser != null)
                {
                    Pid = portalUser.UserID.ToString();
                }
                Sendmail sm = new Sendmail();
                UsersBAL obj = new UsersBAL();
                Appointment_CO_Params objparams = new Appointment_CO_Params();
                DataTable dt = new DataTable();
                dt.Columns.Add("ProjectID");
                dt.Columns.Add("RequisitionNumber");
                dt.Columns.Add("DistrictID");
                dt.Columns.Add("NameoftheComputerOperator");
                dt.Columns.Add("PresentWorkingDesignation");
                dt.Columns.Add("PhoneNo");
                dt.Columns.Add("ConfirmPhoneNO");
                dt.Columns.Add("Email");
                dt.Columns.Add("ConfirmEmail");
                dt.Columns.Add("CreatedBy");
                dt.Columns.Add("SystemIP");
                string Reqid = "";
                DataRow dr = dt.NewRow();
                dr["ProjectID"] = ddlProject.SelectedValue.Trim();
                dr["RequisitionNumber"] = "";
                dr["DistrictID"] = portalUser.District_ID;
                dr["NameoftheComputerOperator"] = txtconame.Text.Trim();
                dr["PresentWorkingDesignation"] = txtPresentDes.Text.Trim();
                dr["PhoneNo"] = txtPhoneNo.Text.Trim();
                dr["ConfirmPhoneNO"] = txtConPhoneNo.Text.Trim();
                dr["Email"] = txtEmail.Text.Trim();
                dr["ConfirmEmail"] = txtConfirmEmail.Text.Trim();
                dr["CreatedBy"] = portalUser.UserID.ToString().Trim();
                dr["SystemIP"] = GetIP();
                dt.Rows.Add(dr);
                //foreach (ListItem item in chkrequest.Items)
                //{
                //    if (item.Selected)
                //    {
                       
                //    }
                //}
                objparams.ProjectID = ddlProject.SelectedValue.Trim();
                //LAOparams.RequisitionNumber = "";
                objparams.DistrictID = portalUser.District_ID;
                objparams.NameoftheComputerOperator = txtconame.Text.Trim();
                //LAOparams.PresentWorkDesignation = txtdesignation.Text.Trim();
                //LAOparams.PhoneNo = txtmobile.Text.Trim();
                //LAOparams.Conform_PhoneNO = txtconemobile.Text.Trim();
                //LAOparams.E_Mail = txtemail.Text.Trim();
                //LAOparams.Conform_E_Mail = txtConemail.Text.Trim();
                objparams.CreatedBy = portalUser.UserID.ToString().Trim();
                objparams.dt = dt;
                //objparams.ProjectID = ddlProject.SelectedItem.Value.Trim();
                //objparams.RequisitionNumber = "";
                //objparams.DistrictID = hdnDistrict.Value.Trim();
                //objparams.NameoftheComputerOperator = txtconame.Text.Trim();
                //objparams.PresentWorkingDesignation = txtPresentDes.Text.Trim();
                //objparams.PhoneNo = txtPhoneNo.Text.Trim();
                //objparams.ConfirmPhoneNO = txtConPhoneNo.Text.Trim();
                //objparams.Email = txtEmail.Text.Trim();
                //objparams.ConfirmEmail = txtConfirmEmail.Text.Trim();
                //objparams.CreatedBy = portalUser.UserID.ToString().Trim();
                //objparams.SystemIP = GetIP();
                DataTable result = obj.Save_Appointment_CO(objparams);
                if (result.Rows.Count > 0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                    string msg = string.Format(SMSTemplates.Appointments, "DEO", ddlProject.SelectedItem.Text, result.Rows[0]["UserID"].ToString(), "123456");
                    sm.SendMail(txtEmail.Text, "Support@aptonline.in", "Reg-Appointment of DEO for the Project " + ddlProject.SelectedItem.Text, "Dear " + txtconame.Text + ", </br> " + msg, "");

                    // Bind_Appointment_CO(portalUser.ProjectID.ToString().Trim());

                    SendSMSService.Sendmessage(msg, txtPhoneNo.Text.Trim());
                    Bind_Appointment_CO(ddlProject.SelectedValue.ToString(), "");
                    ClearControls();
                   
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Record Insertion Failed','Error');", true);
                    return;
                }

            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','" + ex.Message.ToString() + "','error');", true);
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("AppointmentofComputerOperator.aspx");

        }
        //gridview
        protected void Bind_Appointment_CO(string ProjectID, string DistId)
        {
            try
            {
                DataTable dtRes = new DataTable();
                UsersBAL objBal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                dtRes = objBal.Get_Appointment_CO(ProjectID, hdnDistrict.Value.Trim(), portalUser.UserID);
                if (dtRes.Rows.Count > 0)
                {
                    divgrid.Visible = true;
                    GridAppointment.DataSource = dtRes;
                    GridAppointment.DataBind();
                    //lblMsg.Visible = false;
                    //divContainer.Visible = false;

                }
                else
                {
                    divgrid.Visible = false;
                    //divContainer.Visible = true;
                    GridAppointment.DataSource = dtRes;
                    GridAppointment.DataBind();
                    //lblMsg.Visible = true;
                    //lblMsg.Text = "No Records Found";
                }
            }
            catch (Exception ex)
            {
            }


        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            try
            {
                btnSubmit.Visible = false;
                btnUpdate.Visible = true;
                btnClear.Visible = false;
                GridViewRow row = (GridViewRow)((Button)sender).NamingContainer;
                string AutoId = (row.FindControl("lblID") as Label).Text;
                hdnID.Value = AutoId;
                string projectID = (row.FindControl("lblprojectID") as Label).Text;
                hdnProjectID.Value = projectID;
                string COUserID = (row.FindControl("lblCO_UserID") as Label).Text;
                hdnUserID.Value = COUserID;
                DataTable dt = new DataTable();
                dt = objbal.Fetch_CO(COUserID, AutoId);
                if (dt.Rows.Count > 0)
                {

                    string Pname = dt.Rows[0]["ProjectName"].ToString();
                    string RNumber = dt.Rows[0]["RequisitionNumber"].ToString();
                    ddlProject.Items.Clear();
                    ddlProject.Items.Insert(0, new ListItem(Pname, projectID));
                    //ddlRequisitionNo.Items.Clear();
                    //ddlRequisitionNo.Items.Insert(0, new ListItem(RNumber, RNumber));
                    //txtDistrictName.Text = dt.Rows[0]["DistName"].ToString();
                    txtconame.Text = dt.Rows[0]["NameoftheComputerOperator"].ToString();
                    txtPresentDes.Text = dt.Rows[0]["PresentWorkingDesignation"].ToString();
                    txtPhoneNo.Text = dt.Rows[0]["PhoneNo"].ToString();
                    txtConPhoneNo.Text = dt.Rows[0]["ConfirmPhoneNo"].ToString();
                    txtEmail.Text = dt.Rows[0]["Email"].ToString();
                    txtConfirmEmail.Text = dt.Rows[0]["ConfirmEmail"].ToString();
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void GridAppointment_PreRender(object sender, EventArgs e)
        {
            if (GridAppointment.Rows.Count > 0)
            {
                GridAppointment.UseAccessibleHeader = true;
                GridAppointment.HeaderRow.TableSection = TableRowSection.TableHeader;
                GridAppointment.FooterRow.TableSection = TableRowSection.TableFooter;

            }
        }



        protected void btnDelete_Click(object sender, EventArgs e)
        {
            try
            {

                GridViewRow row = (GridViewRow)((Button)sender).NamingContainer;
                string AutoId = (row.FindControl("lblID") as Label).Text;
               
                string CO_UserID = (row.FindControl("lblCO_UserID") as Label).Text;
                int result = objbal.Delete_CO(CO_UserID, AutoId);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success',' Deleted Successfully','success');", true);
                    BindProjects(hdnDistrict.Value.Trim());
                    divgrid.Visible = false;
                    return;

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed',' Deletion Failed','Error');", true);
                    return;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                UpdateCODetails();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        public void UpdateCODetails()
        {
            try
            {
                btnClear.Enabled = true;
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                DataTable dtNew = new DataTable();
                string Pid = "";
                if (portalUser != null)
                {
                    Pid = portalUser.ProjectID.ToString();
                }

                dtDist = objbal.GetProjectBasedDistricts(Pid);
                if (dtDist.Rows.Count > 0)
                {
                    hdnDistrict.Value = dtDist.Rows[0]["DistrictID"].ToString();
                }
                UsersBAL obj = new UsersBAL();
                Appointment_CO_Params objparams = new Appointment_CO_Params();
                //objparams.ProjectID = ddlProject.SelectedItem.Value.Trim();
                objparams.IDK = hdnID.Value.Trim();
                //objparams.DistrictID = hdnDistrict.Value.Trim();
                //objparams.RequisitionNumber = "";
                objparams.NameoftheComputerOperator = txtconame.Text.Trim();
                objparams.PresentWorkingDesignation = txtPresentDes.Text.Trim();
                objparams.PhoneNo = txtPhoneNo.Text.Trim();
                objparams.ConfirmPhoneNO = txtConPhoneNo.Text.Trim();
                objparams.Email = txtEmail.Text.Trim();
                objparams.ConfirmEmail = txtConfirmEmail.Text.Trim();
                objparams.UpdatedBy = portalUser.UserID.ToString().Trim();
                objparams.SystemIP = GetIP();
                objparams.COUserId = hdnUserID.Value.Trim();
                int result = obj.Update_CO(objparams);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Updated Successfully','success');", true);
                    divgrid.Visible = false;
                    BindProjects(hdnDistrict.Value.Trim());
                    ClearControls();
                    btnSubmit.Visible = true;
                    btnUpdate.Visible = false;
                    btnClear.Visible = true;

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Updation Failed','Error');", true);
                    return;
                }
                //

            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','" + ex.Message.ToString() + "','error');", true);
            }
        }

        protected void ddlRequisitionNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                //BindDistrictNames(ddlRequisitionNo.SelectedValue.Trim());
                //Bind_Appointment_CO(ddlRequisitionNo.SelectedValue.Trim());
            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void ddlProject_SelectedIndexChanged1(object sender, EventArgs e)
        {
            try
            {
                divgrid.Visible = true;
                //try
                //{
                //    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                //    UsersBAL ub = new UsersBAL();
                //    DataSet ads = ub.GET_DEOAppointment_APPNO(ddlProject.SelectedValue.ToString(), portalUser.UserID, "");
                //    if (ads.Tables[0].Rows.Count > 0)
                //    {
                //        chkrequest.DataSource = ads.Tables[0];
                //        chkrequest.DataTextField = "Registration_ID"; //B.IDK,B.RSR_SurveyNo
                //                                                      //lstLandPacel.DataValueField = "IDK";
                //        chkrequest.DataValueField = "Registration_ID";
                //        chkrequest.DataBind();
                //    }
                //}
                //catch (Exception)
                //{

                //    throw;
                //}
                Bind_Appointment_CO(ddlProject.SelectedValue.Trim(), hdnDistrict.Value.Trim());
            }
            catch (Exception ex)
            {

                throw ex;
            }

        }

        protected void GridAppointment_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {

                DropDownList ddlappno = (e.Row.FindControl("ddlreq") as DropDownList);

                HiddenField hdnreq = (e.Row.FindControl("hdnregid") as HiddenField);


                UsersBAL ub = new UsersBAL();
                DataSet ads = ub.GET_DEOAppointment_APPNO(ddlProject.SelectedValue.ToString(), "", "");
                if (ads.Tables[0].Rows.Count > 0)
                {

                    ddlappno.DataSource = ads.Tables[0];
                    ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlappno.DataValueField = "Registration_ID";
                    ddlappno.DataBind();

                    ddlappno.Items.Insert(0, new ListItem("Select", ""));
                    if (hdnreq.Value != "")
                    {
                        ddlappno.SelectedValue = hdnreq.Value;
                    }
                }




            }
        }
    }
}