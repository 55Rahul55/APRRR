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
    public partial class AppointmentofDeputyTahsildar : System.Web.UI.Page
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
                    //divContainer.Visible = false;
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string Pid = "";
                        string DistId = "";
                        if (portalUser != null)
                        {
                            //Pid = portalUser.UserID.ToString();
                            Pid = portalUser.ProjectID.ToString();
                            DistId = portalUser.District_ID.ToString();
                            hdnDistrict.Value = portalUser.District_ID.ToString();

                        }
                        //BindProjects(Pid);
                        BindProjectsByDist(DistId);
                        Bind_DeputyTahsildarDetails(portalUser.ProjectID, "");
                        //Bind_TahsildarDetails(Pid);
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
                dtDist = objbal.GetProjectIDForwardedDIOS(SecId,portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProject.DataSource = dtDist;
                    ddlProject.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name   ProjectID Project_Name
                    ddlProject.DataValueField = "ProjectID";
                    ddlProject.DataBind();
                }
                ddlProject.Items.Insert(0, new ListItem("Select Project", ""));
               // ddlRequisitionNo.Items.Insert(0, new ListItem("Select Requisition Number", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindProjectsByDist(string DistId)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlProject.Items.Clear();

                dtDist = objbal.GetProjectIDForwardedDTAH(DistId,portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProject.DataSource = dtDist;
                    ddlProject.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProject.DataValueField = "ProjectID";
                    ddlProject.DataBind();
                }
                ddlProject.Items.Insert(0, new ListItem("Select Project", ""));
                //ddlRequisitionNo.Items.Insert(0, new ListItem("Select Requisition Number", ""));

            }
            catch (Exception)
            {

                throw;
            }
        }
        //new
        public void BindRequisition(string ProjectID)
        {
            try
            {
                //UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                //UsersBAL objbal = new UsersBAL();
                //DataTable dtDist = new DataTable();
                //ddlRequisitionNo.Items.Clear();
                //dtDist = objbal.Get_Requisiton_Requests_By_ProjectIDDUPTAH(ddlProject.SelectedValue.Trim(), portalUser.District_ID);
                //if (dtDist.Rows.Count > 0)
                //{
                //    ddlRequisitionNo.DataSource = dtDist;
                //    ddlRequisitionNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                //    ddlRequisitionNo.DataValueField = "Registration_ID";
                //    ddlRequisitionNo.DataBind();
                //}
                //ddlRequisitionNo.Items.Insert(0, new ListItem("Select Requisition Number", ""));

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
                UsersBAL objbal = new UsersBAL();
                DataTable dtDist = new DataTable();
                dtDist = objbal.GetProjectBasedDistricts(ProjectId);
               // txtDistrictName.Text = "";
                if (dtDist.Rows.Count > 0)
                {
                    hdnDistrict.Value = dtDist.Rows[0]["DistrictID"].ToString();
                  //  txtDistrictName.Text = dtDist.Rows[0]["DistName"].ToString();

                }
                else
                {
                   // txtDistrictName.Text = "";
                }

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
                BindRequisition(ddlProject.SelectedValue.Trim());
                BindDistrictNames(ddlProject.SelectedItem.Value.Trim());
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void ClearControls()
        {
           // chkrequest.Items.Clear();
            ddlProject.ClearSelection();
            //ddlRequisitionNo.ClearSelection();
            ddlProject.SelectedIndex = 0;
           // ddlRequisitionNo.SelectedIndex = 0;
            //txtDistrictName.Text = "";
            txtNameTahsildar.Text = "";
            txtPresentDes.Text = "";
            txtPhoneNo.Text = "";
            txtConPhoneNo.Text = "";
            txtEmail.Text = "";
            txtConfirmEmail.Text = "";

        }

        public void ClearPage()
        {
            Response.Redirect("AppointmentofTahsildar.aspx");

        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                SaveAppointmentDeputyTahsildarDetails();
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void SaveAppointmentDeputyTahsildarDetails()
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
                DataTable dt = new DataTable();
                dt.Columns.Add("ProjectID");
                dt.Columns.Add("RequisitionNumber");
                dt.Columns.Add("DistrictID");
                dt.Columns.Add("NameOfTheDeputyTahsildar");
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
                dr["NameOfTheDeputyTahsildar"] = txtNameTahsildar.Text.Trim();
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
                AppointmentDeputyTahsildar_Params objparams = new AppointmentDeputyTahsildar_Params();
                objparams.ProjectID = ddlProject.SelectedItem.Value.Trim();
                objparams.RequisitionNumber = "";
                //objparams.DistrictID = txtDistrictName.Text.ToString().Trim();
                objparams.DistrictID = hdnDistrict.Value.Trim();
                objparams.NameofDeputyTahsildar = txtNameTahsildar.Text.Trim();
                objparams.PresentWorkDesignation = txtPresentDes.Text.Trim();
                objparams.PhoneNo = txtPhoneNo.Text.Trim();
                objparams.ConfirmPhoneNo = txtConPhoneNo.Text.Trim();
                objparams.EMail = txtEmail.Text.Trim();
                objparams.ConfirmEMail = txtConfirmEmail.Text.Trim();
                objparams.CreatedBy = portalUser.UserID.ToString().Trim();
                objparams.SystemIP = GetIP();
                objparams.dt = dt;
                DataTable result = obj.Save_AppointmentDeputyTahsildarDetails(objparams);
                if (result.Rows.Count > 0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Record Submitted Successfully','success');", true);
                    string msg = string.Format(SMSTemplates.Appointments, "Surveyor", ddlProject.SelectedItem.Text, result.Rows[0]["UserID"].ToString(), "123456");
                    sm.SendMail(txtEmail.Text, "Support@aptonline.in", "Reg-Appointment of Surveyor for the Project " + ddlProject.SelectedItem.Text, "Dear " + txtNameTahsildar.Text + ", </br> " + msg, "");
                    //Bind_DeputyTahsildarDetails(ddlRequisitionNo.SelectedValue.Trim());

                    SendSMSService.Sendmessage(msg, txtPhoneNo.Text.Trim());
                    Bind_DeputyTahsildarDetails(ddlProject.SelectedValue.ToString(), "");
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
            Response.Redirect("AppointmentofTahsildar.aspx");
         

        }
        //Gridview
        protected void Bind_DeputyTahsildarDetails(string ProjectID,string DistId)
        {
            try
            {
                DataTable dtRes = new DataTable();
                UsersBAL objBal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                dtRes = objBal.GetDeputyTahsildarDetails(ProjectID, hdnDistrict.Value,portalUser.UserID);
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
                Button btnEdit = (Button)sender;
                btnEdit.Enabled = false;
                GridViewRow row = (GridViewRow)((Button)sender).NamingContainer;
                
                string AutoId = (row.FindControl("lblID") as Label).Text;
                hdnID.Value = AutoId;
                string projectID = (row.FindControl("lblprojectID") as Label).Text;
                hdnProjectID.Value = projectID;
                string TAHUserId = (row.FindControl("lblDTAHUserID") as Label).Text;
                hdnDTAHUserID.Value = TAHUserId;
                DataTable dt = new DataTable();
                dt = objbal.FetchDeputyTahsildarDetails(TAHUserId,AutoId);
                if (dt.Rows.Count > 0)
                {
                    //ProjectName DistrictID  DistName NameOFLAO   PresentWorkDesignation PhoneNo E_Mail
                    //ddlProject.SelectedItem.Text = dt.Rows[0]["ProjectName"].ToString();
                    //BindProjects(projectID);
                    //[AppointmentOf_Deputy_Tahsildar_GET_Fetch]
                    //ddlProject.Items.FindByText(dt.Rows[0]["ProjectName"].ToString().Trim()).Selected = true;
                    //ddlProject.Text = dt.Rows[0]["ProjectName"].ToString();
                    string Pname = dt.Rows[0]["ProjectName"].ToString();
                    string RNumber = dt.Rows[0]["RequisitionNumber"].ToString();
                    ddlProject.Items.Clear();
                    ddlProject.Items.Insert(0, new ListItem(Pname, projectID));
                    //ddlRequisitionNo.Items.Clear();
                    //ddlRequisitionNo.Items.Insert(0, new ListItem(RNumber, RNumber));
                    //txtDistrictName.Text = dt.Rows[0]["DistName"].ToString();
                    txtNameTahsildar.Text = dt.Rows[0]["NameoftheDeputyTahsildar"].ToString();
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
                string projectID = (row.FindControl("lblprojectID") as Label).Text;
                string TAHUserId = (row.FindControl("lblDTAHUserID") as Label).Text;
                
                int result = objbal.DeleteDeputyTahsildarDetails(TAHUserId,AutoId);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success','Record Deleted Successfully','success');", true);
                    //Bind_DeputyTahsildarDetails(projectID);
                    BindProjects(hdnDistrict.Value.Trim());
                    divgrid.Visible = false;
                    ClearControls();
                    return;
                   
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Record Deletion Failed','Error');", true);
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
                UpdateNewTahsildarDetails();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        public void UpdateNewTahsildarDetails()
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
                AppointmentDeputyTahsildar_Params objparams = new AppointmentDeputyTahsildar_Params();
                //objparams.ProjectID = ddlProject.SelectedItem.Value.Trim();
                objparams.ID = hdnID.Value.Trim();
                //objparams.DistrictID = hdnDistrict.Value.Trim();
                //objparams.RequisitionNumber = "";
                objparams.NameofDeputyTahsildar = txtNameTahsildar.Text.Trim();
                objparams.PresentWorkDesignation = txtPresentDes.Text.Trim();
                objparams.PhoneNo = txtPhoneNo.Text.Trim();
                objparams.ConfirmPhoneNo = txtConPhoneNo.Text.Trim();
                objparams.EMail = txtEmail.Text.Trim();
                objparams.ConfirmEMail = txtConfirmEmail.Text.Trim();
                objparams.UpdatedBy = portalUser.UserID.ToString().Trim();
                objparams.SystemIP = GetIP();
                objparams.DTAHUserID = hdnDTAHUserID.Value.Trim();
                int result = obj.UpdateDeputyTahsildarDetails(objparams);
                if (result > 0)
                {

                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Record Updated Successfully','success');", true);
                    //Bind_DeputyTahsildarDetails(ddlRequisitionNo.SelectedValue.Trim());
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
                //Bind_DeputyTahsildarDetails(ddlRequisitionNo.SelectedValue.Trim());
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
                ////try
                ////{
                ////    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                ////    UsersBAL ub = new UsersBAL();
                ////    DataSet ads = ub.GET_SurveyorAppointment_APPNO(ddlProject.SelectedValue.ToString(), portalUser.UserID, "");
                ////    if (ads.Tables[0].Rows.Count > 0)
                ////    {
                ////        chkrequest.DataSource = ads.Tables[0];
                ////        chkrequest.DataTextField = "Registration_ID"; //B.IDK,B.RSR_SurveyNo
                ////                                                      //lstLandPacel.DataValueField = "IDK";
                ////        chkrequest.DataValueField = "Registration_ID";
                ////        chkrequest.DataBind();
                ////    }
                ////}
                ////catch (Exception)
                ////{

                ////    throw;
                ////}
                Bind_DeputyTahsildarDetails(ddlProject.SelectedValue.Trim(), hdnDistrict.Value.Trim());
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
                DataSet ads = ub.GET_SurveyorAppointment_APPNO(ddlProject.SelectedValue.ToString(), "", "");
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