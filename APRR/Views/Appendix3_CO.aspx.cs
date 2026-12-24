using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Appendix3_CO : System.Web.UI.Page
    {
        AppendixBAL Abl = new AppendixBAL();
        //string ProjID = "";
        //string ProjectName = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["LoginUserName"] == null)
            {
                Response.Redirect("/APRR/Views/Login.aspx");
            }
            else
            {


                if (!IsPostBack)
                {

                    string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                    string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                    string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                    if (QueryStringparameters != null)
                    {
                        string[] ary = QueryStringparameters[0].Split('|');
                        txtProjId.Text = ary[0];
                        txtProjectName.Text = ary[1];
                    }
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    //string ProjectID = "";
                    //if (portalUser != null)
                    //{
                    //    ProjectID = portalUser.UserID.ToString();
                    //}
                    #region " Check Submission Flag "
                    Appendix1Bal objbal = new Appendix1Bal();
                    DataTable dtDetails = new DataTable();
                    dtDetails = objbal.GetAppendixDetailsSubmissionFlag(txtProjId.Text);
                    string SubmissionFlag = "";
                    //btnSave.Enabled = true;
                    //btnSubmit.Enabled = true;
                    if (dtDetails.Rows.Count > 0)
                    {
                        SubmissionFlag = dtDetails.Rows[0]["Final_Submission_Flag"].ToString().Trim();
                        if (SubmissionFlag == "Y")
                        {
                            //btnSave.Enabled = false;
                            //btnSubmit.Enabled = false;
                        }
                    }
                    #endregion
                    Get_Appendix3_Details();

                }
            }

        }
        //public void BindProjectName()
        //{
        //    try
        //    {
        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //        if (portalUser != null)
        //        {
        //            AppendixBAL abl = new AppendixBAL();
        //            DataTable dt = abl.GetProjectNameAndDeptNameBAL(portalUser.UserID.ToString().Trim());
        //            if (dt.Rows.Count > 0)
        //            {
        //                txtProjectName.Text = dt.Rows[0]["Project_Name"].ToString();
        //            }
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        public void Get_Appendix3_Details()
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    AppendixBAL abl = new AppendixBAL();
                    DataTable dt = abl.Get_Appendix3_Details_BAL(txtProjId.Text);
                    if (dt.Rows.Count > 0)
                    {
                        txtProjectName.Text = dt.Rows[0]["NameOfProject"].ToString();
                        txtDepartmentletterNo.Text = dt.Rows[0]["DeptLetterNo"].ToString();
                        txtEstimatedcostofProject.Text = dt.Rows[0]["EstimatedCostOfProject"].ToString();
                        txtDate.Text = Convert.ToDateTime(dt.Rows[0]["Date"]).ToString("dd/MM/yyyy");
                    }
                    else
                    {
                        //BindProjectName();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        //public static int save()
        //{
        //    int res = 0;
        //    try
        //    {
        //        AppendixBAL abl = new AppendixBAL();
        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //        string projectName = txtProjectName.Text;
        //        string deptletter = txtDepartmentletterNo.Text;
        //        decimal estcost = Convert.ToDecimal(txtEstimatedcostofProject.Text);
        //        DateTime? date = DateTime.ParseExact(txtDate.Text, "dd/MM/yyyy", null);
        //        IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
        //        string sysip = ip.AddressList[0].ToString();
        //        res = 0; //abl.InsertAppendix3BAL(projectName, deptletter, date, estcost, portalUser.UserID.ToString().Trim(), System.DateTime.Now, sysip);
        //                 //if (res == 1)
        //                 //{
        //                 //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Saved Successfully','success');", true);
        //                 //    ClearControlls();
        //                 //}
        //                 //else
        //                 //{
        //                 //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Details Not Saved','error');", true);
        //                 //}
        //        return res;
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //protected void btnSave_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        AppendixBAL abl = new AppendixBAL();
        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //        string projectName = txtProjectName.Text;
        //        string deptletter = txtDepartmentletterNo.Text;
        //        decimal estcost = Convert.ToDecimal(txtEstimatedcostofProject.Text);
        //        DateTime? date = DateTime.ParseExact(txtDate.Text, "dd/MM/yyyy", null);
        //        IPHostEntry ip = Dns.GetHostEntry(Dns.GetHostName().ToString());
        //        string sysip = ip.AddressList[0].ToString();
        //        int res = abl.InsertAppendix3BAL(projectName, deptletter, date, estcost, portalUser.UserID.ToString().Trim(), System.DateTime.Now, sysip);
        //        if (res == 1)
        //        {
        //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Saved Successfully','success');", true);
        //            //ClearControlls();
        //        }
        //        else
        //        {
        //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Details Not Saved','error');", true);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        public void ClearControlls()
        {
            txtDate.Text = "";
            txtDepartmentletterNo.Text = "";
            txtEstimatedcostofProject.Text = "";
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            //Response.Redirect("/APRR/Views/Appendix2_CO.aspx");
            string url = "/APRR/Views/Appendix2_CO.aspx?" + QStringEncDecrypt.Encrypt(
                txtProjId.Text + "|" + txtProjectName.Text);
            Response.Redirect(url, true);
        }

        //protected void btnSubmit_Click(object sender, EventArgs e)
        //{
        //    AppendixBAL abl = new AppendixBAL();
        //    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //    if (portalUser != null)
        //    {
        //        DataTable dt = abl.UpdateAppendix3FinalSubBAL(portalUser.UserID.ToString().Trim());
        //        if (dt.Rows.Count > 0)
        //        {
        //            if (dt.Rows[0]["ID"].ToString() == "1")
        //            {
        //                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Submited!','Details Submited Successfully','success');", true);
        //            }
        //            else if (dt.Rows[0]["ID"].ToString() == "2")
        //            {
        //                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save & Continue in Appendix-I(A)','error');", true);
        //            }
        //            else if (dt.Rows[0]["ID"].ToString() == "3")
        //            {
        //                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save & Continue in Appendix-II','error');", true);
        //            }
        //            else if (dt.Rows[0]["ID"].ToString() == "4")
        //            {
        //                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please fill and click on Save & Continue in Appendix-III','error');", true);
        //            }
        //        }
        //    }

        //}
    }
}