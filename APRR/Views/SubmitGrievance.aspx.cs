using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class SubmitGrievance : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //Page.Form.Attributes.Add("enctype", "multipart/form-data");
            //ScriptManager sm = ScriptManageReqBrownDataExistingr.GetCurrent(this);
            //if (sm != null)
            //{
            //    sm.RegisterAsyncPostBackControl(btngenerateOTP);
            //    sm.RegisterAsyncPostBackControl(btnverify);
            //    sm.RegisterAsyncPostBackControl(btnsubmit);
            //}
            if (!IsPostBack)
            {
                Bind_Category();
                Bind_Districts();
                Bind_Marriage_status();
                Bind_Get_Grievance();
            }
        }

        #region Category&Sub-Category
        public void Bind_Category()
        {

            UsersBAL objbal = new UsersBAL();
            DataTable dtcategory = new DataTable();
            ddlcategory.Items.Clear();
            try
            {
                dtcategory = objbal.Get_Caste();
                if (dtcategory.Rows.Count > 0)
                {
                    ddlcategory.DataSource = dtcategory;
                    ddlcategory.DataTextField = "CasteName"; //CategoryID	CategoryName
                    ddlcategory.DataValueField = "CasteID";
                    ddlcategory.DataBind();
                }
                ddlcategory.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        public void Bind_Marriage_status()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtMarriage = new DataTable();
            try
            {
                dtMarriage = objbal.Marriage_Status();
                if (dtMarriage.Rows.Count > 0)
                {
                    ddlMartialstatus.DataSource = dtMarriage;
                    ddlMartialstatus.DataTextField = "MarriageStatus";
                    ddlMartialstatus.DataValueField = "MarriageID";
                    ddlMartialstatus.DataBind();
                }
                ddlMartialstatus.Items.Insert(0, new ListItem("--Select--", "0"));
            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        public void Bind_Get_Grievance()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtGrievance = new DataTable();
            try
            {
                dtGrievance = objbal.Get_Grievance();
                if (dtGrievance.Rows.Count > 0)
                {
                    ddlGrievancetype.DataSource = dtGrievance;
                    ddlGrievancetype.DataTextField = "GrievanceName";  //GrievanceID,GrievanceName
                    ddlGrievancetype.DataValueField = "GrievanceID";
                    ddlGrievancetype.DataBind();
                }
                ddlGrievancetype.Items.Insert(0, new ListItem("--Select--", "0"));
            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        public void Bind_FirstSub_Grievance(string Subcategoryid)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtsubGrievance = new DataTable();
            try
            {
                dtsubGrievance = objbal.Get_Sub_Grievance(Subcategoryid);

                if (dtsubGrievance.Rows.Count > 0)
                {
                    ddlSubgrievanceland.DataSource = dtsubGrievance;
                    ddlSubgrievanceland.DataTextField = "GrievanceSubCategoryName";  //GrievanceSubCategoryID	GrievanceSubCategoryName
                    ddlSubgrievanceland.DataValueField = "ID";
                    ddlSubgrievanceland.DataBind();
                }
                ddlSubgrievanceland.Items.Insert(0, new ListItem("--Select--", "0"));
            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        //public void Bind_SecondSub_Grievance(string Subcategoryid)
        //{
        //    UsersBAL objbal = new UsersBAL();
        //    DataTable dtsesGrievance = new DataTable();
        //    try
        //    {
        //        dtsesGrievance = objbal.Get_Sub_Grievance(Subcategoryid);
        //        if (dtsesGrievance.Rows.Count > 0)
        //        {
        //            ddlsubses.DataSource = dtsesGrievance;
        //            ddlsubses.DataTextField = "GrievanceSubCategoryName";  //GrievanceSubCategoryID	GrievanceSubCategoryName
        //            ddlsubses.DataValueField = "ID";
        //            ddlsubses.DataBind();
        //        }
        //        ddlsubses.Items.Insert(0, new ListItem("--Select--", "0"));
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;

        //    }

        //}

        //public void Bind_ThirdSub_Grievance(string Subcategoryid)
        //{
        //    UsersBAL objbal = new UsersBAL();
        //    DataTable dtRRGrievance = new DataTable();
        //    try
        //    {
        //        dtRRGrievance = objbal.Get_Sub_Grievance(Subcategoryid);
        //        if (dtRRGrievance.Rows.Count > 0)
        //        {
        //            ddlsubRR.DataSource = dtRRGrievance;
        //            ddlsubRR.DataTextField = "GrievanceSubCategoryName";  //GrievanceSubCategoryID	GrievanceSubCategoryName
        //            ddlsubRR.DataValueField = "ID";
        //            ddlsubRR.DataBind();
        //        }
        //        ddlsubRR.Items.Insert(0, new ListItem("--Select--", "0"));
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;

        //    }

        //}

        protected void ddlGrievancetype_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlGrievancetype.SelectedValue=="0"|| ddlGrievancetype.SelectedValue == null)
                {
                    ddlSubgrievanceland.Items.Clear();
                }
                else if (ddlGrievancetype.SelectedValue == "G4")
                {
                    Divsubland.Visible = false;
                    DivGriOthers.Visible = true;
                }
                else
                {
                    Divsubland.Visible = true;
                    Bind_FirstSub_Grievance(ddlGrievancetype.SelectedItem.Value);
                    DivGriOthers.Visible = false;
                }
            }
            catch
            {

            }
        }
        protected void ddlcategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            //Bind_SubCategory_new(ddlcategory.SelectedItem.Value);
        }



        #endregion

        #region District,Mandal,Habitats
        public void Bind_Districts()
        {

            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict.Items.Clear();
            try
            {

                dtDist = objbal.Get_Grievance_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; //DistID	DistName
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("--Select--", "0"));
                //ddlMandal.Items.Insert(0, new ListItem("--Select--", "0"));
                //ddlVillage.Items.Insert(0, new ListItem("--Select--", "0"));
            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        public void Bind_Mandal_new(string DID)
        {

            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlMandal.Items.Clear();
            try
            {

                dtDist = objbal.Get_Grievance_Mandals(DID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlMandal.DataSource = dtDist;
                    ddlMandal.DataTextField = "MandalName";  //MandalID	MandalName
                    ddlMandal.DataValueField = "MandalID";
                    ddlMandal.DataBind();
                }
                ddlMandal.Items.Insert(0, new ListItem("--Select--", "0"));
                //ddlMandal.Items.Insert(0, new ListItem("--Select--", "0"));
                //ddlVillage.Items.Insert(0, new ListItem("--Select--", "0"));
            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        public void Bind_village_new(string DID, string MID)
        {

            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlVillage.Items.Clear();
            try
            {

                dtDist = objbal.Get_Grievance_Habitats(DID, MID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlVillage.DataSource = dtDist;
                    ddlVillage.DataTextField = "HABITATION_NAME";  // HABITATION_ID	HABITATION_NAME
                    ddlVillage.DataValueField = "HABITATION_ID";
                    ddlVillage.DataBind();
                }
                ddlVillage.Items.Insert(0, new ListItem("--Select--", "0"));
                //ddlMandal.Items.Insert(0, new ListItem("--Select--", "0"));
                //ddlVillage.Items.Insert(0, new ListItem("--Select--", "0"));
            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Mandal_new(ddlDistrict.SelectedItem.Value);
        }

        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_village_new(ddlDistrict.SelectedItem.Value, ddlMandal.SelectedItem.Value);
        }


        #endregion


        protected void btngenerateOTP_Click(object sender, EventArgs e)
        {
            if (txtadhar.Text == "" || txtadhar.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Aadhar Number','error');", true);
                return;
            }
            else if (txtadhar.Text.Length != 12 || txtadhar.Text.StartsWith("0"))
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Valid Aadhar Number','error');", true);
                return;
            }
            else if (txtphone.Text == "" || txtphone.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Phone Number','error');", true);
                return;
            }
            else if (txtphone.Text.Length != 10 || txtphone.Text.StartsWith("0") || txtphone.Text.StartsWith("1") || txtphone.Text.StartsWith("2") || txtphone.Text.StartsWith("3")
                || txtphone.Text.StartsWith("4") || txtphone.Text.StartsWith("5"))
            {

                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Valid Phone Number','error');", true);
                txtphone.Text = "";
                return;
            }
            else
            {
                Random randonNumber = new Random();
                string OTP = randonNumber.Next(0, 1000000).ToString("D6");
                HttpContext.Current.Session["OTP"] = OTP;
                string msg = string.Format(SMSTemplates.Verificationcode, OTP);
                SendSMSService.Sendmessage(msg, txtphone.Text.Trim());
                lblmsg.Visible = true;
                lblmsg.Text = "OTP Generated Successfully";
                btngenerateOTP.Visible = false;
                btnverify.Visible = true;
            }

        }

        protected void btnverify_Click(object sender, EventArgs e)
        {
            if (txtadhar.Text == "" || txtadhar.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Please Enter Aadhar Number','error');", true);
                return;
            }
            else if (txtphone.Text == "" || txtphone.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Phone Number','error');", true);
                return;
            }
            else if (txtotp.Text == "" || txtotp.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Received OTP','error');", true);
                return;
            }
            else
            {
                string sentOTP = Session["OTP"].ToString();
                if (sentOTP == txtotp.Text)
                //if (txtotp.Text == "12345")
                {
                    lblverifyMsg.Visible = true;
                    lblverifyMsg.Text = "OTP Verified Successfully";
                    btnverify.Visible = false;
                    divDetails.Visible = true;
                    txtphoneNum.Text = txtphone.Text;
                    txtphoneNum.Enabled = false;
                    txtAdharNum.Text = txtadhar.Text;
                    txtAdharNum.Enabled = false;
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Correct OTP','error');", true);
                    return;
                }
            }

        }


        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd-MM-yyyy");
            string pathsave = "";
            try
            {
                string path = ConfigurationManager.AppSettings["APRRSubmitGrievanceDocs"] + "\\" + dt + "\\";
                if (!Directory.Exists(path))
                {
                    Directory.CreateDirectory(path);
                }

                string fileName = string.Empty;
                if (file.FileName != "")
                {
                    fileName = Path.GetFileNameWithoutExtension(file.FileName);
                    String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");
                    pathsave = path + "\\" + ret + DateTime.Now.ToString("yyyyMMddHHmmssfff") + ".pdf";
                    file.SaveAs(pathsave);
                }
                return pathsave;
            }
            catch (Exception ex)
            {
                LogException logex = new LogException();
                Random rnErrorID = new Random();
                string SC = rnErrorID.Next(102, 999).ToString();
                logex.Log(new StackTrace(ex, true).ToString(), SC, ex.Message.Replace("\n", " "));
            }
            return pathsave;
        }

        public void Validation()
        {
            if (ddlDistrict.SelectedItem.Value == "0" || ddlDistrict.SelectedItem.Value == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Select District','error');", true);
                return;
            }
            if (ddlMandal.SelectedItem.Value == "0" || ddlMandal.SelectedItem.Value == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Select Mandal','error');", true);
                return;
            }
            if (ddlVillage.SelectedItem.Value == "0" || ddlVillage.SelectedItem.Value == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Select Village','error');", true);
                return;
            }
            if (txtname.Text == "" || txtname.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Name','error');", true);
                return;
            }
            if (txtphoneNum.Text == "" || txtphoneNum.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Phone Number','error');", true);
                return;
            }
            if (txtAdharNum.Text == "" || txtAdharNum.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Aadhar Number','error');", true);
                return;
            }
            if (txtVoterid.Text == "" || txtVoterid.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Voter ID','error');", true);
                return;
            }
            //if (txtRationcardno.Text == "" || txtRationcardno.Text == null)
            //{
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter RationCard Number','error');", true);
            //    return;
            //}
            //if (txtAge.Text == "" || txtAge.Text == null)
            //{
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Age','error');", true);
            //    return;
            //}
            if (ddlcategory.SelectedItem.Value == "0" || ddlcategory.SelectedItem.Value == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Select Caste','error');", true);
                return;
            }
            if (ddlMartialstatus.SelectedItem.Value == "0" || ddlMartialstatus.SelectedItem.Value == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Select Martial status','error');", true);
                return;
            }
            if (txtOccupation.Text == "" || txtOccupation.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Occupation','error');", true);
                return;
            }

            if (ddlGrievancetype.SelectedItem.Value == "0" || ddlGrievancetype.SelectedItem.Value == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Select Grievance Category','error');", true);
                return;
            }

            if (ddlGrievancetype.SelectedItem.Value == "G4")
            {
                if (txtGriOthers.Text == "" || txtGriOthers.Text == null)
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Enter Others','error');", true);
                    return;
                }
                else 
                {

                }
            }
            else if (ddlSubgrievanceland.SelectedItem.Value == "0" || ddlSubgrievanceland.SelectedItem.Value == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Select Grievance Sub-Category','error');", true);
                return;
            }
            else
            {

            }

            if (!uploaddoc.HasFile)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Upload Document','error');", true);
                return;
            }
            //if (txtemail.Text == "" || txtemail.Text == null)
            //{
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter E-mail ID','error');", true);
            //    return;
            //}
            //string emailPattern = @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
            /////^ ([a - zA - Z0 - 9_\.\-]) +\@(([a - zA - Z0 - 9\-]) +\.)+([a - zA - Z0 - 9]{ 2,4})+$/
            //Regex regex = new Regex(emailPattern);
            //if (regex.IsMatch(txtemail.Text))
            //{
            //}
            //else { 
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Valid E-mail ID','error');", true);
            //    txtemail.Text = "";
            //    return;
            //}
            //if (ddlproject.SelectedItem.Value == "0" || ddlproject.SelectedItem.Value == null)
            //{
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Select Project','error');", true);
            //    return;
            //}

            //if (ddlsubcategory.SelectedItem.Value == "0" || ddlsubcategory.SelectedItem.Value == null)
            //{
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Select SubCategory','error');", true);
            //    return;
            //}
            //if (txtdescription.Text == "" || txtdescription.Text == null)
            //{
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Description','error');", true);
            //    return;
            //}


            //if (uploaddoc.HasFile)
            //{
            //    string fileextension = Path.GetExtension(uploaddoc.PostedFile.FileName);
            //    if (fileextension != ".pdf")
            //    {

            //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Please Upload Document only in pdf format !','error');", true);
            //        return;
            //    }
            //}
            //else
            //{

            //}


            //if (txtCaptchaCode.Value == "" || txtCaptchaCode.Value == null)
            //{
            //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Captcha','error');", true);
            //    return;
            //}
        }
        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
            try
            {

                Validation();
                if (txtotp.Text != "")
                {
                    if (txtotp.Text == Session["OTP"].ToString())
                    //if (txtotp.Text == "12345")
                    {
                        if (Session["CaptchaImageText"] != null)
                        {
                            string captchac = Session["CaptchaImageText"].ToString().ToUpper();
                            if (this.txtCaptchaCode.Value.ToUpper() == captchac)
                            {
                                if (uploaddoc.HasFile)
                                {
                                    string fileextension = Path.GetExtension(uploaddoc.PostedFile.FileName);
                                    if (fileextension != ".pdf")
                                    {

                                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Please Upload Document only in pdf format !','error');", true);
                                        return;
                                    }
                                    if (txtCaptchaCode.Value == "" || txtCaptchaCode.Value == null)
                                    {
                                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Captcha','error');", true);
                                        return;
                                    }
                                    //if (Session["CaptchaImageText"] != null)
                                    //{
                                    //    string captchac = Session["CaptchaImageText"].ToString().ToUpper();
                                    //    if (this.txtCaptchaCode.Value.ToUpper() != captchac)
                                    //    {
                                    //        txtCaptchaCode.Value = "";
                                    //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Correct Captcha','error');", true);
                                    //        return;
                                    //    }
                                    //}
                                    string filename = Path.GetFileName(uploaddoc.PostedFile.FileName);
                                    string contentType = uploaddoc.PostedFile.ContentType;
                                    using (Stream fs = uploaddoc.PostedFile.InputStream)
                                    {
                                        using (BinaryReader br = new BinaryReader(fs))
                                        {
                                            string path = savefile("", uploaddoc);
                                            if (path != "")
                                            {

                                                UsersBAL obj = new UsersBAL();
                                                Params_SubmitGrievance objparams = new Params_SubmitGrievance();

                                                objparams.AadhaarNo = txtadhar.Text.Trim();
                                                objparams.PhoneNo = txtphone.Text.Trim();
                                                //objparams.District = hdnDist.Value;
                                                objparams.District = ddlDistrict.SelectedItem.Value;
                                                //objparams.Mandal = hdnMandal.Value;
                                                objparams.Mandal = ddlMandal.SelectedItem.Value;
                                                //objparams.Village = hdnvillage.Value;
                                                objparams.Village = ddlVillage.SelectedItem.Value;
                                                objparams.Name = txtname.Text.Trim();
                                                objparams.VoterId = txtVoterid.Text.Trim();
                                                objparams.Rationcard = txtRationcardno.Text.Trim();
                                                objparams.Caste = ddlcategory.SelectedItem.Value;
                                                objparams.Maritalstatus = ddlMartialstatus.SelectedItem.Value;
                                                objparams.Occupation = txtOccupation.Text.Trim();
                                                objparams.Grievancetype = ddlGrievancetype.SelectedValue;
                                                if (objparams.Grievancetype == "G4")
                                                {
                                                    objparams.GrievanceSubType = txtGriOthers.Text.Trim();
                                                }
                                                else
                                                {
                                                    objparams.GrievanceSubType = ddlSubgrievanceland.SelectedValue;
                                                }
                                                objparams.Age = txtAge.Text.Trim();
                                                // objparams.SubCategory = ddlsubcategory.SelectedItem.Value;
                                                //objparams.Discription = txtdescription.Text.Trim();
                                                //objparams.IPAddress = GetIP();
                                                objparams.UploadDocument = path;
                                                objparams.CreatedBy = "Admin";

                                                DataTable result = obj.Insert_SubmitGrievance(objparams);

                                                if (result.Rows[0]["ID"].ToString() == "1")
                                                {
                                                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                                          title: 'Success!',
                                                          text: 'Saved Successfully',
                                                          icon: 'success'
                                                 
                                                      }).then((value) => {
                                                          window.location ='/APRR/Views/SubmitGrievance.aspx';
                                                      });", true);
                                                }
                                                //else if (result.Rows[0]["ID"].ToString() == "2")
                                                //{
                                                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Please Select Other Grievancetype','error');", true);
                                                //    return;
                                                //}
                                                else
                                                {
                                                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                                                    return;
                                                }
                                            }

                                        }
                                    }
                                }//----- Fileupload Close
                            }
                            else
                            {
                                txtCaptchaCode.Value = "";
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Correct Captcha','error');", true);
                                return;
                            }
                        } //----Session OTP  close

                        else
                        {

                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Invalid OTP!','Please enter Valid OTP','error');", true);
                        }
                    }
                }//----- OTP Emptycheck close

            }//----try Close
            catch (Exception ex)
            {
                throw ex;
            }

        }


    }
}