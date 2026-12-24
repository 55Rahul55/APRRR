using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class ChangeRequest : System.Web.UI.Page
    {
        UsersBAL objBAL = new UsersBAL();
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
                        hfUserid.Value = portalUser.UserID.ToString();
                    }
                }
            }
            catch (Exception)
            {

            }
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = new DataTable();
                ChangeRequestParams CRPParms = new ChangeRequestParams();
                if (fileupload.HasFile)
                {
                    string extension1 = Path.GetExtension(fileupload.PostedFile.FileName);
                    string fileName = Path.GetFileName(fileupload.PostedFile.FileName);
                    int filesize = fileupload.PostedFile.ContentLength;
                    decimal size = Math.Round(((decimal)fileupload.PostedFile.ContentLength / (decimal)1024), 2);
                    if (extension1 == ".pdf" || extension1 == ".jpg" || extension1 == ".jpeg")
                    {

                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Please Upload only PDF/jpg/jpeg !','error');", true);
                        return;
                    }
                    CRPParms.DeptName = ddlDepartment.SelectedItem.Text.Trim();
                    CRPParms.ScreenName = txtScreenName.Text.Trim();
                    CRPParms.ChangeDescription = txtDescription.Text.Trim();
                    CRPParms.Source = txtSource.Text.Trim();
                    string ReqDate = txtReqDate.Text;
                    string reqdate2 = "";
                    if (ReqDate == "" || ReqDate == null)
                    {
                        reqdate2 = DBNull.Value.ToString();
                    }
                    else
                    {
                        string[] reqdate1 = ReqDate.Split('/');
                        reqdate2 = reqdate1[2] + "-" + reqdate1[1] + "-" + reqdate1[0];
                    }
                    CRPParms.Reqdate = reqdate2.Trim();
                    string impdate = txtImpDate.Text;
                    string impdate2 = "";
                    if (impdate == "" || impdate == null)
                    {
                        impdate2 = DBNull.Value.ToString();
                    }
                    else
                    {
                        string[] impdate1 = impdate.Split('/');
                        impdate2 = impdate1[2] + "-" + impdate1[1] + "-" + impdate1[0];
                    }
                    CRPParms.Impdate = impdate2.Trim();
                    CRPParms.ChangesImplented = txtChangesImp.Text.Trim();
                    CRPParms.ImplenetedBy = txtImpBy.Text.Trim();
                    CRPParms.ImagePath = savefile("", fileupload);
                    CRPParms.Created_By = hfUserid.Value.Trim();
                    dt = objBAL.SaveChangerequest(CRPParms);
                    if (dt.Rows[0].ItemArray[0].ToString() == "1")
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/ChangeRequest.aspx';
                        });", true);
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Data Insertion Failed','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Please Select File','error');", true);
                    return;
                }
            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }

        }
        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRRequestDocs"] + filetype + "\\";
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

        //protected void btnClear_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
        //        //            title: 'Warning!',
        //        //            text: 'Are you sure Clear Details',
        //        //            icon: 'warning'

        //        //        }).then((value) => {
        //        //            window.location ='/APRR/Views/ChangeRequest.aspx';
        //        //        });", true);
        //        Response.Redirect("ChangeRequest.aspx");
        //    }
        //    catch (Exception ex)
        //    {

        //        ex.Message.ToString();
        //    }

        //}


    }
}