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
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace APRR.Views
{
    public partial class BrownDataEntryNew : System.Web.UI.Page
    {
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


                        //divDetails.Visible = false;
                        //divSPCol.Visible = false;
                        //divLAO.Visible = false;


                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        hfSignEnable.Value = ConfigurationManager.AppSettings["SignEnable"].ToString();
                        string ProjectID = "", DistID = "";
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            DistID = portalUser.District_ID;
                        }
                        Bind_DeptType();
                        Bind_Districts();

                    }



                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void Bind_DeptType()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDept = new DataTable();
            ddlDept.Items.Clear();
            try
            {

                dtDept = objbal.Get_DeptType();
                if (dtDept.Rows.Count > 0)
                {
                    ddlDept.DataSource = dtDept;
                    ddlDept.DataTextField = "DepartmentName"; //DepartmentId	DepartmentName	
                    ddlDept.DataValueField = "DepartmentId";
                    ddlDept.DataBind();
                }
                ddlDept.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            catch (Exception ex)
            {


            }

        }

        public void Bind_Districts()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            catch (Exception ex)
            {


            }

        }

        #region comment

        [WebMethod]
        public static List<ListItem> GetMandals(string did)
        {
            List<ListItem> lstmandal = new List<ListItem>();
            string jsonResult = "";
            try
            {

                UsersBAL objbal = new UsersBAL();
                DataTable ddtrev = objbal.Get_Mandal(did);

                try
                {

                    if (ddtrev.Rows.Count > 0)
                    {
                        foreach (DataRow dr in ddtrev.Rows)
                        {
                            lstmandal.Add(new ListItem { Value = dr["MandalID"].ToString(), Text = dr["MandalName"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {


                }


            }
            catch (Exception ex)
            {
                throw;

            }

            return (lstmandal);
        }

        [WebMethod]
        public static List<ListItem> GetVillage(string did, string mid)
        {
            List<ListItem> lstmandal = new List<ListItem>();
            string jsonResult = "";
            try
            {

                UsersBAL objbal = new UsersBAL();
                DataTable ddtrev = objbal.Get_Village(did, mid);

                try
                {

                    if (ddtrev.Rows.Count > 0)
                    {
                        foreach (DataRow dr in ddtrev.Rows)
                        {
                            lstmandal.Add(new ListItem { Value = dr["VillageID"].ToString(), Text = dr["VillageName"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {


                }


            }
            catch (Exception ex)
            {
                throw;

            }

            return (lstmandal);
        }

        [WebMethod]
        public static List<ListItem> GetDeptCategory(string DepartmentId)
        {
            List<ListItem> lstDept = new List<ListItem>();
            string jsonResult = "";
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable ddtrev = objbal.Get_DeptCategory(DepartmentId);

                try
                {

                    if (ddtrev.Rows.Count > 0)
                    {
                        foreach (DataRow dr in ddtrev.Rows)
                        {

                            lstDept.Add(new ListItem { Value = dr["CategoryId"].ToString(), Text = dr["CategoryName"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {


                }


            }
            catch (Exception ex)
            {
                throw;

            }

            return (lstDept);
        }


        #endregion

        protected void btnAPTSPCol_Click(object sender, EventArgs e)
        {
            try
            {
                divSPCol.Visible = true;
                // divLAO.Visible = false;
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
        public string savefile(FileUpload file, string typ, string pid)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRSIALetter"] + pid + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                string ext = Path.GetFileNameWithoutExtension(file.FileName);
                string ty = Path.GetExtension(file.FileName);
                String ret = Regex.Replace(ext.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + typ + "_" + ret + dt + ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }
        public void AppointmentofSPLcoll(string Pid)
        {
            RequestsBAL rbal = new RequestsBAL();
            try
            {
                string gonumber = txtgonumber.Text;
                string godate = "";
                string gopath = savefile(filego, "SPL_Collector_GO", Pid);
                string name = txtsplcollname.Text;
                string phnno = txtphonenumber.Text;
                string email = txtEmailID.Text;
                string[] godatesplit = txtgodate.Text.Split('/');

                if (godatesplit != null && godatesplit.Length > 0)
                {
                    godate = godatesplit[2] + "-" + godatesplit[1] + "-" + godatesplit[0];
                }
                bool res = rbal.UpdateSplColBrowndata(gonumber, godate, gopath, name, phnno, email, Pid, "", hfuserid.Value);
                if (res)
                {
                    DataSet sds = rbal.GetSplcollectorDetails(Pid, "");
                    Sendmail sm = new Sendmail();
                    string msg = string.Format(SMSTemplates.Appointments, "Special Collector", txtprojectName.Text, sds.Tables[0].Rows[0]["SPL_Col_UserID"].ToString(), "123456");
                    sm.SendMail(txtEmailID.Text, "Support@aptonline.in", "Reg-Appointment of Special Collector for the Project " + txtprojectName.Text, "Dear " + txtsplcollname.Text + ", </br> " + msg, "");
                    ////lblRegID.Text = "Your Project ID/ Reference Number is " + result.Rows[0]["ReturnValue"].ToString() + ", Please Note this Number for Future Correspondence";

                    SendSMSService.Sendmessage(msg, txtphonenumber.Text.Trim());
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //            title: 'Saved!',
                    //            text: 'Submitted Successfully',
                    //            icon: 'success'

                    //        }).then((value) => {
                    //            window.location ='ColReqRpt.aspx';
                    //        });", true);

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Failed to Appoint Spl.Collector','error');", true);
                }
            }
            catch (Exception ex)
            {


            }
        }
        public string saveSIAfile(FileUpload file, string typ, string regid, string PID)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRSIALetter"] + PID + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                string ext = Path.GetFileNameWithoutExtension(file.FileName);
                string ty = Path.GetExtension(file.FileName);
                String ret = Regex.Replace(ext.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + typ + "_" + ret + dt + ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {

                #region " Project Details "

                UsersBAL obj = new UsersBAL();
                UserReg_Params regparams = new UserReg_Params();

                regparams.Agent_Dept_Name = txtAgentname.Text.Trim();
                regparams.Project_Name = txtprojectName.Text.Trim();
                regparams.Department_Type_ID = hdnDept.Value;

                if (ddlDept.SelectedItem.Value == "4")
                {
                    regparams.Dept_Ctg_Other_Name = txtDeptCategory.Text.Trim();
                    regparams.Department_Category_ID = "0";
                }
                else
                {
                    regparams.Department_Category_ID = hdnDeptCategory.Value;
                    regparams.Dept_Ctg_Other_Name = "";
                }
                regparams.Authorized_Person_Name = txtName.Text.Trim();
                regparams.Designation = "";// txtDesig.Text.Trim();
                regparams.Email = "";// txtConemail.Text.Trim();
                regparams.Mobile = "9999999999";// txtconmobile.Text.Trim();
                regparams.DNo_Street = "";// txtstreet.Text.Trim();
                regparams.Village = hdnvillage.Value;
                // regparams.Village = ddlvillage.SelectedItem.Value;
                regparams.Mandal = hdnmandal.Value;
                // regparams.Mandal = ddlmandal.SelectedItem.Value;
                regparams.District = hdnDistrict.Value;
                // regparams.District = ddlDistrict.SelectedItem.Value;
                regparams.State = "Andhra pradesh";// txtstate.Text.Trim();
                regparams.PinCode = "";// txtpincode.Text.Trim();
                regparams.IPAddress = GetIP();
                regparams.File_Path = "0";// path;
                //int size = Convert.ToInt32(Math.Round(((decimal)fileproject.PostedFile.ContentLength / (decimal)1024), 2));
                regparams.File_Size = "0";// size.ToString();
                regparams.Project_Category = ddlprojectc.SelectedValue.Trim();
                if (ddlprojectc.SelectedValue == "2")
                {
                    regparams.Project_Sub_Category = ddlsubc.SelectedValue.Trim();
                }
                else
                {
                    regparams.Project_Sub_Category = DBNull.Value.ToString();
                }

                regparams.Govt_Name_Sec = "";// txtsecname.Text.Trim();
                regparams.Govt_Designation = "";// txtsecdes.Text.Trim();
                regparams.Govt_Mail_ID = "";// txtsecemail.Text.Trim();
                regparams.Govt_Confirm_Mail = "";// txtsecconemail.Text.Trim();
                regparams.Govt_Mobile_No = "";// txtsecmobile.Text.Trim();
                regparams.Govt_Confirm_Mobile = "";//  txtsecconmobile.Text.Trim();
                regparams.Department = "0";//  ddldepartment.SelectedValue.Trim();

                DataTable result = obj.Save_UserRegistration(regparams);
                if (result.Rows.Count > 0)
                {
                    string regid = result.Rows[0]["ReturnValue"].ToString();
                    RequestsBAL rbal = new RequestsBAL();
                    rbal.UpdateApproverejectstatusSUP("7", regid, "May Be Approved", hfuserid.Value, "");
                    rbal.UpdateApproverejectstatusJoint("8", regid, "May Be Approved", hfuserid.Value, "");

                    //string Browndata_Sub_Flag = "Y";

                    rbal.UpdateApproverejectstatus("3", regid, "Approved", hfuserid.Value, "", "Y");

                    rbal.UpdateBrownDataFlag(regid, hfuserid.Value.Trim(), "Y", "Y");


                    if (rdsia.SelectedValue == "1")
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                        SIAExemption_Params objparams = new SIAExemption_Params();
                        objparams.ProjectId = regid;
                        objparams.ApplicationNumber = "";
                        objparams.UploadLetterForSIAExemption = saveSIAfile(FileExeemption, "SIAExeemption", "", regid);
                        objparams.Remarks = "SIA Excempted by Super Admin";
                        objparams.SystemIP = GetIP();
                        objparams.CreatedBy = portalUser.UserID.ToString();
                        objparams.UpdatedBY = "";
                        objparams.UpdatedDate = "";
                        int resultsia = obj.SaveSIAExemption(objparams);

                    }
                    if (rdsplcoll.SelectedValue.ToString() == "Y")
                    {
                        AppointmentofSPLcoll(regid);
                    }

                    //  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                title: 'Saved!',
                                text: 'Submitted Successfully',
                                icon: 'success'

                            }).then((value) => {
                                window.location ='BrownDataEntryNew.aspx';
                            });", true);

                    //lblRegID.Text = "Your Project ID/ Reference Number is " + result.Rows[0]["ReturnValue"].ToString() + ", Please Note this Number for Future Correspondence";
                    //string msg = string.Format(SMSTemplates.ReferenceNo, txtprojectName.Text.Trim(), result.Rows[0]["ReturnValue"].ToString());
                    //string refnumber = result.Rows[0]["ReturnValue"].ToString();
                    //Session["RefNumber"] = refnumber;
                    //SendSMSService.Sendmessage(msg, txtconmobile.Text.Trim());

                    //ClearControls();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                    return;
                }

                #endregion


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Redirect("/APRR/Views/BrownDataEntryNew.aspx");
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}