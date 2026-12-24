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
    public partial class ViewRegDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Page.MaintainScrollPositionOnPostBack = true;
           
                if (!IsPostBack)
                {
                    Bind_DeptType();
                    Bind_Districts();
                   
                    string Regid = Request.QueryString["RegId"].ToString();
                    hdnRegistrationID.Value = Request.QueryString["RegId"].ToString();
                    string Agent = Request.QueryString["Agent"].ToString();

                    string PJName = Request.QueryString["PJName"].ToString();
                    string DeptName = Request.QueryString["DeptName"].ToString();

                    string CtgryName = Request.QueryString["CtgryName"].ToString();

                    ddlDept.SelectedItem.Text = Request.QueryString["DeptName"].ToString();
                    //  ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "GetCatgoryData('" + StatusFlag + "')", true);
                    // ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "GetCatgoryData();", true);
                    // ddlDeptCat.SelectedItem.Text= Request.QueryString["CtgryName"].ToString();


                    string APName = Request.QueryString["APName"].ToString();
                    string Designation = Request.QueryString["Designation"].ToString();

                    string Email = Request.QueryString["Email"].ToString();
                    string Mobile = Request.QueryString["Mobile"].ToString();

                    string DNo_Street = Request.QueryString["DNo_Street"].ToString();
                    string Village = Request.QueryString["Village"].ToString();

                    string District = Request.QueryString["District"].ToString();
                    string Mandal = Request.QueryString["Mandal"].ToString();


                    ddlDistrict.SelectedItem.Text = Request.QueryString["District"].ToString();
                    //ddlmandal.SelectedItem.Text = Request.QueryString["Mandal"].ToString();
                    //ddlvillage.SelectedItem.Text= Request.QueryString["Village"].ToString();

                    string State = Request.QueryString["State"].ToString();
                    string PinCode = Request.QueryString["PinCode"].ToString();

                    string DeptId = Request.QueryString["DeptId"].ToString();

                    string DeptCtgryId = Request.QueryString["DeptCtgryId"].ToString();
                    GetCatgoryData(DeptId);
                    ddlDept.SelectedItem.Value = Request.QueryString["DeptId"].ToString();
                    hdnDept.Value = Request.QueryString["DeptId"].ToString();
                    ddlDeptCat.SelectedItem.Text = Request.QueryString["CtgryName"].ToString();
                    ddlDeptCat.SelectedItem.Value = Request.QueryString["DeptCtgryId"].ToString();
                    hdnDeptCategory.Value = Request.QueryString["DeptCtgryId"].ToString();

                    string DistId = Request.QueryString["DistId"].ToString();
                    GetMandalsData(DistId);
                    ddlDistrict.SelectedItem.Value = Request.QueryString["DistId"].ToString();
                    hdnDistrict.Value = Request.QueryString["DistId"].ToString();
                    ddlmandal.SelectedItem.Text = Request.QueryString["Mandal"].ToString();

                    string MandalId = Request.QueryString["MandalId"].ToString();
                    ddlmandal.SelectedItem.Value = Request.QueryString["MandalId"].ToString();
                    hdnmandal.Value = Request.QueryString["MandalId"].ToString();

                    string VillageId = Request.QueryString["VillageId"].ToString();
                    GetVillageData(DistId, MandalId);
                    ddlvillage.SelectedItem.Text = Request.QueryString["Village"].ToString();
                    ddlvillage.SelectedItem.Value = Request.QueryString["VillageId"].ToString();
                    hdnvillage.Value = Request.QueryString["VillageId"].ToString();
                    string FilePath = Request.QueryString["FilePath"].ToString();

                    FilePath = Regex.Replace(FilePath, @"\\", " ").Split(' ').Last();
                    //FilePath = Regex.Replace(FilePath, @"\\", " ").Split(' ').Length;
                    //int index = FilePath.LastIndexOf(FilePath);
                    //FilePath = FilePath.Length();
                   // lnkFile.Text = FilePath;
                    //lnkFile.Text = Convert.ToString(index);
                    //lnkFile.Visible = true;
                    string PostalAddr = Request.QueryString["PostalAddr"].ToString();
                // txtDeptCategory.Visible = false;

                   string Project_Category = Request.QueryString["Project_Category"].ToString();
                   string Project_SubCategory = Request.QueryString["Project_SubCategory"].ToString();
                  if(Project_SubCategory!="")
                  {
                    divsbuc.Visible = true;
                    if(Project_SubCategory=="1")
                    {
                        ddlsubc.SelectedItem.Text = "State Infrastrecture Project";
                    }
                    else if (Project_SubCategory == "2")
                    {
                        ddlsubc.SelectedItem.Text = "National Highways";
                    }
                    else if (Project_SubCategory == "3")
                    {
                        ddlsubc.SelectedItem.Text = "Railways";
                    }
                    else if (Project_SubCategory == "4")
                    {
                        ddlsubc.SelectedItem.Text = "Industries";
                    }
                    else if (Project_SubCategory == "5")
                    {
                        ddlsubc.SelectedItem.Text = "Energy Projects";
                    }
                    else if (Project_SubCategory == "6")
                    {
                        ddlsubc.SelectedItem.Text = "SEZ";
                    }
                    else if (Project_SubCategory == "7")
                    {
                        ddlsubc.SelectedItem.Text = "Others";
                    }
                    else
                    {
                        ddlsubc.SelectedItem.Text = "--Select--";
                    }
                }
                 else
                 {
                    divsbuc.Visible = false;
                 }
                string Govt_Name_Sec = Request.QueryString["Govt_Name_Sec"].ToString();
                string Govt_Designation= Request.QueryString["Govt_Designation"].ToString();
                string Govt_Mobile_No = Request.QueryString["Govt_Mobile_No"].ToString();
                string Govt_Mail_ID = Request.QueryString["Govt_Mail_ID"].ToString();
                Bind_Departments();
                string Dept_Govt = Request.QueryString["Dept_Govt"].ToString();
                if(Project_Category=="1")
                {
                    ddlprojectc.SelectedItem.Text = "Irrigation Projects";
                }
                else if(Project_Category == "2")
                {
                    ddlprojectc.SelectedItem.Text = "Non-Irrigation Projects";
                }
                else
                {
                    ddlprojectc.SelectedItem.Text = "--Select--";
                }
                
                
                txtsecname.Text = Govt_Name_Sec;
                txtsecdes.Text = Govt_Designation;
                if(Request.QueryString["Dept_Govt"].ToString()=="1")
                {
                    ddldepartment.SelectedItem.Text = "R & B";
                }
                else if(Request.QueryString["Dept_Govt"].ToString() == "2")
                {
                    ddldepartment.SelectedItem.Text = "Revenue";
                }
                else if (Request.QueryString["Dept_Govt"].ToString() == "3")
                {
                    ddldepartment.SelectedItem.Text = "Irrigation";
                }
                else
                {
                    ddldepartment.SelectedItem.Text = "--Select--";
                }


                txtsecemail.Text = Govt_Mail_ID;
                txtsecmobile.Text = Govt_Mobile_No;

                    txtAgentname.Text = Agent;
                    txtprojectName.Text = PJName;
                    txtName.Text = APName;
                    txtemail.Text = Email;

                    txtDesig.Text = Designation;
                    txtstreet.Text = DNo_Street;
                    txtmobile.Text = Mobile;

                    txtpincode.Text = PinCode;
                    txtstate.Text = State;
                    ShowPdfFile();



                
            }
            string objValuess = Request.QueryString["obj"];
        }
        public void ShowPdfFile()
        {
            if (!string.IsNullOrEmpty(Request.QueryString["FilePath"].ToString()))
            {
              
                string PageName = "ViewRegDetails";
                string url = "/APRR/Views/ViewRegDetailsDocs.aspx?" + QStringEncDecrypt.Encrypt(Request.QueryString["FilePath"].ToString().Trim());
                lnkFile.NavigateUrl = url;// + "&PageName=" + PageName;
            }
        }


        public void Bind_Departments()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDept = new DataTable();
            ddldepartment.Items.Clear();
            try
            {
                dtDept = objbal.Get_Departments();
                if (dtDept.Rows.Count > 0)
                {
                    ddldepartment.DataSource = dtDept;
                    ddldepartment.DataTextField = "Dept_Name"; //Dept_Id,Dept_Name
                    ddldepartment.DataValueField = "Dept_Id";
                    ddldepartment.DataBind();

                }
                ddldepartment.Items.Insert(0, new ListItem("--Select--", "0"));
            }
            catch (Exception ex)
            {
                throw ex;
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


        public void ClearControls()
        {
            hdnmandal.Value = "";
            hdnDistrict.Value = "";
            hdnvillage.Value = "";
            txtAgentname.Text = "";
            txtprojectName.Text = "";
            ddlDept.Items.Clear();
            ddlDeptCat.Items.Clear();
            txtName.Text = "";
            txtemail.Text = "";
            txtDesig.Text = "";
            //txtConemail.Text = "";
            txtstreet.Text = "";
            ddlDistrict.Items.Clear();
            ddlvillage.Items.Clear();
            ddlmandal.Items.Clear();
            txtmobile.Text = "";
            //txtconmobile.Text = "";
            txtstate.Text = "";
            txtpincode.Text = "";
            checknote.Checked = false;
            txtotp.Text = "";
            ddlprojectc.Items.Clear();
            ddlsubc.Items.Clear();
            txtsecname.Text = "";
            txtsecdes.Text = "";
            ddldepartment.Items.Clear();
            txtsecemail.Text = "";
            txtsecmobile.Text = "";

        }

        public string GetIP()
        {
            string ipaddress = string.Empty; ;
            ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            if (ipaddress == "" || ipaddress == null)
                ipaddress = Request.ServerVariables["REMOTE_ADDR"];

            return ipaddress;
        }

        public void Bind_Mandal(string District)
        {
            UsersBAL objbal = new UsersBAL();
            District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(District);
                if (dtMandal.Rows.Count > 0)
                {
                    ddlmandal.DataSource = dtMandal;
                    ddlmandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlmandal.DataValueField = "MandalID";
                    ddlmandal.DataBind();
                }
                ddlmandal.Items.Insert(0, new ListItem("--Select--", "0"));
                // ddlmandal.Items.Insert(0, new ListItem("ALL", "00"));
            }
            catch (Exception ex)
            {


            }

        }



        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd-MM-yyyy");
            string pathsave = string.Empty;
            try
            {
                string path = ConfigurationManager.AppSettings["APRRRBRDOCs"] + "\\" + dt + "\\";
                // string path = ConfigurationManager.AppSettings["OTSPDF"] + "\\" + ddlJurisdiction.SelectedValue.ToString();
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


        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                if (fileproject.HasFile)
                {
                    string filename = Path.GetFileName(fileproject.PostedFile.FileName);
                    string contentType = fileproject.PostedFile.ContentType;
                    using (Stream fs = fileproject.PostedFile.InputStream)
                    {
                        using (BinaryReader br = new BinaryReader(fs))
                        {
                            UsersBAL obj = new UsersBAL();
                            UserReg_Params regparams = new UserReg_Params();
                            regparams.RegistrationID = hdnRegistrationID.Value;
                            regparams.Agent_Dept_Name = txtAgentname.Text.Trim();
                            //regparams.Project_Name = txtprojectName.Text.Trim();
                            //regparams.Department_Type_ID = hdnDept.Value;
                            //// string Dept = ddlDept.SelectedItem.Value;
                            //if (ddlDept.SelectedItem.Value == "4")
                            //{
                            //    regparams.Dept_Ctg_Other_Name = txtDeptCategory.Text.Trim();
                            //    regparams.Department_Category_ID = "0";
                            //}
                            //else
                            //{
                            //    regparams.Department_Category_ID = hdnDeptCategory.Value;
                            //    regparams.Dept_Ctg_Other_Name = "";
                            //}
                            regparams.Authorized_Person_Name = txtName.Text.Trim();
                            regparams.Designation = txtDesig.Text.Trim();
                            //regparams.Email = txtemail.Text.Trim();
                            //regparams.Mobile = txtmobile.Text.Trim();
                            regparams.DNo_Street = txtstreet.Text.Trim();
                            regparams.Village = hdnvillage.Value;
                            regparams.Mandal = hdnmandal.Value;
                            //regparams.District = hdnDistrict.Value;
                            regparams.State = txtstate.Text.Trim();
                            regparams.PinCode = txtpincode.Text.Trim();
                            regparams.IPAddress = GetIP();
                            regparams.File_Path = savefile("", fileproject);
                            int size = Convert.ToInt32(Math.Round(((decimal)fileproject.PostedFile.ContentLength / (decimal)1024), 2));
                            regparams.File_Size = size.ToString();

                            DataTable Result = obj.Update_ViewRegDetails(regparams);
                            if (Result.Rows.Count > 0)
                            {
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Updated Successfully','success');", true);
                                //Response.Redirect("Submitted Successfully");

                                ClearControls();
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Updated Successfully','success');", true);
                                ClearControls();
                                return;
                            }
                        }
                    }
                }
                else
                {
                    UsersBAL obj = new UsersBAL();
                    UserReg_Params regparams = new UserReg_Params();
                    regparams.RegistrationID = hdnRegistrationID.Value;
                    regparams.Agent_Dept_Name = txtAgentname.Text.Trim();
                    //regparams.Project_Name = txtprojectName.Text.Trim();
                    //regparams.Department_Type_ID = hdnDept.Value;
                    //// string Dept = ddlDept.SelectedItem.Value;
                    //if (ddlDept.SelectedItem.Value == "4")
                    //{
                    //    regparams.Dept_Ctg_Other_Name = txtDeptCategory.Text.Trim();
                    //    regparams.Department_Category_ID = "0";
                    //}
                    //else
                    //{
                    //    regparams.Department_Category_ID = hdnDeptCategory.Value;
                    //    regparams.Dept_Ctg_Other_Name = "";
                    //}
                    regparams.Authorized_Person_Name = txtName.Text.Trim();
                    regparams.Designation = txtDesig.Text.Trim();
                    //regparams.Email = txtemail.Text.Trim();
                    //regparams.Mobile = txtmobile.Text.Trim();
                    regparams.DNo_Street = txtstreet.Text.Trim();
                    regparams.Village = hdnvillage.Value;
                    regparams.Mandal = hdnmandal.Value;
                    //regparams.District = hdnDistrict.Value;
                    regparams.State = txtstate.Text.Trim();
                    regparams.PinCode = txtpincode.Text.Trim();
                    regparams.IPAddress = GetIP();
                    regparams.File_Path = Request.QueryString["FilePath"].ToString();//savefile("", fileproject);
                    int size = Convert.ToInt32(Math.Round(((decimal)fileproject.PostedFile.ContentLength / (decimal)1024), 2));
                    regparams.File_Size = size.ToString();

                    DataTable Result = obj.Update_ViewRegDetails(regparams);
                    if (Result.Rows.Count > 0)
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Updated Successfully','success');", true);
                        //Response.Redirect("Submitted Successfully");

                        ClearControls();
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Updated Successfully','success');", true);
                        ClearControls();
                        return;
                    }
                }
             
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }

        }

        public void GetMandalsData(string did)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable ddtrev = objbal.Get_Mandal(did);
            ddlmandal.Items.Clear();
            try
            {
                ddtrev = objbal.Get_Mandal(did);
                // DataTable ddtrev = objbal.Get_Mandal(did);
                if (ddtrev.Rows.Count > 0)
                {
                    ddlmandal.DataSource = ddtrev;
                    ddlmandal.DataTextField = "MandalName"; //DistID	DistName	
                    ddlmandal.DataValueField = "MandalID";
                    ddlmandal.DataBind();
                }
                ddlmandal.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }

        }
        //return (lstmandal);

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
        public void GetVillageData(string did, string mid)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable ddtrev = objbal.Get_Village(did, mid);
            //  ddlmandal.Items.Clear();
            try
            {
                ddtrev = objbal.Get_Village(did, mid);
                // DataTable ddtrev = objbal.Get_Mandal(did);
                if (ddtrev.Rows.Count > 0)
                {
                    ddlvillage.DataSource = ddtrev;
                    ddlvillage.DataTextField = "VillageName"; //DistID	DistName	
                    ddlvillage.DataValueField = "VillageID";
                    ddlvillage.DataBind();
                }
                ddlvillage.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }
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

        protected void btnclear_Click(object sender, EventArgs e)
        {
            ClearControls();
        }
        /*Ittadi*/
        public void GetCatgoryData(string DepartmentId)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable ddtrev = objbal.Get_DeptCategory(DepartmentId);
            try
            {
                ddtrev = objbal.Get_DeptCategory(DepartmentId);
                // DataTable ddtrev = objbal.Get_Mandal(did);
                if (ddtrev.Rows.Count > 0)
                {
                    ddlDeptCat.DataSource = ddtrev;
                    ddlDeptCat.DataTextField = "CategoryName"; //DistID	DistName	
                    ddlDeptCat.DataValueField = "CategoryId";
                    ddlDeptCat.DataBind();
                }
                ddlDeptCat.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }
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

        //protected void ddlDept_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    if(ddlDept.SelectedItem.Value == "4")
        //    {
        //        txtDeptCategory.Visible = true;
        //        ddlDeptCat.Visible = false;
        //    }
        //    else
        //    {
        //        ddlDeptCat.Visible = true;
        //        txtDeptCategory.Visible = false;
        //    }
        //}
    }
}