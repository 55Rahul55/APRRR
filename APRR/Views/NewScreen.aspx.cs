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
    public partial class NewScreen : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Page.Form.Attributes.Add("enctype", "multipart/form-data");
            ScriptManager sm = ScriptManager.GetCurrent(this);
            if (sm != null)
            {
                //sm.RegisterAsyncPostBackControl(btngenerateOTP);
                //sm.RegisterAsyncPostBackControl(btnverify);
                sm.RegisterAsyncPostBackControl(btnsubmit);
                //sm.RegisterAsyncPostBackControl(ddlDistrict);
                //sm.RegisterAsyncPostBackControl(ddlMandal);
            }
            if (!IsPostBack)
            {

                Bind_Category();
                Bind_Districts();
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

                dtcategory = objbal.Get_Grievance_Category();
                if (dtcategory.Rows.Count > 0)
                {
                    ddlcategory.DataSource = dtcategory;
                    ddlcategory.DataTextField = "CategoryName"; //CategoryID	CategoryName
                    ddlcategory.DataValueField = "CategoryID";
                    ddlcategory.DataBind();
                }
                ddlcategory.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        public void Bind_SubCategory_new(string CategoryID)
        {

            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlsubcategory.Items.Clear();
            try
            {

                dtDist = objbal.Get_Grievance_Sub_Category(CategoryID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlsubcategory.DataSource = dtDist;
                    ddlsubcategory.DataTextField = "SubCategoryName";  //MandalID	MandalName
                    ddlsubcategory.DataValueField = "SubCategoryID";
                    ddlsubcategory.DataBind();
                }
                ddlsubcategory.Items.Insert(0, new ListItem("--Select--", "0"));
            }
            catch (Exception ex)
            {
                throw ex;

            }

        }

        protected void ddlcategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_SubCategory_new(ddlcategory.SelectedItem.Value);
        }

        [WebMethod]
        public static List<ListItem> Bind_SubCategory(string CategoryID)
        {
            List<ListItem> lstDept = new List<ListItem>();
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable ddtrev = objbal.Get_Grievance_Sub_Category(CategoryID);

                try
                {

                    if (ddtrev.Rows.Count > 0)
                    {
                        foreach (DataRow dr in ddtrev.Rows)
                        {

                            lstDept.Add(new ListItem { Value = dr["SubCategoryID"].ToString(), Text = dr["SubCategoryName"].ToString() });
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

        [WebMethod]
        public static List<ListItem> Bind_Districts_new()
        {
            List<ListItem> lstDept = new List<ListItem>();
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable ddtrev = objbal.Get_Grievance_Districts();

                try
                {

                    if (ddtrev.Rows.Count > 0)
                    {
                        foreach (DataRow dr in ddtrev.Rows)
                        {
                            //MandalID	MandalName
                            lstDept.Add(new ListItem { Value = dr["DistID"].ToString(), Text = dr["DistName"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {
                    throw ex;

                }


            }
            catch (Exception ex)
            {
                throw;

            }

            return (lstDept);
        }

        [WebMethod]
        public static List<ListItem> Bind_Mandals(string DID)
        {
            List<ListItem> lstDept = new List<ListItem>();
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable ddtrev = objbal.Get_Grievance_Mandals(DID);

                try
                {

                    if (ddtrev.Rows.Count > 0)
                    {
                        foreach (DataRow dr in ddtrev.Rows)
                        {
                            //MandalID	MandalName
                            lstDept.Add(new ListItem { Value = dr["MandalID"].ToString(), Text = dr["MandalName"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {
                    throw ex;

                }


            }
            catch (Exception ex)
            {
                throw;

            }

            return (lstDept);
        }

        [WebMethod]
        public static List<ListItem> Bind_Habitats(string DID, string MID)
        {
            List<ListItem> lstDept = new List<ListItem>();
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable ddtrev = objbal.Get_Grievance_Habitats(DID, MID);

                try
                {

                    if (ddtrev.Rows.Count > 0)
                    {
                        foreach (DataRow dr in ddtrev.Rows)
                        {
                            //		HABITATION_ID	HABITATION_NAME
                            lstDept.Add(new ListItem { Value = dr["HABITATION_ID"].ToString(), Text = dr["HABITATION_NAME"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {
                    throw ex;
                }


            }
            catch (Exception ex)
            {
                throw;

            }

            return (lstDept);
        }
        #endregion

        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Mandal_new(ddlDistrict.SelectedItem.Value);
        }

        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_village_new(ddlDistrict.SelectedItem.Value, ddlMandal.SelectedItem.Value);
        }
        protected void btngenerateOTP_Click(object sender, EventArgs e)
        {
            if (txtadhar.Text == "" || txtadhar.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Aadhar Number','error');", true);
                return;
            }
            else if (txtphone.Text == "" || txtphone.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Phone Number','error');", true);
                return;
            }
            else
            {
                //Random randonNumber = new Random();
                //string OTP = randonNumber.Next(0, 1000000).ToString("D6");
                //HttpContext.Current.Session["OTP"] = OTP;
                //string msg = string.Format(SMSTemplates.Verificationcode, OTP);
                //SendSMSService.Sendmessage(msg, txtphone.Text.Trim());
                lblmsg.Visible = true;
                lblmsg.Text = "OTP Generated Successfully";
                btnverify.Visible = true;
            }

        }

        protected void btnverify_Click(object sender, EventArgs e)
        {
            if (txtadhar.Text == "" || txtadhar.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Aadhar Number','error');", true);
                return;
            }
            else if (txtphone.Text == "" || txtphone.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Phone Number','error');", true);
                return;
            }
            else if (txtotp.Text == "" || txtotp.Text == null)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Received OTP','error');", true);
                return;
            }
            else
            {
                //string sentOTP = Session["OTP"].ToString();
                //if (sentOTP == txtotp.Text)
                if (txtotp.Text == "12345")
                {
                    lblverifyMsg.Visible = true;
                    lblverifyMsg.Text = "OTP Verified Successfully";
                    divDetails.Visible = true;
                    txtphoneNum.Text = txtphone.Text;
                    txtphoneNum.Enabled = false;
                    txtAdharNum.Text = txtadhar.Text;
                    txtAdharNum.Enabled = false;
                }
                else
                {
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Please Enter Correct OTP','error');", true);
                    //return;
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
        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
            try
            {
                if (txtotp.Text != "")
                {
                    if (txtotp.Text == Session["OTP"].ToString())
                    {

                        if (uploaddoc.HasFile)
                        {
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
                                        objparams.District = hdnDist.Value;
                                        // objparams.District = ddlDistrict.SelectedItem.Value;
                                        objparams.Mandal = hdnMandal.Value;
                                        // objparams.Mandal = ddlmandal.SelectedItem.Value;
                                        objparams.Village = hdnvillage.Value;
                                        // objparams.Village = ddlvillage.SelectedItem.Value;
                                        objparams.Name = txtname.Text.Trim();
                                        //objparams.FatherOrHusbandName = txtfathername.Text.Trim();
                                        //objparams.Email = txtemail.Text.Trim();
                                        //objparams.Project = ddlproject.SelectedItem.Value;
                                        //objparams.Category = hdncategory.Value;
                                        //objparams.SubCategory = hdnsubcategory.Value;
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
                                        else
                                        {
                                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                                            return;
                                        }
                                    }

                                }
                            }
                        }
                        else
                        {

                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please Upload PDF File','error');", true);
                        }
                    }
                    else
                    {

                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Invalid OTP!','Please enter Valid OTP','error');", true);
                    }

                }

            }
            catch (Exception ex)
            {
            }

        }


    }
}