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
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class AdminPanel : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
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


                        divDetails.Visible = false;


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
                        BindProjects();



                        //BindAppendix1ADetails(ProjectID);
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
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                //dtDist = objbal.GetProjects(ProjectID); //
                dtDist = objbal.GetProjectsAdmin();
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID	Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void BindRequestReport()
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string DistId = portalUser.District_ID.ToString();
                DataTable dt = new DataTable();
                Appendix1Bal objbal = new Appendix1Bal();

                dt = objbal.GetDetailsByProjectID(ddlProjectName.SelectedItem.Value.Trim());
                
                if (dt.Rows.Count > 0)
                {
                    grdReqReport.DataSource = dt;
                    grdReqReport.DataBind();

                }
                else
                {
                    grdReqReport.DataSource = dt;
                    grdReqReport.DataBind();
                    grdReqReport.UseAccessibleHeader = true;
                    grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception ex)
            {
            }


        }

        protected void grdReqReport_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (grdReqReport.Rows.Count > 0)
                {
                    grdReqReport.UseAccessibleHeader = true;
                    grdReqReport.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdReqReport.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }
            
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                divDetails.Visible = false;
                if (ddlProjectName.SelectedIndex>0)
                {
                    divDetails.Visible = true;

                    BindRequestReport();

                    divPN.Visible = true;
                    divDD.Visible = false;
                    divAward.Visible = false;

                    btnPN.Style["background-color"] = "#043860";
                    btnDD.Style["background-color"] = "#216599";
                    btnAward.Style["background-color"] = "#216599";

                    divSIA.Visible = false;
                    divSIANot.Visible = false;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }


        public string savefile(string filetype, FileUpload file)
        {
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["Appendix1Docs"] + ddlProjectName.SelectedValue.Trim() + "\\AdminPanel\\" + filetype + "\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }
        public string GetIP()
        {
            string ipaddress = string.Empty; ;
            ipaddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            if (ipaddress == "" || ipaddress == null)
                ipaddress = Request.ServerVariables["REMOTE_ADDR"];

            return ipaddress;
        }

        #region " PN "

        protected void btnPN_Click(object sender, EventArgs e)
        {
            try
            {
                divPN.Visible = true;
                divDD.Visible = false;
                divAward.Visible = false;

                btnPN.Style["background-color"] = "#043860";
                btnDD.Style["background-color"] = "#216599";
                btnAward.Style["background-color"] = "#216599";

                divSIA.Visible = false;
                divSIANot.Visible = false;
                rdsia.ClearSelection();

            }
            catch (Exception)
            {

                throw;
            }
        }
        #endregion


        #region " DD "
        protected void btnDD_Click(object sender, EventArgs e)
        {
            try
            {
                divPN.Visible = false;
                divDD.Visible = true;
                divAward.Visible = false;

                btnPN.Style["background-color"] = "#216599";
                btnDD.Style["background-color"] = "#043860";
                btnAward.Style["background-color"] = "#216599";

                BindDocType();

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDocType()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlSelecrDocName.Items.Clear();
                dtDist = objbal.GetDocTypeAG();
                if (dtDist.Rows.Count > 0)
                {
                    ddlSelecrDocName.DataSource = dtDist;
                    ddlSelecrDocName.DataTextField = "Patta_Type"; //id Patta_Type
                    ddlSelecrDocName.DataValueField = "id";
                    ddlSelecrDocName.DataBind();
                }
                //ddlSelecrDocName.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            try
            {
               

                if (ViewState["Docs"] == null)
                {
                    DataTable dt1 = new DataTable();
                    dt1.Columns.AddRange(new DataColumn[5] { new DataColumn("DocID"), new DataColumn("DocName"), new DataColumn("DocPath")
                                                            , new DataColumn("DocNo"), new DataColumn("DocDate")});

                    ViewState["Docs"] = dt1;
                }

                DataTable dtspace = new DataTable();
                DataTable dt = (DataTable)ViewState["Docs"];
                if (dt != null && dt.Rows.Count > 0)
                {
                    bool itemExists = false;
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                        {
                            if (dt.Rows[intdex]["DocID"].ToString().Trim().ToUpper() == ddlSelecrDocName.SelectedValue.Trim().ToUpper())
                            {
                                itemExists = true;
                                break;
                            }
                        }
                    }

                    if (itemExists)
                    {
                        string script = "alert('Document Already Uploaded');";
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "ServerControlScript", script, true);
                    }
                    else
                    {
                        string docpath = "";
                        if (flDoc.HasFile)
                        {
                            docpath = savefile("DD\\Docs\\1A\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
                        }

                        dt.Rows.Add(ddlSelecrDocName.SelectedValue, ddlSelecrDocName.SelectedItem.Text, docpath, txtDocNo.Text, txtDocDate.Text);
                        ViewState["Docs"] = dt;
                        gvDocs.DataSource = dt;
                        gvDocs.DataBind();
                    }
                }
                else
                {
                    string docpath = "";
                    if (flDoc.HasFile)
                    {
                        docpath = savefile("DD\\Docs\\1A\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
                    }

                    dt.Rows.Add(ddlSelecrDocName.SelectedValue, ddlSelecrDocName.SelectedItem.Text, docpath, txtDocNo.Text, txtDocDate.Text);
                    ViewState["Docs"] = dt;
                    BindDocsGridView();
                }

                ddlSelecrDocName.ClearSelection();
                txtDocNo.Text = ""; txtDocDate.Text = "";

            }
            catch (Exception ex)
            {
            }
        }

        public void BindDocsGridView()
        {
            try
            {

                DataTable dtBG = (DataTable)ViewState["Docs"];
                //if (dtBG != null && dtBG.Rows.Count > 0)
                //{
                gvDocs.DataSource = dtBG;
                gvDocs.DataBind();
                //}

            }
            catch (Exception ex)
            {

            }
        }

        protected void DeleteDocDetails(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["Docs"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["Docs"] = dt;
                BindDocsGridView();
            }
            catch (Exception ex)
            {

            }
        }

        protected void gvDocs_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblDocPath = e.Row.FindControl("lblDocPath") as Label;

                    HyperLink hlAppendix1DocView = e.Row.FindControl("hlAppendix1DocView") as HyperLink;

                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblDocPath.Text.ToString().Trim());
                    hlAppendix1DocView.NavigateUrl = url;


                }


            }
            catch (Exception)
            {

                throw;
            }
        }

        #endregion

        #region " Award "
        protected void btnAward_Click(object sender, EventArgs e)
        {
            try
            {
                divPN.Visible = false;
                divDD.Visible = false;
                divAward.Visible = true;

                btnPN.Style["background-color"] = "#216599";
                btnDD.Style["background-color"] = "#216599";
                btnAward.Style["background-color"] = "#043860";
            }
            catch (Exception)
            {

                throw;
            }
        }
        #endregion
        protected void rdsia_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                divSIA.Visible = false;
                divSIANot.Visible = false;
                if (rdsia.SelectedValue=="1")
                {
                    divSIA.Visible = true;
                }
                else if (rdsia.SelectedValue == "2")
                {
                    divSIANot.Visible = true;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnSubmitPN_Click(object sender, EventArgs e)
        {
            try
            {
                bool ischeck = false;
                string reqid = "", Col_FilePath="";
                foreach (GridViewRow row in grdReqReport.Rows)
                {
                    if (((CheckBox)row.FindControl("chkreq")).Checked)
                    {
                        reqid = ((Label)row.FindControl("lblreqno")).Text;
                        Col_FilePath= ((HiddenField)row.FindControl("hdnCol_FilePath")).Value;
                        ischeck = true;
                        break;
                    }
                }
                if (ischeck)
                {
                    //COL to JC-Forward
                    COLUpdatestatus(reqid, "3", "Forward to JC By Super Admin", "1", Col_FilePath);
                    //JC to DRO-Forward
                    JCUpdatestatus(reqid, "5", "Forward to DRO By Super Admin", "");
                    //DRO to AO-Forward
                    DROUpdatestatus(reqid, "8", "Forward to AO By Super Admin", "");
                    //AO to SA -FOrward
                    AOUpdatestatus(reqid, "11", "Forward to SA By Super Admin", "");
                    //SA to AO -Forward
                    SAUpdatestatus(reqid, "15", "Returned to LA Superintendent By Super Admin", "");
                    //AO to DRO -FOrward
                    AOUpdatestatus(reqid, "12", "Returned to DRO By Super Admin", "");

                    //DRO to JC-Forward
                    DROUpdatestatus(reqid, "9", "Returned to JC By Super Admin", "");
                    //JC to COL-Retun
                    JCUpdatestatus(reqid, "6", "Returned to Collector By Super Admin", "");
                    //Approval-Retun
                    COLUpdatestatus(reqid, "14", "Approved By Super Admin", "", Col_FilePath);

                    if (rdsia.SelectedValue == "1")
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        UsersBAL obj = new UsersBAL();
                        SIAExemption_Params objparams = new SIAExemption_Params();
                        objparams.ProjectId = hfcreatedby.Value;
                        objparams.ApplicationNumber =reqid;
                        objparams.UploadLetterForSIAExemption = saveSIAfile(FileExeemption, "SIAExeemption",reqid);
                        objparams.Remarks = "SIA Excempted by Super Admin";
                        objparams.SystemIP = GetIP();
                        objparams.CreatedBy = portalUser.UserID.ToString();
                        objparams.UpdatedBY = "";
                        objparams.UpdatedDate = "";
                        int result = obj.SaveSIAExemption(objparams);
                        if (result > 0)
                        {
                         
                            //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                          //  CheckExcemptionSplcoll();
                            // Response.Redirect("LtrSIAExemption.aspx");
                            // ClearControls();

                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                            return;
                        }
                    }
                    if (rdsia.SelectedValue == "2")
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        UsersBAL obj = new UsersBAL();
                        SIANonExemption_Params objparams = new SIANonExemption_Params();
                        objparams.CreatedBy = portalUser.UserID.ToString();
                        objparams.UploadLetterForSIAExemption = saveSIAfile(flAgencyDoc, "SIA_Agency_Letter_to_Comm", reqid);
                        objparams.Remarks = "SIA Non Excempted by Super Admin";
                        objparams.ApplicationNumber = reqid;
                        int result = obj.UpdateSIANonExemptionCOL(objparams);
                        if (result > 0)
                        {
                            CRRUpdatestatus(reqid, "6", "Forwarded to JD,R&R Successfully by Super Admin", "");
                            JDUpdatestatus(reqid, "10", "Forwarded to SUPT,R&R by Super Admin");
                            SUPTSIAUpdatestatus(reqid, "14", "Forwarded to JD,R&R Successfully by Super Admin");
                            JDUpdatestatus(reqid, "12", "Returned to Commissioner by Super Admin");
                            string filepath = saveSIAfile(flAppointmentLetter, "SIA_Appointment_Commissioner_Letter",reqid);
                            CRRUpdatestatus(reqid, "15", "Approved & Forward to Collector Successfully by Super Admin", filepath);

                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                title: 'Saved!',
                text: 'Submitted Successfully',
                icon: 'success'
            
            }).then((value) => {
                window.location ='AdminPanel.aspx';
            });", true);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                            return;
                        }
                   
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please Check Atleast One Record','error');", true);
                }
            }
            catch (Exception)
            {
                
                throw;
            }
        }

        #region Requisions Approvel Flow Methods

        public void COLUpdatestatus(string regid, string status, string remarks, string fstatus,string Col_FilePath)
        {

            string newfile = "", jcpath = "";
            string user = hfuserid.Value;
            string path = "";
            if (status == "14")
            {
                path = Col_FilePath;
            }
            else
            {
                path = "";
            }
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            bool res = rbal.UpdateCOLApproverejectstatus(status, regid, remarks, user, fstatus, path);
            if (res)
            {
                if (status == "3")
                {
                   // ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to JC Successfully','success');", true);
                
                }
                if (status == "14")
                {
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Approved Successfully','success');", true);
                  
                }


            }
       


        }

        public void JCUpdatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "", jcpath = "";
            string user = hfuserid.Value;
         
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            // string filename = Path.GetFileNameWithoutExtension(path);
            bool res = rbal.UpdateJCApproverejectstatus(status, regid, remarks, user, fstatus, jcpath);
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            if (res)
            {
                if (status == "5")
                {
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Forwarded to DRO Successfully','success');", true);
                    ////sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    //BindJCRequestReport("");
                    //pnlgrid.Visible = true;
                    //pnlform.Visible = false;
                }
                if (status == "6")
                {
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Request Returned to Collector Successfully','success');", true);
                    ////sm.SendMail(lblemail.Text, "Support@aptonline.in", lblprojectName.Text + "," + "Forwarded to JD, R&R", "Dear Team,  </br> Your Request is forwarded to Joint Director, R&R Successfully. </br> Thanks & Regards</br>Superintendent, R&R", "");
                    //BindJCRequestReport("");
                    //pnlgrid.Visible = true;
                    //pnlform.Visible = false;
                }



            }
        



        }


        public void DROUpdatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "";
            string user = hfuserid.Value;
          
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
         
            bool res = rbal.UpdateDROApproverejectstatus(status, regid, remarks, user, fstatus, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            if (res)
            {
                if (status == "8")
                {
               
                }

                if (status == "9")
                {
                  
                }

            }


        }

        public void AOUpdatestatus(string regid, string status, string remarks, string fstatus)
        {
            string newfile = "";
            string user = hfuserid.Value;
      
            bool res = rbal.UpdateAOApproverejectstatus(status, regid, remarks, user, fstatus, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            if (res)
            {
                if (status == "11")
                {
                 
                }

                if (status == "12")
                {
                  
                }

            }
         
        }

        public void SAUpdatestatus(string regid, string status, string remarks, string fstatus)
        {
            string user = hfuserid.Value;
          
            bool res = rbal.UpdateSECAsstApproverejectstatus(status, regid, remarks, user, fstatus, "");
            SignBAL signBAL = new SignBAL();
            signBAL.Insert_Sign_Details(user, hfrole.Value, hfcreatedby.Value, regid, "", "", remarks, "", user);
            if (res)
            {
                if (status == "14")
                {
                   
                }

                if (status == "15")
                {
                  
                }

            }
   

        }
        #endregion


        #region SIA FLow
        public string saveSIAfile(FileUpload file, string typ,string regid)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRSIALetter"] + hfcreatedby.Value + "\\" + regid + "\\";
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



        public void CRRUpdatestatus(string regid, string status, string remarks, string filepath)
        {
            UsersBAL ubal = new UsersBAL();
            RequestsBAL rbal = new RequestsBAL();
            Sendmail sm = new Sendmail();
            string user = hfuserid.Value;
            //string newfile = "", jcpath = "";

            //string path = hdnfilepath.Value;
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
            //newfile = regid + "_" + dt + "_COMMNotes.pdf";
            //string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //if (File.Exists(path))
            //{
            //    string oldFile = path;
            //    jcpath = AddDataToNewPage(oldFile, n);
            //}
            bool res = ubal.UpdateApproverejectstatusCRR(status, regid, remarks, user, filepath);
            if (res)
            {
                if (status == "6")
                {
                
                }
                if (status == "15")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL obj = new UsersBAL();
                    SIAExemption_Params objparams = new SIAExemption_Params();
                    objparams.ProjectId = ddlProjectName.SelectedValue.ToString();
                    objparams.ApplicationNumber = regid;
                    objparams.Status = "17";
                    objparams.SystemIP = GetIP();
                    objparams.Remarks = "";
                    objparams.CreatedBy = portalUser.UserID.ToString();
                    objparams.UpdatedBY = portalUser.UserID.ToString();
                    objparams.Gramasabharesolution = saveSIAfile(flGramasabha, "Gramasabharesolution", regid);
                    objparams.Expertcommitteereport = saveSIAfile(flExpertCommittee, "Expert_Committee_Report", regid);
                    objparams.SIAFinalreport = saveSIAfile(flSIAFinal, "Sia_Final_Report", regid);
                    int result = obj.UpdateSIANonExemptionFinalApprovalCOL(objparams);
              
                }
         
            }
                //if (status == "5")
                //{
                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Returned to JD,R&R Successfully','success');", true);
                //    // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
                //    Bindgrid("");
                //    pnlgrid.Visible = true;
                //    pnlform.Visible = false;
                //}
            }
        


        public void JDUpdatestatus(string regid, string status, string remarks)
        {
            UsersBAL ubal = new UsersBAL();
            RequestsBAL rbal = new RequestsBAL();
            Sendmail sm = new Sendmail();
            string user = hfuserid.Value;
            //string newfile = "", jcpath = "";

            //string path = hdnfilepath.Value;
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
            //newfile = regid + "_" + dt + "_COMMNotes.pdf";
            //string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //if (File.Exists(path))
            //{
            //    string oldFile = path;
            //    jcpath = AddDataToNewPage(oldFile, n);
            //}
            bool res = ubal.UpdateApproverejectstatusJD(status, regid, remarks, user, "");
            if (res)
            {
                if (status == "10")
                {
                
                }
                if (status == "12")
                {
                  
                }
                //if (status == "5")
                //{
                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Returned to JD,R&R Successfully','success');", true);
                //    // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
                //    Bindgrid("");
                //    pnlgrid.Visible = true;
                //    pnlform.Visible = false;
                //}
            }
        }


        public void SUPTSIAUpdatestatus(string regid, string status, string remarks)
        {
            UsersBAL ubal = new UsersBAL();
            RequestsBAL rbal = new RequestsBAL();
            Sendmail sm = new Sendmail();
            string user = hfuserid.Value;
            //string newfile = "", jcpath = "";

            //string path = hdnfilepath.Value;
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
            //newfile = regid + "_" + dt + "_COMMNotes.pdf";
            //string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //if (File.Exists(path))
            //{
            //    string oldFile = path;
            //    jcpath = AddDataToNewPage(oldFile, n);
            //}
            bool res = ubal.UpdateApproverejectstatusSUPT(status, regid, remarks, user, "");
            if (res)
            {
                if (status == "14")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Forwarded to JD,R&R Successfully','success');", true);
                
                }
                if (status == "12")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Returned to Commissioner Successfully','success');", true);
           
                }
                //if (status == "5")
                //{
                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Returned to JD,R&R Successfully','success');", true);
                //    // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
                //    Bindgrid("");
                //    pnlgrid.Visible = true;
                //    pnlform.Visible = false;
                //}
            }
        }

        public void CheckExcemptionSplcoll(string regid)
        {
            UsersBAL ubal = new UsersBAL();
            DataSet eds = new DataSet();
            DataSet ds = rbal.GetRequestsByCOLid(regid);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["Exemption_Flag"].ToString() == "Y" || ds.Tables[0].Rows[0]["NonExemption_Flag"].ToString() == "Y")
                {
                    if (ds.Tables[0].Rows[0]["Exemption_Flag"].ToString() == "Y")
                    {
                        eds = new DataSet();
                        eds = rbal.GetExcemptiondetails(hfcreatedby.Value, regid, "SIA");
                     
                        rdsia.SelectedValue = "1";
                        rdsia.Enabled = false;
                        hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + eds.Tables[0].Rows[0]["UploadLetterForSIAExemption"].ToString());
                        hyfileexemp.Visible = true;
                        FileExeemption.Visible = false;
                    
                    }
                    if (ds.Tables[0].Rows[0]["NonExemption_Flag"].ToString() == "Y")
                    {
                        DataTable dt = ubal.GetNonsiaExcempbyID(regid);
                     
                        rdsia.SelectedValue = "2";
                        rdsia.Enabled = false;
                        hyfileexemp.Visible = true;
                
                        FileExeemption.Visible = false;
                     
                        hyexpert.Visible = true;
                        hygramasabha.Visible = true;
                        hysiafinalreport.Visible = true;
                        hyexpert.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Expert_Report_Path"].ToString());
                        hysiafinalreport.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_SIA_Final_Report_Path"].ToString());
                        hygramasabha.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Gramasabha_Resolution_Path"].ToString());

                        //eds = new DataSet();
                        //eds = rbal.GetExcemptiondetails(hfcreatedby.Value, hdnregid.Value, "NONSIA");
                        //txtexcemremarks.Text = eds.Tables[0].Rows[0]["Remarks"].ToString();
                        //hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + eds.Tables[0].Rows[0]["UploadLetterForSIAExemption"].ToString());
                        //rdsia.SelectedValue = "2";
                        //rdsia.Enabled = false;
                        //hyfileexemp.Visible = true;
                        //txtexcemremarks.ReadOnly = true;
                        //FileExeemption.Visible = false;
                        //lnkexempsubmit.Enabled = false;
                        //lnkexempsubmit.Text = "Submitted";
                        //pnluploadcol.Visible = true;
                    }

                }
                else
                {
                    DataTable dt = ubal.GetNonsiaExcempbyID(regid);
                    if (dt.Rows.Count > 0)
                    {
                        if (dt.Rows[0]["NE_COL_Status"].ToString() == "3")
                        {
                           
                            hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_letter_Path"].ToString());
                         
                            rdsia.SelectedValue = "2";
                            rdsia.Enabled = false;
                            hyfileexemp.Visible = true;
                        
                            FileExeemption.Visible = false;
                       
                        }
                        else if (dt.Rows[0]["NE_COL_Status"].ToString() == "4")
                        {
                           
                            hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COMM_Approval_Path"].ToString());
                       
                            rdsia.SelectedValue = "2";
                            rdsia.Enabled = false;
                            hyfileexemp.Visible = true;
                        
                            FileExeemption.Visible = false;
                         
                            hyexpert.Visible = false;
                            hygramasabha.Visible = false;
                            hysiafinalreport.Visible = false;
                        }
                        else if (dt.Rows[0]["NE_COL_Status"].ToString() == "17")
                        {
                        
                            //lnknonexmsubmit.Attributes.Add("style", "cursor:default");
                            //lnknonexmsubmit.Attributes.Add("style", "background:#79b979");

                       
                            hyfileexemp.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COMM_Approval_Path"].ToString());
                       
                            rdsia.SelectedValue = "2";
                            rdsia.Enabled = false;
                            hyfileexemp.Visible = true;
                      
                            FileExeemption.Visible = false;
                      
                            // lnkexempsubmit.Text = dt.Rows[0]["Collector_Status"].ToString();
                        
                           // filesiafinalreport.Visible = false;
                            hyexpert.Visible = true;
                            hygramasabha.Visible = true;
                            hysiafinalreport.Visible = true;
                            hyexpert.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Expert_Report_Path"].ToString());
                            hysiafinalreport.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_SIA_Final_Report_Path"].ToString());
                            hygramasabha.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + dt.Rows[0]["NE_COL_Gramasabha_Resolution_Path"].ToString());

                        }
                    }
                    else
                    {
                     
                        FileExeemption.Visible = true;
                        hyfileexemp.NavigateUrl = "";
                        hyfileexemp.Visible = false;
                        rdsia.Enabled = true;
                      
                    }

                }

                if (ds.Tables[0].Rows[0]["SPL_Collector_Flag"].ToString() == "Y")
                {
                    DataSet sds = rbal.GetSplcollectorDetails(hfcreatedby.Value, regid);
                    if (sds.Tables[0].Rows.Count > 0)
                    {
                        //rdsplcoll.SelectedValue = "Y";
                        //divsplcoll.Attributes.Add("style", "display:block");
                        //txtEmailID.Text = sds.Tables[0].Rows[0]["EmailID"].ToString();
                        //txtgodate.Text = sds.Tables[0].Rows[0]["GO_Date"].ToString();
                        //txtgonumber.Text = sds.Tables[0].Rows[0]["GO_Number"].ToString();
                        //txtphonenumber.Text = sds.Tables[0].Rows[0]["Phone_No"].ToString();
                        //txtsplcollname.Text = sds.Tables[0].Rows[0]["SPL_CollectorName"].ToString();
                        //hysplcolgo.Visible = true;
                        //hysplcolgo.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + sds.Tables[0].Rows[0]["GO_Notification_Path"].ToString());
                        //filego.Visible = false;
                        //rdsplcoll.Enabled = false;
                        //txtEmailID.ReadOnly = true;
                        //txtgodate.ReadOnly = true;
                        //txtgonumber.ReadOnly = true;
                        //txtphonenumber.ReadOnly = true;
                        //txtsplcollname.ReadOnly = true;
                        //btnsplcoll.Enabled = false;

                        //btnsplcoll.Text = "Appointed";
                        //UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //if (portalUser.RoleID == "SPLC")
                        //{
                        //    lnkaddnotes.Visible = true;
                        //}
                        //else
                        //{
                        //    lnkaddnotes.Visible = false;
                        //}
                    }
                    else
                    {
                        ////rdsplcoll.SelectedValue = "N";
                        ////divsplcoll.Attributes.Add("style", "display:none");
                        ////txtEmailID.Text = "";
                        ////txtgodate.Text = "";
                        ////txtgonumber.Text = "";
                        ////txtphonenumber.Text = "";
                        ////txtsplcollname.Text = "";
                        ////hysplcolgo.Visible = false;
                        ////filego.Visible = true;
                        ////rdsplcoll.Enabled = true;
                        ////txtEmailID.ReadOnly = false;
                        ////txtgodate.ReadOnly = false;
                        ////txtgonumber.ReadOnly = false;
                        ////txtphonenumber.ReadOnly = false;
                        ////txtsplcollname.ReadOnly = false;
                        ////btnsplcoll.Enabled = true;
                        ////btnsplcoll.Text = "Submit";
                        ////lnkaddnotes.Visible = true;
                    }

                }
                else
                {
                    //rdsplcoll.SelectedValue = "N";
                    //divsplcoll.Attributes.Add("style", "display:none");
                    //txtEmailID.Text = "";
                    //txtgodate.Text = "";
                    //txtgonumber.Text = "";
                    //txtphonenumber.Text = "";
                    //txtsplcollname.Text = "";
                    //hysplcolgo.Visible = false;
                    //filego.Visible = true;
                    //rdsplcoll.Enabled = true;
                    //txtEmailID.ReadOnly = false;
                    //txtgodate.ReadOnly = false;
                    //txtgonumber.ReadOnly = false;
                    //txtphonenumber.ReadOnly = false;
                    //txtsplcollname.ReadOnly = false;
                    //btnsplcoll.Enabled = true;
                    //btnsplcoll.Text = "Submit";
                    //lnkaddnotes.Visible = true;
                }
            }

        }


        #endregion

        protected void chkAG_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow item = (sender as CheckBox).NamingContainer as GridViewRow;

                CheckBox chkAG = (CheckBox)item.FindControl("chkAG");
            }
            catch (Exception)
            {

                throw;
            }
         
        }
    }
}