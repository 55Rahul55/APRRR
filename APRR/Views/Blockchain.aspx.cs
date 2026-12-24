using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Blockchain : System.Web.UI.Page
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

        public void BindProjects()
        {
            try
            {

                DataTable dtDist = new DataTable();
              //  ddlprojectname.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                //if (portalUser != null)
                //{
                //    dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                //    if (dtDist.Rows.Count > 0)
                //    {
                //        ddlprojectname.DataSource = dtDist;
                //        ddlprojectname.DataTextField = "Project_Name"; // ProjectID	Project_Name
                //        ddlprojectname.DataValueField = "ProjectID";
                //        ddlprojectname.DataBind();
                //    }
                //}
               // ddlprojectname.Items.Insert(0, new ListItem("Select", "00"));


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
                    //dtDist = objbal.GET_DRAFTPN_APPNO(ddlprojectname.SelectedItem.Value, hfuserid.Value.Trim(), hdndistid.Value.Trim()).Tables[0];
                    //if (dtDist.Rows.Count > 0)
                    //{
                    //    ddlreqNo.DataSource = dtDist;
                    //    ddlreqNo.DataTextField = "Registration_ID"; // ProjectID	Project_Name
                    //    ddlreqNo.DataValueField = "Registration_ID";
                    //    ddlreqNo.DataBind();
                    //}
                }
                ddlreqNo.Items.Insert(0, new ListItem("Select", "00"));
                ddlreqNo.Items.Insert(1, new ListItem("2023023", "2023023"));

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
                    //dtpin = objbal.Get_PnID_By_Requisition(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedItem.Value.Trim());
                    //ddlpnid.Items.Clear();
                    //if (dtpin.Rows.Count > 0)
                    //{
                    //    string PNId = dtpin.Rows[0]["PNID"].ToString();
                    //    ddlpnid.DataSource = dtpin;
                    //    Session["PNData"] = dtpin;
                    //    ddlpnid.DataTextField = "PNID"; // PNID
                    //    ddlpnid.DataValueField = "PNID";
                    //    ddlpnid.DataBind();
                    //}
                }
                ddlpnid.Items.Insert(0, new ListItem("Select", "00"));
                ddlpnid.Items.Insert(1, new ListItem("PN2023023001", "PN2023023001"));


            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        protected void NewBind_Form6BDetails(string ProjectID, string ReqNo, string PNID, string LandType)
        {
            try
            {

                DataTable dtPub = new DataTable();
                DataSet dspub = new DataSet();
                UsersBAL objBal = new UsersBAL();
                lblextent.Text = "327.34";
                lbldate.Text = "15/04/2021";
                pnlupload.Visible = true;
                //dspub = objBal.New_Get_Form_6BPN(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(), ddlpnid.SelectedValue.Trim(), "1");
                //if (dspub.Tables[0].Rows.Count > 0)
                //{
                //    lblextent.Text = dspub.Tables[0].Rows[0]["PN_Extent"].ToString();
                //    lbldate.Text = dspub.Tables[0].Rows[0]["DateOf_PN"].ToString();
                //    pnlupload.Visible = true;

                //}
                //else
                //{
                //    pnlupload.Visible = false;
                //}
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }


        }
        protected void ddlprojectname_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlprojectname.SelectedValue.ToString() != "00")
                {
                    pnlupload.Visible = false;
                    ddlpnid.Items.Clear();
                    lbldate.Text = "";
                    lblextent.Text = "";
                    BindRequisitionID();
                }
            }
            catch (Exception)
            {

                throw;
            }

        }
        protected void ddlpnid_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlpnid.SelectedValue.ToString() != "00")
                {
                

                    NewBind_Form6BDetails(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(), ddlpnid.SelectedValue.Trim(), "1");
                }
                else
                {
                   
                    lbldate.Text = "";
                    lblextent.Text = "";
                  
                }



            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }

        protected void ddlreqNo_SelectedIndexChanged(object sender, EventArgs e)
        {

            if (ddlreqNo.SelectedValue.ToString() != "00" && ddlpnid.SelectedValue.ToString() != "00")
            {
                ddlpnid.Items.Clear();
                pnlupload.Visible = false;
                NewBindPNID(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim());

            }
            else
            {
              
                pnlupload.Visible = false;
                ddlpnid.Items.Clear();
                lbldate.Text = "";
                lblextent.Text = "";
             
              
            }

        }

        public string savefile(FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlprojectname.SelectedValue.Trim() + "\\" + ddlreqNo.SelectedValue.ToString() + "\\" + ddlpnid.SelectedValue.ToString() + "\\";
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


                pathsave = path + "\\" + ret + dt + ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }
        public void Clear()
        {
            ddlprojectname.ClearSelection();
            ddlreqNo.Items.Clear();
            ddlpnid.Items.Clear();
            lbldate.Text = "";
            lblextent.Text = "";
            filepn.Dispose();
            pnlupload.Visible = false;
        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                if (filepn.HasFile)
                {
                    string res= savefile(filepn);
                    string Navigateurl = QStringEncDecrypt.Encrypt("path=" + res);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Document Posted to Blockchain',
                            icon: 'success'

                        }).then((value) => {

                            window.open('BlockchainCertificate.aspx?" + Navigateurl + "')});", true);
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                    //            title: 'Saved!',
                    //            text: 'Submitted Successfully',
                    //            icon: 'success'

                    //        }).then((value) => {
                   // window.location = '/APRR/Views/BlockchainCertificate.aspx',
                    //            window.open('BlockchainCertificate.aspx');
                    //        });", true);
                    //  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Document Posted to Blockchain','success');", true);
                    //  Clear();
                }
            }
            catch (Exception ex)
            {

               
            }
        }



        public static void GetMD5Hash()
        {
            try
            {
                using (var md = MD5.Create())
                {
                    using (var stream = File.OpenRead("C:\\Users\\APTOL301959\\Downloads\\sss.pdf"))
                    {
                        var res = md.ComputeHash(stream);
                        string hashres = Encoding.Default.GetString(res);
                        StringBuilder sb = new StringBuilder();

                        foreach (byte singlebyte in res)
                        {
                            sb.Append(singlebyte.ToString("x2"));
                        }

                        Console.WriteLine(sb.ToString());
                        Console.ReadLine();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        public static void GetSHA256()
        {
            try
            {
                using (SHA256 sha = SHA256.Create())
                {
                    using (FileStream file = File.OpenRead("C:\\Users\\APTOL301959\\Downloads\\sss.pdf"))
                    {
                        string sharesult = Convert.ToBase64String(sha.ComputeHash(file));
                        Console.WriteLine("SHA 256 HASH");
                        Console.WriteLine(sharesult);
                        Console.ReadLine();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}