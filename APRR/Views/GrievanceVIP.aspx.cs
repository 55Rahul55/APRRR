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
    public partial class GrievanceRR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                UsersBAL obj = new UsersBAL();
                Params_VIPGrievance objVip = new Params_VIPGrievance();
                objVip.VIPName = txtName.Text.Trim();
                objVip.VIPDesignation = txtdesignation.Text.Trim();
                objVip.VIPOffice = ddlvipffice.SelectedValue.Trim();
                objVip.VIPFullName = txtvipname.Text.Trim();
                objVip.VIPAadhaarNo = txtAadhar.Text.Trim();
                objVip.MobileNo = txtMobileno.Text.Trim();
                objVip.Grievance = txtgrievancetype.Text.Trim();
                if (uploadfile.HasFile)
                {
                    string File_extension = Path.GetExtension(uploadfile.PostedFile.FileName);
                    string File_fileName = Path.GetFileName(uploadfile.PostedFile.FileName);
                    int File_filesize = uploadfile.PostedFile.ContentLength;
                    decimal File_size = Math.Round(((decimal)uploadfile.PostedFile.ContentLength / (decimal)1024), 2);
                    string File_path = ConfigurationManager.AppSettings["GrievanceVIP"];
                    if (File_size > 1024)
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','File Size Should be With in 1MB!','error');", true);
                        return;
                    }

                    if (File_extension.ToLower() == ".pdf" || File_extension.ToLower() == ".jpg")
                    {
                        if (!System.IO.Directory.Exists(File_path))
                        {
                            System.IO.Directory.CreateDirectory(File_path);
                        }

                        File_path = File_path + Path.GetFileName(uploadfile.FileName);
                        uploadfile.SaveAs(File_path);
                        objVip.Updoc = File_path;
                    }
                    else
                    {
                        objVip.Updoc = "";
                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Please Upload only pdf !','error');", true);
                        //return;

                    }
                    DataTable result = obj.InsertVIPGrievance(objVip);

                    if (result.Rows[0]["ID"].ToString() == "1")
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/GrievanceVIP.aspx';
                        });", true);
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                        return;
                    }
                }
            }

            catch (Exception)
            {

                throw;
            }
        }
    }
}