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
using System.Xml;
using System.Net;
using System.Web.Services;
using BAL;
using DAL;
using System.Diagnostics;
using APRR.Utillities;



namespace APRR.Views
{
    public partial class AppointmentofLAO : System.Web.UI.Page
    {
        string Dvalue = string.Empty;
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
                        string ProjectID = "";
                        string distID = "";
                        if (portalUser != null)
                        {
                            ProjectID = portalUser.UserID.ToString();
                            distID = portalUser.District_ID.ToString();
                            hdnDistrict.Value = portalUser.District_ID.ToString();
                        }
                        BindProjects(distID);
                        if (portalUser.ProjectID!="")
                        {
                            Bind_Details(portalUser.ProjectID, "");
                        }
                       
                        // Bind_Details(ProjectID);
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
      
        public void BindProjects(string did)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                UsersBAL objbal = new UsersBAL();

                DataTable dtDist = new DataTable();
                ddlproject.Items.Clear();

                dtDist = objbal.GetProjectIDForwardedLAO(did,portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlproject.DataSource = dtDist;
                    ddlproject.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlproject.DataValueField = "ProjectID";
                    ddlproject.DataBind();
                }
                ddlproject.Items.Insert(0, new ListItem("Select", "0"));
                //ddlRequisitonNo.Items.Insert(0, new ListItem("Select Registration ID", ""));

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

