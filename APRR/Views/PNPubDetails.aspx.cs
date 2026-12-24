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
    public partial class PNPubDetails : System.Web.UI.Page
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

                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string ProjectID = "", DistID = "";

                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";


                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }
                        BindProjects();
                        BindLocality();
                        BindNewsPaper1();
                        BindNewsPaper2();
                        h1fileProof1view.Visible = false;
                        h1fileProof2view.Visible = false;
                        h1fileProof3view.Visible = false;
                        h1fileProof4view.Visible = false;
                        h1fileProof5view.Visible = false;
                        h1fileProof6view.Visible = false;


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        #region DropDownBinding
        public void BindProjects()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetProjectsAwardFormIX(hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlProjectName.DataValueField = "ProjectID";
                        ddlProjectName.DataBind();
                    }
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindReqNo()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlReqNo.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetRequisitionNoAwardFormIX(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlReqNo.DataSource = dtDist;
                        ddlReqNo.DataTextField = "Registration_ID"; // Registration_ID
                        ddlReqNo.DataValueField = "Registration_ID";
                        ddlReqNo.DataBind();
                    }
                }
                ddlReqNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindPNID()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlPN.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetPNIDAwardFormIX(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlPN.DataSource = dtDist;
                        ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlPN.DataValueField = "PNID";
                        ddlPN.DataBind();
                    }
                }
                ddlPN.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindLocality()
        {
            try
            {
                DataTable dtLocality = new DataTable();
                UsersBAL objBal = new UsersBAL();
                ddlLocality.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                dtLocality = objBal.GetLocality();
                if (dtLocality.Rows.Count > 0)
                {
                    ddlLocality.DataSource = dtLocality;
                    ddlLocality.DataTextField = "Locality_Name"; // Locality_Id	Locality_Name
                    ddlLocality.DataValueField = "Locality_Id";
                    ddlLocality.DataBind();
                }

                ddlLocality.Items.Insert(0, new ListItem("Select", "0"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindNewsPaper1()
        {
            try
            {
                DataTable dtLocality = new DataTable();
                UsersBAL objBal = new UsersBAL();
                ddlNewsPaper1.Items.Clear();
                dtLocality = objBal.GetNewsPaper();
                if (dtLocality.Rows.Count > 0)
                {
                    ddlNewsPaper1.DataSource = dtLocality;
                    ddlNewsPaper1.DataTextField = "Paper_Name"; //Paper_Id,Paper_Name
                    ddlNewsPaper1.DataValueField = "Paper_Id";
                    ddlNewsPaper1.DataBind();
                }

                ddlNewsPaper1.Items.Insert(0, new ListItem("Select", "0"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindNewsPaper2()
        {
            try
            {
                DataTable dtLocality = new DataTable();
                UsersBAL objBal = new UsersBAL();
                ddlNewsPaper2.Items.Clear();
                dtLocality = objBal.GetNewsPaper();
                if (dtLocality.Rows.Count > 0)
                {
                    ddlNewsPaper2.DataSource = dtLocality;
                    ddlNewsPaper2.DataTextField = "Paper_Name"; // Paper_Id,Paper_Name
                    ddlNewsPaper2.DataValueField = "Paper_Id";
                    ddlNewsPaper2.DataBind();
                }

                ddlNewsPaper2.Items.Insert(0, new ListItem("Select", "0"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        #endregion

        #region SelectionChangedEvents

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindReqNo();
                ddlPN.Items.Clear();
            }
            else
            {
                ddlReqNo.Items.Clear();
                ddlPN.Items.Clear();
            }

        }

        protected void ddlReqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00")
            {
                //BindPNID();
                NewBindPNID(ddlProjectName.SelectedValue.ToString(), ddlReqNo.SelectedValue.ToString());
            }
            else
            {
                ddlPN.Items.Clear();
                ClearItems();
            }
        }
        protected void ddlPN_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                //Bind_DDPublishedDetails("9", "CRR00012", "PN202212310024", "DD202301020012");

                Bind_PNPublishedDetails(hdndistid.Value.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(), ddlPN.SelectedValue.Trim());
            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }
        #endregion

        public string savefile(string filetype, FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["PublicationPNDocs"] + ddlPN.SelectedValue.Trim() + "\\" + filetype + "\\";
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

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            UsersBAL ubal = new UsersBAL();
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                PNPublishedDetailsParams objparams = new PNPublishedDetailsParams();
                objparams.DistID = hdndistid.Value.Trim();
                objparams.ProjectID = ddlProjectName.SelectedValue.Trim();
                objparams.RequisitionNo = ddlReqNo.SelectedValue.Trim();
                objparams.PNID = ddlPN.SelectedValue.Trim();

                objparams.OfficialGazette = "Yes";
                //if (objparams.OfficialGazette == "Yes")
                //{
                objparams.GazetteNo = txtGazetteNo.Text.Trim();
                string[] PubDate2Split = txtPubDate2.Text.Split('/');
                string PubDate2 = "";
                if (PubDate2Split != null && PubDate2Split.Length > 0)
                {
                    PubDate2 = PubDate2Split[2] + "-" + PubDate2Split[1] + "-" + PubDate2Split[0];
                }
                objparams.OfficialGazetteDateOfPublication = PubDate2;
                objparams.OfficialUploadSupportingProof = savefile("", fileProof1);
                //}
                //else
                //{
                //    objparams.GazetteNo = DBNull.Value.ToString();
                //    objparams.OfficialGazetteDateOfPublication = "";
                //    objparams.OfficialUploadSupportingProof = "";
                //}

                objparams.NewsPaper = "Yes";

                //if (objparams.NewsPaper == "Yes")
                //{
                objparams.NameofNewspaper1 = ddlNewsPaper1.SelectedItem.Text.Trim();
                string[] PubDate3Split = txtPubDate3.Text.Split('/');
                string PubDate3 = "";
                if (PubDate3Split != null && PubDate3Split.Length > 0)
                {
                    PubDate3 = PubDate3Split[2] + "-" + PubDate3Split[1] + "-" + PubDate3Split[0];
                }
                objparams.Newspaper1DateofPublication = PubDate3;
                objparams.Newspaper1UploadSupportingProof = savefile("", fileProof2);

                objparams.NameofNewspaper2 = ddlNewsPaper2.SelectedItem.Text.Trim();
                string[] PubDate4Split = txtPubDate4.Text.Split('/');
                string PubDate4 = "";
                if (PubDate4Split != null && PubDate4Split.Length > 0)
                {
                    PubDate4 = PubDate4Split[2] + "-" + PubDate4Split[1] + "-" + PubDate4Split[0];
                }
                objparams.Newspaper2DateofPublication = PubDate4;
                objparams.Newspaper2UploadSupportingProof = savefile("", fileProof3);
                //}
                //else
                //{
                //    objparams.NameofNewspaper1 = "";
                //    objparams.Newspaper1DateofPublication = "";
                //    objparams.Newspaper1UploadSupportingProof = "";
                //    objparams.NameofNewspaper2 = "";
                //    objparams.Newspaper2DateofPublication = "";
                //    objparams.Newspaper2UploadSupportingProof = "";
                //}

                objparams.LocalityPublication = "Yes";
                //if (objparams.LocalityPublication == "Yes")
                //{
                objparams.Locality = ddlLocality.SelectedValue.Trim();
                string[] PubDate5Split = txtPubDate5.Text.Split('/');
                string PubDate5 = "";
                if (PubDate5Split != null && PubDate5Split.Length > 0)
                {
                    PubDate5 = PubDate5Split[2] + "-" + PubDate5Split[1] + "-" + PubDate5Split[0];
                }
                objparams.LocalityDateofPublication = PubDate5;
                objparams.LocalityUploadSupportingProof = savefile("", fileProof4);
                //}
                //else
                //{
                //    objparams.Locality = "";
                //    objparams.LocalityDateofPublication = "";
                //    objparams.LocalityUploadSupportingProof = "";
                //}



                objparams.Website = rdWebsite.SelectedItem.Text.Trim();
                if (objparams.Website == "Yes")
                {
                    objparams.NameOftheWebsbite = txtWebsite.Text.Trim();
                    string[] PubDate6Split = txtPubDate6.Text.Split('/');
                    string PubDate6 = "";
                    if (PubDate6Split != null && PubDate6Split.Length > 0)
                    {
                        PubDate6 = PubDate6Split[2] + "-" + PubDate6Split[1] + "-" + PubDate6Split[0];
                    }
                    objparams.WebsiteDateofPublication = PubDate6;
                    objparams.WebsiteUploadSupportingProof = savefile("", fileProof5);
                }
                else
                {
                    objparams.NameOftheWebsbite = "";
                    objparams.WebsiteDateofPublication = "";
                    objparams.WebsiteUploadSupportingProof = "";
                }


                objparams.AffectedArea = rdAffectedarea.SelectedItem.Text.Trim();
                if (objparams.AffectedArea == "Yes")
                {
                    objparams.AffectedArea = rdAffectedarea.SelectedItem.Text.Trim();
                    objparams.PublishedManner = txtPubManner.Text.Trim();
                    string[] PubDate7Split = txtPubDate7.Text.Split('/');
                    string PubDate7 = "";
                    if (PubDate7Split != null && PubDate7Split.Length > 0)
                    {
                        PubDate7 = PubDate7Split[2] + "-" + PubDate7Split[1] + "-" + PubDate7Split[0];
                    }
                    objparams.AffectedAreaDateofPublication = PubDate7;
                    objparams.AffctedAreaUploadSupportingProof = savefile("", fileProof6);
                }
                else
                {
                    objparams.PublishedManner = "";
                    objparams.AffectedAreaDateofPublication = "";
                    objparams.AffctedAreaUploadSupportingProof = "";
                }
                objparams.Created_By = portalUser.UserID.Trim();
                DataTable result = ubal.Save_PNPublishedDetails(objparams);
                if (result.Rows.Count > 0)
                {
                    if (result.Rows[0].ItemArray[0].ToString() == "2")
                    {

                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Alert!',
                            text: 'Details already submitted',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/PNPubDetails.aspx';
                        });", true);

                    }
                    else
                    {
                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);

                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Saved!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/PNPubDetails.aspx';
                        });", true);
                    }


                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                    return;
                }
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        public void ClearItems()
        {
            try
            {

                //rdGazette.ClearSelection();
                txtGazetteNo.Text = "";
                txtPubDate2.Text = "";
                //rdNews.ClearSelection();
                //txtnameofnewpapper1.Text = "";
                ddlNewsPaper1.SelectedIndex = 0;
                txtPubDate3.Text = "";
                //txtnameofnewpapper2.Text = "";
                ddlNewsPaper2.SelectedIndex = 0;
                txtPubDate4.Text = "";
                //rdLocality.ClearSelection();
                ddlLocality.SelectedIndex = 0;
                
                txtPubManner.Text = "";
                txtPubManner.Text = "";
                rdWebsite.ClearSelection();
                txtWebsite.Text = "";
                txtPubDate5.Text = "";
                rdAffectedarea.ClearSelection();
                txtPubManner.Text = "";
                txtPubDate6.Text = "";
                txtPubDate7.Text = "";
                txtfileProof1.Value = "";
                txtfileProof2.Value = "";
                txtfileProof3.Value = "";
                txtfileProof4.Value = "";
                txtfileProof5.Value = "";
                txtfileProof6.Value = "";
                //txtfileProof7.Value = "";
                h1fileProof1view.Visible = false;
                h1fileProof2view.Visible = false;
                h1fileProof3view.Visible = false;
                h1fileProof4view.Visible = false;
                h1fileProof5view.Visible = false;
                h1fileProof6view.Visible = false;


            }
            catch (Exception)
            {

                throw;
            }


        }

        protected void Bind_PNPublishedDetails(string DistID, string ProjectID, string ReqNo, string PNID)
        {
            try
            {
                
                DataTable dtPub = new DataTable();
                UsersBAL objBal = new UsersBAL();

                // dtPub = objBal.GetDD_PublishedDetails("9", "CRR00012", "PN202212310024", "DD202301020012");
                dtPub = objBal.Get_PNPublishedDetails(hdndistid.Value.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(), ddlPN.SelectedValue.Trim());

                if (dtPub.Rows.Count > 0)
                {
                    //string GazetteRadio = dtPub.Rows[0]["Official_Gazette"].ToString();
                    //if (GazetteRadio == "Y")
                    //{
                    //    rdGazette.SelectedValue = dtPub.Rows[0]["Official_Gazette"].ToString();
                    //}
                    //else if (GazetteRadio == "N")
                    //{
                    //    rdGazette.SelectedValue = dtPub.Rows[0]["Official_Gazette"].ToString();
                    //}
                    txtGazetteNo.Text = dtPub.Rows[0]["Gazette_No"].ToString();
                    txtPubDate2.Text = dtPub.Rows[0]["Gazette_Publication_Date"].ToString();

                    // rdGazette.SelectedItem.Text = dtPub.Rows[0]["Official_Gazette"].ToString();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Gazette_Upload_File_Path"].ToString()))
                    {
                        h1fileProof1view.Visible = true;
                        txtfileProof1.Value = dtPub.Rows[0]["Gazette_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["Gazette_Upload_File_Path"].ToString().Trim());
                        h1fileProof1view.NavigateUrl = url;
                    }



                    //rdNews.SelectedItem.Text = dtPub.Rows[0]["News_Paper"].ToString();
                    //string NewsPaper = dtPub.Rows[0]["Official_Gazette"].ToString();
                    //if (NewsPaper == "Y")
                    //{
                    //    rdNews.SelectedValue = dtPub.Rows[0]["News_Paper"].ToString();
                    //}
                    //else if (NewsPaper == "N")
                    //{
                    //    rdNews.SelectedValue = dtPub.Rows[0]["News_Paper"].ToString();
                    //}
                    ddlNewsPaper1.ClearSelection();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["News_Paper1"].ToString()))
                    {
                        ddlNewsPaper1.Items.FindByText(dtPub.Rows[0]["News_Paper1"].ToString().Trim()).Selected = true;
                    }
                    //txtnameofnewpapper1.Text = dtPub.Rows[0]["News_Paper1"].ToString();
                    txtPubDate3.Text = dtPub.Rows[0]["News_Paper1_Publicaion_Date"].ToString();

                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["News_Paper1_Upload_File_Path"].ToString()))
                    {
                        h1fileProof2view.Visible = true;
                        txtfileProof2.Value = dtPub.Rows[0]["News_Paper1_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["News_Paper1_Upload_File_Path"].ToString().Trim());
                        h1fileProof2view.NavigateUrl = url;
                    }
                    ddlNewsPaper2.ClearSelection();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["News_Paper2"].ToString()))
                    {
                        ddlNewsPaper2.Items.FindByText(dtPub.Rows[0]["News_Paper2"].ToString().Trim()).Selected = true;
                    }
                    // txtnameofnewpapper2.Text = dtPub.Rows[0]["News_Paper2"].ToString();
                    txtPubDate4.Text = dtPub.Rows[0]["News_Paper2_Publicaion_Date"].ToString();

                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["News_Paper2_Upload_File_Path"].ToString()))
                    {
                        h1fileProof3view.Visible = true;
                        txtfileProof3.Value = dtPub.Rows[0]["News_Paper2_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["News_Paper2_Upload_File_Path"].ToString().Trim());
                        h1fileProof3view.NavigateUrl = url;
                    }

                    //string LocalityPublication = dtPub.Rows[0]["Locality_Publication"].ToString();
                    //if (LocalityPublication == "Y")
                    //{
                    //    rdLocality.SelectedValue = dtPub.Rows[0]["News_Paper"].ToString();
                    //}
                    //else if (LocalityPublication == "N")
                    //{
                    //    rdLocality.SelectedValue = dtPub.Rows[0]["News_Paper"].ToString();
                    //}
                    ddlLocality.ClearSelection();

                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Locality"].ToString()))
                    {

                        ddlLocality.Items.FindByValue(dtPub.Rows[0]["Locality"].ToString().Trim()).Selected = true;

                    }

                    //rdLocality.SelectedValue = dtPub.Rows[0]["Locality_Publication"].ToString();

                    txtPubDate5.Text = dtPub.Rows[0]["Locality_Publicaion_Date"].ToString();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Locality_Upload_File_Path"].ToString()))
                    {
                        h1fileProof4view.Visible = true;
                        txtfileProof4.Value = dtPub.Rows[0]["Locality_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["Locality_Upload_File_Path"].ToString().Trim());
                        h1fileProof4view.NavigateUrl = url;
                    }


                    string Website = dtPub.Rows[0]["Website"].ToString();
                    if (Website == "Y")
                    {
                        rdWebsite.SelectedValue = dtPub.Rows[0]["Website"].ToString();
                    }
                    else if (Website == "N")
                    {
                        rdWebsite.SelectedValue = dtPub.Rows[0]["Website"].ToString();
                    }

                    //rdWebsite.SelectedValue = dtPub.Rows[0]["Website"].ToString();
                    txtWebsite.Text = dtPub.Rows[0]["Website_Name"].ToString();
                    txtPubDate6.Text = dtPub.Rows[0]["Website_Publicaion_Date"].ToString();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Website_Upload_File_Path"].ToString()))
                    {
                        h1fileProof5view.Visible = true;
                        txtfileProof5.Value = dtPub.Rows[0]["Website_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["Website_Upload_File_Path"].ToString().Trim());
                        h1fileProof5view.NavigateUrl = url;

                    }

                    string Area = dtPub.Rows[0]["Affected_Area"].ToString();
                    if (Area == "Y")
                    {
                        rdAffectedarea.SelectedValue = dtPub.Rows[0]["Affected_Area"].ToString();
                    }
                    else if (Area == "N")
                    {
                        rdAffectedarea.SelectedValue = dtPub.Rows[0]["Affected_Area"].ToString();
                    }
                    //rdAffectedarea.SelectedValue = dtPub.Rows[0]["Affected_Area"].ToString();
                    txtPubManner.Text = dtPub.Rows[0]["Affected_Area_Published_Manner"].ToString();
                    txtPubDate7.Text = dtPub.Rows[0]["Affected_Area_Publication_Date"].ToString();
                    if (!string.IsNullOrEmpty(dtPub.Rows[0]["Affected_Area_Upload_File_Path"].ToString()))
                    {
                        h1fileProof6view.Visible = true;
                        txtfileProof6.Value = dtPub.Rows[0]["Affected_Area_Upload_File_Path"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPub.Rows[0]["Affected_Area_Upload_File_Path"].ToString().Trim());
                        h1fileProof6view.NavigateUrl = url;

                    }


                }
                else
                {
                    ClearItems();
                }


            }
            catch (Exception ex)
            {
            }


        }

        public void NewBindPNID(string ProjectID, string ReqNo)
        {
            try
            {

                DataTable dtpin = new DataTable();
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtpin = objbal.Get_PnID_By_Requisition(ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedItem.Value.Trim());
                    ddlPN.Items.Clear();
                    if (dtpin.Rows.Count > 0)
                    {
                        ddlPN.DataSource = dtpin;
                        ddlPN.DataTextField = "PNID"; // PNID
                        ddlPN.DataValueField = "PNID";
                        ddlPN.DataBind();
                    }
                }
                ddlPN.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception ex)
            {

                ex.Message.ToString();
            }
        }


    }
}