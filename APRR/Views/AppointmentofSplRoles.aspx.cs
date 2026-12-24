using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class AppointmentofSplRoles : System.Web.UI.Page
    {
        Appendix1Bal objbal = new Appendix1Bal();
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
                        string ProjectID = "", DistID = "", RegistrationID = "";
                        if (portalUser != null)
                        {


                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID.ToString();


                            BindProjects(DistID);
                           
                            #region Dropdownbinding
                            if (Request.QueryString["?enc"] != null)
                            {
                                string Createdbyid = "";
                                string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                                string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                                string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                                RegistrationID = QueryStringparameters[0].Split('=')[1];
                                ProjectID = QueryStringparameters[1].Split('=')[1];
                                ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                                
                             
                            }
                            if (portalUser.ProjectID!="")
                            {
                                Bind_Details(portalUser.ProjectID, "");
                            }
                            #endregion
                          
                        }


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
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectIDSPLCPN_CoLApprovel(did, portalUser.UserID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
             

            }
            catch (Exception)
            {

                throw;
            }
        }



        protected void Bind_Details(string Pid, string Did)
        {
            try
            {

                DataTable dtRes = new DataTable();
                UsersBAL objBal = new UsersBAL();
                dtRes = objBal.Get_SPLCRolesDetails(Pid, hfuserid.Value);
                if (dtRes.Rows.Count > 0)
                {
                    divgrid.Visible = true;
                    foreach (DataRow item in dtRes.Rows)
                    {
                        if (item["Role_ID"].ToString() == "SPLPA")
                        {
                            item["Role_ID"] = "PA";
                        }
                        else   if (item["Role_ID"].ToString() == "SPLSDT")
                        {
                            item["Role_ID"] = "Special Deputy Tahsildar";
                        }
                        else if (item["Role_ID"].ToString() == "SPLSA")
                        {
                            item["Role_ID"] = "Sr.assistant"; 
                        }
                        else if (item["Role_ID"].ToString() == "SPLIOS")
                        {
                            item["Role_ID"] = "Inspector of Surveyor";
                        }
                      
                        else if (item["Role_ID"].ToString() == "SPLDEO")
                        {
                            item["Role_ID"] = "Data Entry Operator";
                        }



                        
                        
                    }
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

        protected void grddisplay_PreRender(object sender, EventArgs e)
        {
            if (grddisplay.Rows.Count > 0)
            {

                grddisplay.UseAccessibleHeader = true;
                grddisplay.HeaderRow.TableSection = TableRowSection.TableHeader;
                grddisplay.FooterRow.TableSection = TableRowSection.TableFooter;

            }
        }
        protected void ddlproject_SelectedIndexChanged1(object sender, EventArgs e)
        {
            try
            {
                UsersBAL ub = new UsersBAL();
                Bind_Details(ddlProjectName.SelectedValue.Trim(), hdnDistrict.Value);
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
           
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("AppointmentofSplRoles.aspx");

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
            ddlProjectName.SelectedIndex = 0;
            //ddlRequisitonNo.SelectedIndex = 0;
            //txtDistrictName.Text = "";
            txtLAOname.Text = "";
            txtdesignation.Text = "";
            txtmobile.Text = "";
            txtconemobile.Text = "";
            txtemail.Text = "";
            txtConemail.Text = "";
            ddlrole.ClearSelection();            //chkrequest.Items.Clear();
          
        }
        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            try
            {
                UsersBAL objBal = new UsersBAL();
                DataTable tRes = objBal.Get_SPLCRolesDetailsRole(ddlProjectName.SelectedValue.ToString(), hfuserid.Value,ddlrole.SelectedValue.ToString());
                if (tRes.Rows.Count>0)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Userid for this role already created','success');", true);
                    return;
                }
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
                dt.Columns.Add("DistID");
                dt.Columns.Add("MandID");
                dt.Columns.Add("VillID");
                dt.Columns.Add("NameOfLAO");
                dt.Columns.Add("PresentWorkDesig");
             
                dt.Columns.Add("PhoneNo");
                dt.Columns.Add("ConfPhoneNo");
                dt.Columns.Add("EMail");
                dt.Columns.Add("ConfEMail");
                dt.Columns.Add("CreatedBy");
                dt.Columns.Add("SystemIP");
                dt.Columns.Add("RequisitionNo");
                dt.Columns.Add("Role_ID");
                dt.Columns.Add("LAO_UserOD");
                string Reqid = "";
                DataRow dr = dt.NewRow();
                dr["ProjectID"] = ddlProjectName.SelectedValue.Trim();
                dr["RequisitionNo"] = "";
                dr["DistID"] = portalUser.District_ID;
                dr["MandID"] = "";
                dr["VillID"] = "";
                dr["NameOfLAO"] = txtLAOname.Text.Trim();
                dr["PresentWorkDesig"] = txtdesignation.Text.Trim();
                dr["PhoneNo"] = txtmobile.Text.Trim();
                dr["ConfPhoneNo"] = txtconemobile.Text.Trim();
                dr["EMail"] = txtemail.Text.Trim();
                dr["ConfEMail"] = txtConemail.Text.Trim();
                dr["CreatedBy"] = portalUser.UserID.ToString().Trim();
                dr["SystemIP"] = GetIP();
                dr["Role_ID"] = ddlrole.SelectedValue.ToString();
                dr["LAO_UserOD"] = "";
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
                LAOparams.ProjectID = ddlProjectName.SelectedValue.Trim();
                //LAOparams.RequisitionNumber = "";
                LAOparams.DistrictID = portalUser.District_ID;
                LAOparams.NameOFLAO = txtLAOname.Text.Trim();
                LAOparams.PresentWorkDesignation = ddlrole.SelectedValue.ToString();
                //LAOparams.PhoneNo = txtmobile.Text.Trim();
                //LAOparams.Conform_PhoneNO = txtconemobile.Text.Trim();
                //LAOparams.E_Mail = txtemail.Text.Trim();
                //LAOparams.Conform_E_Mail = txtConemail.Text.Trim();
                LAOparams.CreatedBy = portalUser.UserID.ToString().Trim();
                //LAOparams.SyatemIP = GetIP();
                DataTable result = obj.Save_AppointmentSPLC(dt, LAOparams);

                if (result.Rows.Count > 0)
                {

                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                    string msg = string.Format(SMSTemplates.Appointments, ddlrole.SelectedItem.Text, ddlProjectName.SelectedItem.Text, result.Rows[0]["UserID"].ToString(), "123456");
                    sm.SendMail(txtemail.Text, "Support@aptonline.in", "Reg-Appointment of "+ ddlrole.SelectedItem.Text + " for the Project " + ddlProjectName.SelectedItem.Text, "Dear " + txtLAOname.Text + ", </br> " + msg, "");
                    //lblRegID.Text = "Your Project ID/ Reference Number is " + result.Rows[0]["ReturnValue"].ToString() + ", Please Note this Number for Future Correspondence";

                    SendSMSService.Sendmessage(msg, txtmobile.Text.Trim());

                    Bind_Details(ddlProjectName.SelectedValue.ToString(), hdnDistrict.Value);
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
    }
}