                DataTable dtDist = new DataTable();
                dtDist = objbal.GetProjectBasedDistricts(ProjectId);
                //txtDistrictName.Text = "";
                if (dtDist.Rows.Count > 0)
                {

                    // ddldistrict.Text= dtDist.Rows[0]["DistName"].ToString();
                    // txtDistrictName.Text = dtDist.Rows[0]["DistName"].ToString();
                    hdnDistrict.Value = dtDist.Rows[0]["DistrictID"].ToString();
                    //Dvalue = hdnDistrict.Value.Trim();

                    // txtDistrictName.Text = dtDist.Rows[0]["DistName"].ToString();
                }




            }
            catch (Exception)
            {

                throw;
            }
        }


        protected void ddlproject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                //divgrid.Visible = true;
                // Bind_Details(ddlproject.SelectedValue);
                // BindRequesition(ddlproject.SelectedValue.Trim());
                BindDistrictNames(ddlproject.SelectedItem.Value);
            }
            catch (Exception)
            {

                throw;
            }
        }

        public string GetIP()
        {
            string ipaddress = string.Empty;
            ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            if (ipaddress == "" || ipaddress == null)
                ipaddress = Request.ServerVariables["REMOTE_ADDR"];

            return ipaddress;
        }


        public void ClearControls()
        {
            ddlproject.SelectedIndex = 0;
            //ddlRequisitonNo.SelectedIndex = 0;
            //txtDistrictName.Text = "";
            txtLAOname.Text = "";
            txtdesignation.Text = "";
            txtmobile.Text = "";
            txtconemobile.Text = "";
            txtemail.Text = "";
            txtConemail.Text = "";
            //chkrequest.Items.Clear();
           
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            try
            {

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string pro = "";
                string ProjectID = "";
                if (portalUser != null)
                {
                    ProjectID = portalUser.UserID.ToString();
                }

                Sendmail sm = new Sendmail();
                UsersBAL obj = new UsersBAL();
                LAO_Params LAOparams = new LAO_Params();
                DataTable dt = new DataTable();
                dt.Columns.Add("ProjectID");
                dt.Columns.Add("RequisitionNumber");
                dt.Columns.Add("DistrictID");
                dt.Columns.Add("NameOFLAO");
                dt.Columns.Add("PresentWorkDesignation");
                dt.Columns.Add("PhoneNo");
                dt.Columns.Add("Conform_PhoneNO");
                dt.Columns.Add("E_Mail");
                dt.Columns.Add("Conform_E_Mail");
                dt.Columns.Add("CreatedBy");
                dt.Columns.Add("SyatemIP");
                string Reqid = "";
                DataRow dr = dt.NewRow();
                dr["ProjectID"] = ddlproject.SelectedValue.Trim();
                dr["RequisitionNumber"] ="";
                dr["DistrictID"] = portalUser.District_ID;
                dr["NameOFLAO"] = txtLAOname.Text.Trim();
                dr["PresentWorkDesignation"] = txtdesignation.Text.Trim();
                dr["PhoneNo"] = txtmobile.Text.Trim();
                dr["Conform_PhoneNO"] = txtconemobile.Text.Trim();
                dr["E_Mail"] = txtemail.Text.Trim();
                dr["Conform_E_Mail"] = txtConemail.Text.Trim();
                dr["CreatedBy"] = portalUser.UserID.ToString().Trim();
                dr["SyatemIP"] = GetIP();
                dt.Rows.Add(dr);
                //foreach (ListItem item in chkrequest.Items)
                //{
                //    if (item.Selected)
                //    {
                //        DataRow dr = dt.NewRow();
                //        dr["ProjectID"]= ddlproject.SelectedValue.Trim();
                //        dr["RequisitionNumber"] = item.Value;
                //        dr["DistrictID"]= portalUser.District_ID;
                //        dr["NameOFLAO"]= txtLAOname.Text.Trim();
                //        dr["PresentWorkDesignation"] = txtdesignation.Text.Trim();
                //        dr["PhoneNo"]= txtmobile.Text.Trim();
                //        dr["Conform_PhoneNO"] = txtconemobile.Text.Trim();
                //        dr["E_Mail"] = txtemail.Text.Trim();
                //        dr["Conform_E_Mail"] = txtConemail.Text.Trim();
                //        dr["CreatedBy"]= portalUser.UserID.ToString().Trim();
                //        dr["SyatemIP"] = GetIP();
                //        dt.Rows.Add(dr);
                //    }
                //}
                LAOparams.ProjectID = ddlproject.SelectedValue.Trim();
                //LAOparams.RequisitionNumber = "";
                LAOparams.DistrictID = portalUser.District_ID;
                LAOparams.NameOFLAO = txtLAOname.Text.Trim();
                //LAOparams.PresentWorkDesignation = txtdesignation.Text.Trim();
                //LAOparams.PhoneNo = txtmobile.Text.Trim();
                //LAOparams.Conform_PhoneNO = txtconemobile.Text.Trim();
                //LAOparams.E_Mail = txtemail.Text.Trim();
                //LAOparams.Conform_E_Mail = txtConemail.Text.Trim();
                LAOparams.CreatedBy = portalUser.UserID.ToString().Trim();
                //LAOparams.SyatemIP = GetIP();
                DataTable result = obj.Save_AppointmentLAO(dt, LAOparams);

                if (result.Rows.Count > 0)
                {

                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                    string msg = string.Format(SMSTemplates.Appointments, "Land Acquisition Officer", ddlproject.SelectedItem.Text, result.Rows[0]["UserID"].ToString(), "123456");
                    sm.SendMail(txtemail.Text, "Support@aptonline.in", "Reg-Appointment of Land Acquisition Officer for the Project "+ ddlproject.SelectedItem.Text, "Dear "+txtLAOname.Text+ ", </br> "+msg, "");
                    //lblRegID.Text = "Your Project ID/ Reference Number is " + result.Rows[0]["ReturnValue"].ToString() + ", Please Note this Number for Future Correspondence";
                   
                    SendSMSService.Sendmessage(msg, txtmobile.Text.Trim());
                 
                    Bind_Details(ddlproject.SelectedValue.ToString(),hdnDistrict.Value);
                    // Label1.Visible = false;
                    ClearControls();
                    return;
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                    return;
                }

            }
            catch (Exception ex)
            {
                // ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','" + ex.Message.ToString() + "','error');", true);
            }
        }


        protected void Bind_Details(string Pid, string Did)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtRes = new DataTable();
                UsersBAL objBal = new UsersBAL();
                dtRes = objBal.Get_LAODetails(Pid, hdnDistrict.Value,portalUser.UserID);
                if (dtRes.Rows.Count > 0)
                {
                    divgrid.Visible = true;
                    // Label1.Visible = false;
                    grddisplay.DataSource = dtRes;
                    grddisplay.DataBind();

                }
                else
                {
                    divgrid.Visible = false;
                    grddisplay.DataSource = dtRes;
                    grddisplay.DataBind();
                    //  Label1.Visible = true;
                    //  Label1.Text = "No Records Found";
                }
            }
            catch (Exception ex)
            {
            }


        }

        public void BindRequesition(string ProjectID)
        {
            //try
            //{
            //    UsersBAL objbal = new UsersBAL();
            //    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            //    DataTable dtDist = new DataTable();
            //    ddlRequisitonNo.Items.Clear();

            //    dtDist = objbal.Get_Requisiton_Requests_By_ProjectID_AssignLAO(ddlproject.SelectedValue, portalUser.District_ID);
            //    if (dtDist.Rows.Count > 0)
            //    {
            //        ddlRequisitonNo.DataSource = dtDist;
            //        ddlRequisitonNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name  
            //        ddlRequisitonNo.DataValueField = "Registration_ID";
            //        ddlRequisitonNo.DataBind();
            //    }
            //    ddlRequisitonNo.Items.Insert(0, new ListItem("Select", ""));


            //}
            //catch (Exception)
            //{

            //    throw;
            //}
        }

        protected void grddisplay_PreRender(object sender, EventArgs e)
        {
            if (grddisplay.Rows.Count > 0)
            {
               
                grddisplay.UseAccessibleHeader = true;
                grddisplay.HeaderRow.TableSection = TableRowSection.TableHeader;
                grddisplay.FooterRow.TableSection = TableRowSection.TableFooter;

            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("AppointmentofLAO.aspx");

        }



        protected void btnDelete_Click(object sender, EventArgs e)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                GridViewRow row = (GridViewRow)((Button)sender).NamingContainer;
                string Unq_UserId = (row.FindControl("lblLAO_UserID") as Label).Text;
                string AutoId = (row.FindControl("lblID") as Label).Text;
                // string projectID = (row.FindControl("lblprojectID") as Label).Text;
                int result = objbal.Delete_AppointmentDetails(Unq_UserId, AutoId);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success','Deleted Successfully','success');", true);
                    BindProjects(portalUser.District_ID.ToString().Trim());
                    ClearControls();
                    divgrid.Visible = false;
                    return;



                }
            }
            catch (Exception ex)
            {

                throw ex;
            }

        }


        protected void btnEdit_Click(object sender, EventArgs e)
        {
            try
            {

                btnsubmit.Visible = false;
                btnUpdate.Visible = true;
                btnClear.Visible = false;
                GridViewRow row = (GridViewRow)((Button)sender).NamingContainer;
                string AutoId = (row.FindControl("lblID") as Label).Text;
                hdnID.Value = AutoId;
                string projectID = (row.FindControl("lblprojectID") as Label).Text;

                string Unq_UserId = (row.FindControl("lblLAO_UserID") as Label).Text;
                hdnUnqUserId.Value = Unq_UserId;
                DataTable dt = new DataTable();
                dt = objbal.FetchLaoDetails(Unq_UserId, AutoId);
                if (dt.Rows.Count > 0)
                {
                    //ProjectName RequisitionNumber	DistrictID	DistName	NameOFLAO	PresentWorkDesignation	PhoneNo	Conform_PhoneNO	E_Mail	Conform_E_Mail
                    string Pname = dt.Rows[0]["ProjectName"].ToString();
                    // string ReqNo = dt.Rows[0]["RequisitionNumber"].ToString();
                    ddlproject.Items.Clear();
                    ddlproject.Items.Insert(0, new ListItem(Pname, projectID));
                    //ddlRequisitonNo.Items.Clear();
                    //ddlRequisitonNo.Items.Insert(0, new ListItem(ReqNo, RequisitionNumber));
                    //txtDistrictName.Text = dt.Rows[0]["DistName"].ToString();
                    txtLAOname.Text = dt.Rows[0]["NameOFLAO"].ToString();
                    txtdesignation.Text = dt.Rows[0]["PresentWorkDesignation"].ToString();
                    txtmobile.Text = dt.Rows[0]["PhoneNo"].ToString();
                    txtconemobile.Text = dt.Rows[0]["Conform_PhoneNO"].ToString();
                    txtemail.Text = dt.Rows[0]["E_Mail"].ToString();
                    txtConemail.Text = dt.Rows[0]["Conform_E_Mail"].ToString();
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
                UpdateNewLAODetails();
            }
            catch (Exception ex)
            {

            }
        }

        public void UpdateNewLAODetails()
        {
            try
            {
                btnClear.Enabled = true;
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtNew = new DataTable();
                DataTable dtDist = new DataTable();
                string pro = "";
                string ProjectID = "";
                string Pid = "";
                if (portalUser != null)
                {
                    ProjectID = portalUser.UserID.ToString();
                    Pid = portalUser.ProjectID.ToString();
                    pro = ddlproject.SelectedValue.Trim();
                }

                UsersBAL obj = new UsersBAL();
                UpdateLAO_Params LAOparams = new UpdateLAO_Params();
                //LAOparams.ProjectID = ddlproject.SelectedValue.Trim();
                LAOparams.IDK = hdnID.Value;
                //LAOparams.DistId = hdnDistrict.Value.Trim();
                //LAOparams.RequisitionNumber = "";
                LAOparams.NameofLAO = txtLAOname.Text.Trim();
                LAOparams.PresentWorkDesignation = txtdesignation.Text.Trim();
                LAOparams.PhoneNO = txtmobile.Text.Trim();
                LAOparams.conform_Phoneno = txtconemobile.Text.Trim();
                LAOparams.E_Mail = txtemail.Text.Trim();
                LAOparams.Conform_E_Mail = txtConemail.Text.Trim();
                LAOparams.Updatedby = portalUser.UserID.ToString().Trim();
                LAOparams.SystemIP = GetIP();
                LAOparams.Unq_UserId = hdnUnqUserId.Value;



                int result = obj.Update_AppointmentLAO(LAOparams);
                if (result > 0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Updated Successfully','success');", true);

                    BindProjects(portalUser.District_ID.ToString().Trim());
                    ClearControls();
                    btnsubmit.Visible = true;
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

        protected void ddlproject_SelectedIndexChanged1(object sender, EventArgs e)
        {
            try
            {
                UsersBAL ub = new UsersBAL();
                ////DataSet ads = ub.GET_LAOAppointment_APPNO(ddlproject.SelectedValue.ToString(), "", "");
                ////if (ads.Tables[0].Rows.Count>0)
                ////{
                ////    chkrequest.DataSource = ads.Tables[0];
                ////    chkrequest.DataTextField = "Registration_ID"; //B.IDK,B.RSR_SurveyNo
                ////                                                  //lstLandPacel.DataValueField = "IDK";
                ////    chkrequest.DataValueField = "Registration_ID";
                ////    chkrequest.DataBind();
                ////}
            }
            catch (Exception)
            {

                throw;
            }
            Bind_Details(ddlproject.SelectedValue.Trim(), hdnDistrict.Value);
        }

        protected void grddisplay_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
              
                DropDownList ddlappno = (e.Row.FindControl("ddlreq") as DropDownList);

                HiddenField hdnreq= (e.Row.FindControl("hdnregid") as HiddenField);


                UsersBAL ub = new UsersBAL();
                DataSet ads = ub.GET_LAOAppointment_APPNO(ddlproject.SelectedValue.ToString(),"","");
                if (ads.Tables[0].Rows.Count > 0)
                {
                    
                        ddlappno.DataSource = ads.Tables[0];
                        ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlappno.DataValueField = "Registration_ID";
                        ddlappno.DataBind();
                    
                    ddlappno.Items.Insert(0, new ListItem("Select", ""));
                    if (hdnreq.Value!="")
                    {
                        ddlappno.SelectedValue = hdnreq.Value;
                    }
                }
           
              


            }
        }

        protected void btntag_Click(object sender, EventArgs e)
        {

        }
    }
}



