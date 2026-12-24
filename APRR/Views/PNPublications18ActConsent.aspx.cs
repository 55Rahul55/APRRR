using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class PNPublications18ActConsent : System.Web.UI.Page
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
                        hfuserid.Value = portalUser.UserID.ToString();
                        if (portalUser != null)
                        {

                        }
                        BindProject();
                    }
                }
            }
            catch (Exception)
            {

            }
        }
        public void BindProject()
        {
            try
            {
                DataTable dtProj = new DataTable();
                ddlProject.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtProj = objbal.Get_ProjectName_From_D_Consent("", hfuserid.Value);
                    if (dtProj.Rows.Count > 0)
                    {
                        ddlProject.DataSource = dtProj;
                        ddlProject.DataTextField = "Project_Name";
                        ddlProject.DataValueField = "ProjectID";
                        ddlProject.DataBind();
                    }

                }
                ddlProject.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindRequisition()
        {
            try
            {
                DataTable dtReq = new DataTable();
                ddlRequisition.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_RegNo_Publication_Consent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), "");
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlRequisition.DataSource = dtReq;
                        ddlRequisition.DataTextField = "Requisition_Number";
                        ddlRequisition.DataValueField = "Requisition_Number";
                        ddlRequisition.DataBind();
                    }
                }
                ddlRequisition.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }
        public void BindFormc()
        {
            try
            {
                DataTable dtReq = new DataTable();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtReq = objbal.Get_ProjectName_PN_Publication_Consent(ddlProject.SelectedValue, hfuserid.Value, rbtnlstAGNonAG.SelectedValue.ToString(), ddlRequisition.SelectedValue.ToString());
                    if (dtReq.Rows.Count > 0)
                    {
                        ddlfromc.DataSource = dtReq;
                        ddlfromc.DataTextField = "Form_C_Number";
                        ddlfromc.DataValueField = "Form_C_Number";
                        ddlfromc.DataBind();
                    }
                }
                ddlfromc.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {


            }
        }
        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlProject.ClearSelection();
            ddlRequisition.Items.Clear();
            ddlfromc.Items.Clear();
            pnlform.Visible = false;
        }
        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00")
                {
                    BindRequisition();
                    ddlfromc.Items.Clear();
                    pnlform.Visible = false;
                }
            }
            catch (Exception)
            {

            }
        }
        protected void ddlRequisition_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00")
                {
                    ddlfromc.Items.Clear();
                    BindFormc();
                    pnlform.Visible = false;
                }
                else
                {

                }
            }
            catch (Exception ex)
            {
                throw;
            }
        }
        protected void ddlfromc_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProject.SelectedValue.ToString() != "00" && ddlRequisition.SelectedValue.ToString() != "00" && ddlfromc.SelectedValue.ToString() != "00")
            {
                Get_Details(rbtnlstAGNonAG.SelectedValue.Trim(), ddlProject.SelectedValue.Trim(), ddlRequisition.SelectedValue.Trim(), ddlfromc.SelectedValue.Trim());
            }
            else
            {
                pnlform.Visible = false;
                ClearValues();
            }
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                hfuserid.Value = portalUser.UserID.ToString();
                UsersDAL obj = new UsersDAL();
                PNPublications18ACT objparams = new PNPublications18ACT();
                string Gazettefile = string.Empty;
                string NP1 = string.Empty;
                string NP2 = string.Empty;
                string VillWard = string.Empty;
                string Panchayat = string.Empty;
                string Muncipalfile = string.Empty;
                string BeatTom = string.Empty;
                string Web = string.Empty;
                string Manner = string.Empty;
                if (fileProof1.HasFile)
                {
                    string ext = Path.GetExtension(fileProof1.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)fileProof1.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "Gazettefile";
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            Gazettefile = Path.Combine(Filepath, fileProof1.FileName);
                            fileProof1.SaveAs(Gazettefile);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Gazette Document  Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Gazette Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Gazette Document.','error');", true);
                    return;
                }

                if (fileProof2.HasFile)
                {
                    string ext = Path.GetExtension(fileProof2.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)fileProof2.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "NewsPaPeer1";
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            NP1 = Path.Combine(Filepath, fileProof2.FileName);
                            fileProof2.SaveAs(NP1);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload News Papeer-1 Document  Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload News Papeer-1 Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload News Papeer-1 Document.','error');", true);
                    return;
                }

                if (fileProof3.HasFile)
                {
                    string ext = Path.GetExtension(fileProof3.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)fileProof3.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "NewsPapeer2"; ;
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            NP2 = Path.Combine(Filepath, fileProof3.FileName);
                            fileProof3.SaveAs(NP2);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload News Papeer-2 Document Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload News Papeer-2 Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload News Papeer-2 Document.','error');", true);
                    return;
                }

                if (fileProof4.HasFile)
                {
                    string ext = Path.GetExtension(fileProof4.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)fileProof4.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "VillageSecretariat"; ;
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            VillWard = Path.Combine(Filepath, fileProof4.FileName);
                            fileProof4.SaveAs(VillWard);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Village/Ward Secretariat Document  Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Village/Ward Secretariat Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Village/Ward Secretariat Document.');", true);
                    return;
                }

                if (fileGramaPanchayat.HasFile)
                {
                    string ext = Path.GetExtension(fileGramaPanchayat.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)fileGramaPanchayat.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "GramaPanchayat"; ;
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            Panchayat = Path.Combine(Filepath, fileGramaPanchayat.FileName);
                            fileGramaPanchayat.SaveAs(Panchayat);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Grama Panchayat Document  Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Grama Panchayat Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Grama Panchayat Document.');", true);
                    return;
                }

                if (fileTah.HasFile)
                {
                    string ext = Path.GetExtension(fileTah.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)fileTah.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "Tahsildaroffice"; ;
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            Muncipalfile = Path.Combine(Filepath, fileTah.FileName);
                            fileTah.SaveAs(Muncipalfile);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Tahsildar/Muncipal Commissioner office Document  Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Tahsildar/Muncipal Commissioner office Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Tahsildar/Muncipal Commissioner office Document.');", true);
                    return;
                }

                if (fileBeat.HasFile)
                {
                    string ext = Path.GetExtension(fileBeat.PostedFile.FileName);
                    if (ext.ToUpper() == ".PDF")
                    {
                        decimal size = Math.Round(((decimal)fileBeat.PostedFile.ContentLength / (decimal)1024), 2);
                        if (size < 1024)
                        {
                            string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "BeatofTom"; ;
                            if (!Directory.Exists(Filepath))
                            {
                                Directory.CreateDirectory(Filepath);
                            }
                            BeatTom = Path.Combine(Filepath, fileBeat.FileName);
                            fileBeat.SaveAs(BeatTom);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Beat of Tom-Tom Document  Size Should be With in 1MB!','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Beat of Tom-Tom Document in PDF format only.','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Beat of Tom-Tom Document.');", true);
                    return;
                }
                #region FileProo5
                if (rdWebsite.SelectedItem.Text.Trim() == "Yes")
                {
                    if (fileProof5.HasFile)
                    {
                        string ext = Path.GetExtension(fileProof5.PostedFile.FileName);
                        if (ext.ToUpper() == ".PDF")
                        {
                            decimal size = Math.Round(((decimal)fileProof5.PostedFile.ContentLength / (decimal)1024), 2);
                            if (size < 1024)
                            {
                                string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "Website"; ;
                                if (!Directory.Exists(Filepath))
                                {
                                    Directory.CreateDirectory(Filepath);
                                }
                                Web = Path.Combine(Filepath, fileProof5.FileName);
                                fileProof5.SaveAs(Web);
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Website Document  Size Should be With in 1MB!','error');", true);
                                return;
                            }
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Website Document in PDF format only.','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Website Document.','error');", true);
                        return;
                    }


                }
                else { }
                #endregion
                #region Fileproof6
                if (rdAffectedarea.SelectedItem.Text.Trim() == "Yes")
                {
                    if (fileProof6.HasFile)
                    {
                        string ext = Path.GetExtension(fileProof6.PostedFile.FileName);
                        if (ext.ToUpper() == ".PDF")
                        {
                            decimal size = Math.Round(((decimal)fileProof6.PostedFile.ContentLength / (decimal)1024), 2);
                            if (size < 1024)
                            {
                                string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + ddlProject.SelectedValue.Trim() + "\\" + ddlRequisition.SelectedValue.Trim() + "\\" + ddlfromc.SelectedValue.Trim() + "\\" + "PNPublications18Act" + "\\" + "PublishedManner"; ;
                                if (!Directory.Exists(Filepath))
                                {
                                    Directory.CreateDirectory(Filepath);
                                }
                                Manner = Path.Combine(Filepath, fileProof6.FileName);
                                fileProof6.SaveAs(Manner);
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Published Manner Document  Size Should be With in 1MB!','error');", true);
                                return;
                            }
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Published Manner Document in PDF format only.','error');", true);
                            return;
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "script", "Message('Error','Please Upload Published Manner Document.','error');", true);
                        return;
                    }
                }
                else { }

                #endregion
                objparams.Agri_NonAgri = rbtnlstAGNonAG.SelectedValue.Trim();
                objparams.Project_ID = ddlProject.SelectedValue.Trim();
                objparams.Requisition_No = ddlRequisition.SelectedValue.Trim();
                objparams.Form_C_ID = ddlfromc.SelectedValue.Trim();
                objparams.Gazzette_no = txtGazetteNo.Text;
                //objparams.Publication_Date_Gazzette = txtPubDate2.Text;
                string[] PubDate2Split = txtPubDate2.Text.Split('/');
                string PubDate2 = "";
                if (PubDate2Split != null && PubDate2Split.Length > 0)
                {
                    PubDate2 = PubDate2Split[2] + "-" + PubDate2Split[1] + "-" + PubDate2Split[0];
                }
                objparams.Publication_Date_Gazzette = PubDate2;
                objparams.Name_of_the_NewsPaper_1 = txtnameofnewspapper1.Text;
                //objparams.Publication_Date_NewsPaper_1 = txtPubDate3.Text;
                string[] PubDate3Split = txtPubDate3.Text.Split('/');
                string PubDate3 = "";
                if (PubDate3Split != null && PubDate3Split.Length > 0)
                {
                    PubDate3 = PubDate3Split[2] + "-" + PubDate3Split[1] + "-" + PubDate3Split[0];
                }
                objparams.Publication_Date_NewsPaper_1 = PubDate3;
                objparams.Name_of_the_NewsPaper_2 = txtnameofnewspapper2.Text;
                //objparams.Publication_Date_NewsPaper_2 = txtPubDate4.Text;
                string[] PubDate4Split = txtPubDate4.Text.Split('/');
                string PubDate4 = "";
                if (PubDate4Split != null && PubDate4Split.Length > 0)
                {
                    PubDate4 = PubDate4Split[2] + "-" + PubDate4Split[1] + "-" + PubDate4Split[0];
                }
                objparams.Publication_Date_NewsPaper_2 = PubDate4;
                objparams.Village_Ward_Secretariat = txtVillSecretariatWard.Text;
                //objparams.Publication_Date_Village_Ward_Secretariat = txtPubDate5.Text;
                string[] PubDate5Split = txtPubDate5.Text.Split('/');
                string PubDate5 = "";
                if (PubDate5Split != null && PubDate5Split.Length > 0)
                {
                    PubDate5 = PubDate5Split[2] + "-" + PubDate5Split[1] + "-" + PubDate5Split[0];
                }
                objparams.Publication_Date_Village_Ward_Secretariat = PubDate5;

                objparams.Gram_Panchayat_Office = txtGramapanchofc.Text;
                //objparams.Publication_Date_Gram_Panchayat_Office = txtDatepub.Text;
                string[] DatepubSplit = txtDatepub.Text.Split('/');
                string DatepubGram = "";
                if (DatepubSplit != null && DatepubSplit.Length > 0)
                {
                    DatepubGram = DatepubSplit[2] + "-" + DatepubSplit[1] + "-" + DatepubSplit[0];
                }
                objparams.Publication_Date_Gram_Panchayat_Office = DatepubGram;

                objparams.Tahasildar_Municipal_Office = txtTahsildar.Text;
                //objparams.Publication_Date_Tahsildar_Municipal_Office = txtTahDate.Text;
                string[] TahpubSplit = txtTahDate.Text.Split('/');
                string DatepubTah = "";
                if (TahpubSplit != null && TahpubSplit.Length > 0)
                {
                    DatepubTah = TahpubSplit[2] + "-" + TahpubSplit[1] + "-" + TahpubSplit[0];
                }
                objparams.Publication_Date_Tahsildar_Municipal_Office = DatepubTah;

                objparams.Beat_of_Tom_Tom = txtBeat.Text;
                //objparams.Publication_Date_Tom_Tom = txtBeatDate.Text;
                string[] BeatpubSplit = txtBeatDate.Text.Split('/');
                string DatepubBeat = "";
                if (TahpubSplit != null && TahpubSplit.Length > 0)
                {
                    DatepubBeat = BeatpubSplit[2] + "-" + BeatpubSplit[1] + "-" + BeatpubSplit[0];
                }
                objparams.Publication_Date_Tom_Tom = DatepubBeat;
                //objparams.Website = rdWebsite.SelectedValue.Trim();
                objparams.Website = rdWebsite.SelectedItem.Text.Trim();
                if (objparams.Website == "Yes")
                {
                    objparams.Name_of_the_Website = txtWebsite.Text;
                    //objparams.Publication_Date_Website = txtPubDate6.Text;
                    string[] PubDate6Split = txtPubDate6.Text.Split('/');
                    string PubDate6 = "";
                    if (PubDate6Split != null && PubDate6Split.Length > 0)
                    {
                        PubDate6 = PubDate6Split[2] + "-" + PubDate6Split[1] + "-" + PubDate6Split[0];
                    }
                    objparams.Publication_Date_Website = PubDate6;
                    objparams.Supporting_Doc_Website = Web;
                }
                else
                {
                    objparams.Name_of_the_Website = "";
                    objparams.Publication_Date_Website = "";
                    objparams.Supporting_Doc_Website = "";
                }
                objparams.Affected_Areas = rdAffectedarea.SelectedItem.Text.Trim();
                if (objparams.Affected_Areas == "Yes")
                {
                    objparams.Published_Manner_AffectedAreas = txtPubManner.Text;
                    //objparams.Publication_Date_AffectedAreas = txtPubDate7.Text;
                    string[] PubDate7Split = txtPubDate7.Text.Split('/');
                    string PubDate7 = "";
                    if (PubDate7Split != null && PubDate7Split.Length > 0)
                    {
                        PubDate7 = PubDate7Split[2] + "-" + PubDate7Split[1] + "-" + PubDate7Split[0];
                    }
                    objparams.Publication_Date_AffectedAreas = PubDate7;
                    objparams.Supporting_Doc_AffectedAreas = Manner;

                }
                else
                {
                    objparams.Published_Manner_AffectedAreas = "";
                    objparams.Publication_Date_AffectedAreas = "";
                    objparams.Supporting_Doc_AffectedAreas = "";
                }
                objparams.Created_by = portalUser.UserID.ToString();
                objparams.Supporting_Doc_Gazzette = Gazettefile;
                objparams.Supporting_Doc_NewsPaper_1 = NP1;
                objparams.Supporting_Doc_NewsPaper_2 = NP2;
                objparams.Supporting_Doc_Village_Ward_Secretariat = VillWard;
                objparams.Supporting_Doc_Gram_Panchayat_Office = Panchayat;
                objparams.Supporting_Doc_Tahsildar_Municipal_Office = Muncipalfile;
                objparams.Supporting_Doc_Tom_Tom = BeatTom;


                DataTable result1 = objbal.Insert_PN_Publications_18ACT_Consent(objparams);
                if (result1.Rows[0].ItemArray[0].ToString() == "1")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Saved Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/PNPublications18ActConsent.aspx';
                        });", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Data Insertion Failed!','error');", true);
                    return;

                }
            }

            catch (Exception ex)
            {
                throw ex;
            }
        }

        public void Get_Details(string Agri_NonAgri, string Project_ID, string Requisition_ID, string Form_C_ID)
        {
            try
            {
                UsersBAL obj = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string user_ID = portalUser.UserID;
                DataTable dtPNPublications = obj.Get_PNPublication_18ACT_Consent(Agri_NonAgri, Project_ID, Requisition_ID, Form_C_ID);
                if (dtPNPublications.Rows.Count > 0)
                {
                    pnlform.Visible = true;
                    btnSubmit.Text = "Submitted";
                    btnSubmit.Enabled = false;
                    txtGazetteNo.Text = dtPNPublications.Rows[0]["Gazzette_no"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_Gazzette"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_Gazzette"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtPubDate2.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_Gazzette"].ToString()))
                    {
                        h1fileProof1View.Visible = true;
                        hdnfileProof1.Value = dtPNPublications.Rows[0]["Supporting_Doc_Gazzette"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_Gazzette"].ToString().Trim());
                        h1fileProof1View.NavigateUrl = url;
                    }

                    txtnameofnewspapper1.Text = dtPNPublications.Rows[0]["Name_of_the_NewsPaper_1"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_NewsPaper_1"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_NewsPaper_1"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtPubDate3.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_NewsPaper_1"].ToString()))
                    {
                        h1fileProof2view.Visible = true;
                        hdnfileProof2.Value = dtPNPublications.Rows[0]["Supporting_Doc_NewsPaper_1"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_NewsPaper_1"].ToString().Trim());
                        h1fileProof2view.NavigateUrl = url;
                    }

                    txtnameofnewspapper2.Text = dtPNPublications.Rows[0]["Name_of_the_NewsPaper_2"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_NewsPaper_2"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_NewsPaper_2"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtPubDate4.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_NewsPaper_2"].ToString()))
                    {
                        h1fileProof3view.Visible = true;
                        hdnfileProof3.Value = dtPNPublications.Rows[0]["Supporting_Doc_NewsPaper_2"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_NewsPaper_2"].ToString().Trim());
                        h1fileProof3view.NavigateUrl = url;
                    }

                    txtVillSecretariatWard.Text = dtPNPublications.Rows[0]["Village_Ward_Secretariat"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_Village_Ward_Secretariat"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_Village_Ward_Secretariat"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtPubDate5.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_Village_Ward_Secretariat"].ToString()))
                    {
                        h1fileProof4view.Visible = true;
                        hdnfileProof4.Value = dtPNPublications.Rows[0]["Supporting_Doc_Village_Ward_Secretariat"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_Village_Ward_Secretariat"].ToString().Trim());
                        h1fileProof4view.NavigateUrl = url;
                    }

                    txtGramapanchofc.Text = dtPNPublications.Rows[0]["Gram_Panchayat_Office"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_Village_Ward_Secretariat"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_Village_Ward_Secretariat"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtDatepub.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_Gram_Panchayat_Office"].ToString()))
                    {
                        h2fileGramaPanchayat.Visible = true;
                        hdnGramaPanchayat.Value = dtPNPublications.Rows[0]["Supporting_Doc_Gram_Panchayat_Office"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_Gram_Panchayat_Office"].ToString().Trim());
                        h2fileGramaPanchayat.NavigateUrl = url;
                    }

                    txtTahsildar.Text = dtPNPublications.Rows[0]["Tahasildar_Municipal_Office"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_Tahsildar_Municipal_Office"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_Tahsildar_Municipal_Office"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtTahDate.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_Tahsildar_Municipal_Office"].ToString()))
                    {
                        hfileTahsildar.Visible = true;
                        hdnfileTah.Value = dtPNPublications.Rows[0]["Supporting_Doc_Tahsildar_Municipal_Office"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_Tahsildar_Municipal_Office"].ToString().Trim());
                        hfileTahsildar.NavigateUrl = url;
                    }

                    txtBeat.Text = dtPNPublications.Rows[0]["Beat_of_Tom_Tom"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_Tom_Tom"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_Tom_Tom"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtBeatDate.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_Tom_Tom"].ToString()))
                    {
                        hBeat.Visible = true;
                        hdnBeat.Value = dtPNPublications.Rows[0]["Supporting_Doc_Tom_Tom"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_Tom_Tom"].ToString().Trim());
                        hBeat.NavigateUrl = url;
                    }

                    if (dtPNPublications.Rows[0]["Website"].ToString() != "")
                    {
                        rdWebsite.Items.FindByValue(dtPNPublications.Rows[0]["Website"].ToString()).Selected = true;
                    }
                    txtWebsite.Text = dtPNPublications.Rows[0]["Name_of_the_Website"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_Website"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_Website"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtPubDate6.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_Website"].ToString()))
                    {
                        h1fileProof5view.Visible = true;
                        hdnfileProof5.Value = dtPNPublications.Rows[0]["Supporting_Doc_Website"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_Website"].ToString().Trim());
                        h1fileProof5view.NavigateUrl = url;
                    }

                    if (dtPNPublications.Rows[0]["Affected_Areas"].ToString() != "")
                    {
                        rdAffectedarea.Items.FindByValue(dtPNPublications.Rows[0]["Affected_Areas"].ToString()).Selected = true;
                    }
                    txtPubManner.Text = dtPNPublications.Rows[0]["Published_Manner_AffectedAreas"].ToString();
                    if (dtPNPublications.Rows[0]["Publication_Date_AffectedAreas"].ToString() != "")
                    {
                        string age = dtPNPublications.Rows[0]["Publication_Date_AffectedAreas"].ToString();
                        string[] age2 = age.Split(' ');
                        string[] time = age2[0].Split('/');
                        string age3 = time[1] + "/" + time[0] + "/" + time[2];
                        txtPubDate7.Text = age3;
                    }
                    if (!string.IsNullOrEmpty(dtPNPublications.Rows[0]["Supporting_Doc_AffectedAreas"].ToString()))
                    {
                        h1fileProof6view.Visible = true;
                        hdnfileProof6.Value = dtPNPublications.Rows[0]["Supporting_Doc_AffectedAreas"].ToString();
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtPNPublications.Rows[0]["Supporting_Doc_AffectedAreas"].ToString().Trim());
                        h1fileProof6view.NavigateUrl = url;
                    }
                }
                else
                {
                    pnlform.Visible = true;
                    ClearValues();
                    btnSubmit.Enabled = true;
                    btnSubmit.Text = "Submit";
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','PN Publication Details Not Found','error');", true);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public void ClearValues()
        {
            btnSubmit.Text = "Submit";
            btnSubmit.Enabled = true;
            txtGazetteNo.Text = "";
            txtPubDate2.Text = "";
            txtnameofnewspapper1.Text = "";
            txtPubDate3.Text = "";
            txtnameofnewspapper2.Text = "";
            txtPubDate4.Text = "";
            txtVillSecretariatWard.Text = "";
            txtPubDate5.Text = "";
            txtGramapanchofc.Text = "";
            txtDatepub.Text = "";
            txtTahsildar.Text = "";
            txtTahDate.Text = "";
            txtBeat.Text = "";
            txtBeatDate.Text = "";
            txtWebsite.Text = "";
            txtPubDate6.Text = "";
            txtPubManner.Text = "";
            txtPubDate7.Text = "";

            txtFilepublished.Value = "";
            hdnDate2.Value = "";
            hdnfileProof1.Value = "";
            hdnfileProof2.Value = "";
            hdnfileProof3.Value = "";
            hdnfileProof4.Value = "";
            hdnGramaPanchayat.Value = "";
            hdnfileTah.Value = "";
            hdnBeat.Value = "";
            hdnfileProof5.Value = "";
            hdnfileProof6.Value = "";

            fileProof1.Visible = true;
            fileProof2.Visible = true;
            fileProof3.Visible = true;
            fileProof4.Visible = true;
            fileGramaPanchayat.Visible = true;
            fileTah.Visible = true;
            fileBeat.Visible = true;
            fileProof5.Visible = true;
            fileProof6.Visible = true;

            h1Filepublishedview.Visible = false;
            h1fileProof1View.Visible = false;
            h1fileProof2view.Visible = false;
            h1fileProof3view.Visible = false;
            h1fileProof4view.Visible = false;
            h2fileGramaPanchayat.Visible = false;
            hfileTahsildar.Visible = false;
            hBeat.Visible = false;
            h1fileProof5view.Visible = false;
            h1fileProof6view.Visible = false;

            rdWebsite.ClearSelection();
            rdAffectedarea.ClearSelection();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("PNPublications18ActConsent.aspx");
        }
    }
}