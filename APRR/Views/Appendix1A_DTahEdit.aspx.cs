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
    public partial class Appendix1A_DTahEdit : System.Web.UI.Page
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
                        //divDetails.Visible = false;
                        divDeatilsEdit.Visible = false;
                        divTrees.Visible = false;
                        divDocs.Visible = false;
                        btnSave.Visible = false;

                        divSubDivision.Visible = false;
                        divInterestedParty.Visible = false;
                        divSubDivInterested.Visible = false;
                        string DistID = "";
                        string ProjectID = "", Createdbyid = string.Empty, PNID = string.Empty;  //202211000003
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                        string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                        if (QueryStringparameters != null)
                        {
                            ProjectID = QueryStringparameters[0].Split('=')[1];
                            Createdbyid = QueryStringparameters[1].Split('=')[1];
                            PNID = QueryStringparameters[2].Split('=')[1];
                            hfappid.Value = ProjectID;
                            if (portalUser != null)
                            {
                                hfuserid.Value = portalUser.UserID.ToString();
                                hfrole.Value = portalUser.RoleID.ToString();
                                //ProjectID = portalUser.ProjectID.ToString();
                                //Createdbyid = portalUser.ProjectID.ToString(); ;
                                DistID = portalUser.District_ID;
                            }
                            BindProjects();
                            BindDistricts();

                            ddlDistrict.ClearSelection();
                            ddlDistrict.Items.FindByValue(DistID).Selected = true;
                            ddlDistrict.Enabled = false;
                            //BindMandal();

                            BindDocType();







                            ddlProjectName.ClearSelection();
                            ddlProjectName.Items.FindByValue(Createdbyid).Selected = true;
                            ddlProjectName.Enabled = false;

                            //BindRequisition();

                            BindPNID(PNID);
                            Bindgrid();
                            //BindAppendix1ADetails(ProjectID);
                        }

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
                dtDist = objbal.GetProjectsLAO(hfuserid.Value.Trim(), hfrole.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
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

        public void BindDistricts()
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
                ddlDistrict.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        public void BindPNID(string PNID)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlPNID.Items.Clear();

                //dtDist = objbal.GetProjects(ProjectID); //
                //dtDist = objbal.GetPNIDAG(ddlDistrict.SelectedValue.Trim(), ddlProjectName.SelectedValue.Trim(), hfappid.Value.Trim(), hfrole.Value.Trim());
                //if (dtDist.Rows.Count > 0)
                //{
                //    ddlPNID.DataSource = dtDist;
                //    ddlPNID.DataTextField = "PN_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                //    ddlPNID.DataValueField = "PN_ID";
                //    ddlPNID.DataBind();
                //}
                ddlPNID.Items.Insert(0, new ListItem("Select", ""));
                ddlPNID.Items.Insert(1, new ListItem(PNID, PNID));
                ddlPNID.Items.FindByValue(PNID).Selected = true;
                ddlPNID.Enabled = false;

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void Bindgrid()
        {
            try
            {
                divDetails.Visible = false;
                if (ddlPNID.SelectedIndex > 0)
                {
                    divDetails.Visible = true;
                    BindAppendix1ADetails(hfappid.Value.Trim());
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlPNID_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                divDetails.Visible = false;
                if (ddlPNID.SelectedIndex > 0)
                {
                    divDetails.Visible = true;
                    BindAppendix1ADetails(hfappid.Value.Trim());
                }

            }
            catch (Exception)
            {

                throw;
            }
        }


        //public void BindRequisition()
        //{
        //    try
        //    {
        //        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
        //        UsersBAL objbal = new UsersBAL();
        //        DataTable dtDist = new DataTable();
        //        ddlRequisitionNo.Items.Clear();
        //        dtDist = objbal.Get_Requisiton_Requests_By_ProjectIDDUPTAH(ddlProjectName.SelectedValue.Trim(), ddlDistrict.SelectedItem.Value.Trim());
        //        if (dtDist.Rows.Count > 0)
        //        {
        //            ddlRequisitionNo.DataSource = dtDist;
        //            ddlRequisitionNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name  
        //            ddlRequisitionNo.DataValueField = "Registration_ID";
        //            ddlRequisitionNo.DataBind();
        //        }
        //        ddlRequisitionNo.Items.Insert(0, new ListItem("Select Requisition Number", ""));

        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
        public void BindMandal()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                //ddlMandal.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    //ddlMandal.DataSource = dtMandal;
                    //ddlMandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    //ddlMandal.DataValueField = "MandalID";
                    //ddlMandal.DataBind();

                    ddlMandalNew.DataSource = dtMandal;
                    ddlMandalNew.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandalNew.DataValueField = "MandalID";
                    ddlMandalNew.DataBind();

                }
                //ddlMandal.Items.Insert(0, new ListItem("Select", ""));
                ddlMandalNew.Items.Insert(0, new ListItem("Select", ""));
                // ddlmandal.Items.Insert(0, new ListItem("ALL", "00"));



                //

            }
            catch (Exception ex)
            {


            }

        }

        private void BindAppendix1ADetails(string ProjectID)
        {
            try
            {

                //divDetails.Visible = true;
                btnSave.Visible = false;


                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsAG = new DataSet();
                DataTable dtAG = new DataTable();
                DataTable dtAGChild = new DataTable();
                dsAG = objbal.GetAppendix1ADetailsDTahEdit(ProjectID.Trim(), ddlPNID.SelectedValue.Trim());


                //hlAppendix1DocView.Visible = false;
                //hlAppendix1DPR.Visible = false;
                //hlAppendix1DigitalMap.Visible = false;

                if (dsAG.Tables.Count > 0)
                {
                    dtAG = dsAG.Tables[0];
                }
                if (dsAG.Tables.Count > 1)
                {
                    dtAGChild = dsAG.Tables[1];
                }

                if (dtAG.Rows.Count > 0)
                {
                    lblAutoID.Text = dtAG.Rows[0]["App1_AgriID"].ToString(); // ID,
                    lblApp1_LAO_ID.Text = dtAG.Rows[0]["App1_LAO_ID"].ToString();

                    if (!string.IsNullOrEmpty(dtAG.Rows[0]["DistrictID"].ToString()))
                    {
                        ddlDistrict.ClearSelection();
                        ddlDistrict.Items.FindByValue(dtAG.Rows[0]["DistrictID"].ToString().Trim()).Selected = true;
                        //ddlDistrict.Enabled = false;
                    }

                }
                if (dtAGChild.Rows.Count > 0)
                {
                    ViewState["AGbody"] = dtAGChild;
                    //btnSave.Visible = true;
                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();
                }
                else
                {
                    gvAGFinal.DataSource = dtAGChild;
                    gvAGFinal.DataBind();

                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                if (dsAG.Tables[2].Rows.Count > 0)
                {
                    lblrecordsext.Text = dsAG.Tables[2].Rows[0]["Extent"].ToString();
                    lblrecordscnt.Text = dsAG.Tables[2].Rows[0]["Records"].ToString();
                }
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

        #region " Agriculture "








        protected void gvAGFinal_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvAGFinal.Rows.Count > 0)
                {
                    gvAGFinal.UseAccessibleHeader = true;
                    gvAGFinal.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvAGFinal.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void DeleteDetails(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["AGbody"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["AGbody"] = dt;
                gvAGFinal.DataSource = dt;
                gvAGFinal.DataBind();

                //BindAGFinalData();
            }
            catch (Exception ex)
            {

            }
        }



        protected void gvAGFinal_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblExtentSelection = e.Row.FindControl("lblExtentSelection") as Label;
                    //CheckBox chkAG = e.Row.FindControl("chkAG") as CheckBox;
                    //Label lblIsEdited = e.Row.FindControl("lblIsEdited") as Label;
                    Label lblFlag = e.Row.FindControl("lblFlag") as Label;
                    //


                    if (lblExtentSelection.Text.Trim().ToUpper() == "F")
                    {
                        lblExtentSelection.Text = "Full";
                    }
                    else if (lblExtentSelection.Text.Trim().ToUpper() == "P")
                    {
                        lblExtentSelection.Text = "Part";
                    }



                }
            }
            catch (Exception ex)
            {

            }

        }




        #endregion


        public string savefile(string filetype, FileUpload file)
        {
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["Appendix1Docs"] + ddlProjectName.SelectedValue.Trim() + "\\DTah\\" + filetype + "\\";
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



        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                //ots.DformFilepath = savefile("D-Form", fileuploaddform);
                System.Threading.Thread.Sleep(5000);
                Appendix1Dal appendix1 = new Appendix1Dal();
                //appendix1.Agri_LAO_ChildID = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();
                appendix1.Req_Number = hfappid.Value.Trim();
                appendix1.MandalID = ddlMandalNew.SelectedValue.Trim();
                appendix1.VillageID = ddlVillageNew.SelectedValue.Trim();

                appendix1.RSR_SurveyNo = txtRSRSurveyNo.Text;
                appendix1.RSR_TotalExtent = txtRSRExtent.Text;
                appendix1.RSR_SubDivision = txtRSRSubDivisionNew.Text;
                appendix1.RSR_SubDivisionExtent = txtRSRSubDivExtent.Text;
                appendix1.ClasificationLand = txtLandClassification.Text;
                appendix1.LandTypeID = txtLandType.Text;
                appendix1.KhataNo = txtKhathaNo.Text;
                appendix1.AadharNo = txtAadharNo.Text;
                appendix1.NameOfPattadhar = txtPattadharName.Text;
                appendix1.Father_HusbandName = txtFatherName.Text;
                appendix1.Mobile_Number = txtPhoneNo.Text;
                appendix1.PattadharExtent = txtPattadharExtent.Text;

                string ExtentSelection = "";
                if (rbtnFull.Checked)
                {
                    ExtentSelection = "F";
                }
                else if (rbtnPart.Checked)
                {
                    ExtentSelection = "P";
                }


                appendix1.ExtentSelection = ExtentSelection;
                appendix1.AreaUnderRequisition = txtAreaunderRequisition.Text;
                appendix1.East = txtEast.Text;
                appendix1.West = txtWest.Text;
                appendix1.North = txtNorth.Text;
                appendix1.South = txtSouth.Text;

                string Type = "", SubType = "";
                //if (!string.IsNullOrEmpty(ddlTypeEdit.SelectedValue))
                //{
                //    Type = ddlTypeEdit.SelectedItem.Text;
                //}
                //if (!string.IsNullOrEmpty(ddlSubTypeEdit.SelectedValue))
                //{
                //    SubType = ddlSubTypeEdit.SelectedItem.Text;
                //}

                appendix1.Structure_Type = txtTreesCount.Text.Trim();
                appendix1.Structure_Sub_Type = SubType.Trim();

                //appendix1.Structure_Type = ddlTypeEdit.SelectedItem.Text;
                //appendix1.Structure_Sub_Type = ddlSubTypeEdit.SelectedItem.Text;
                appendix1.Structure_Count = txtCount.Text;

                string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "", AdangalID = "", Adangal_FilePath = "",
                    DFormPattaID = "", DFormPatta_FilePath = "", ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
                    LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
                    FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "",
                    PattadarPassBook_DocNo = "", PattadarPassBook_DocDate = "", OneB_DocNo = "", OneB_DocDate = "",
                    Adangal_DocNo = "", Adangal_DocDate = "", DFormPatta_DocNo = "", DFormPatta_DocDate = "",
                    RegistrationDocument_DocNo = "", EC_DocNo = "", EC_DocDate = "",
                    RegistrationDocument_DocDate = "", LinkDocument_DocNo = "", LinkDocument_DocDate = "",
                    Will_DocNo = "", Will_DocDate = "", FamilyMemberCertificate_DocNo = "", FamilyMemberCertificate_DocDate = "";
                if (ViewState["Docs"] != null)
                {
                    DataTable dt = ViewState["Docs"] as DataTable;
                    if (dt.Rows.Count > 0)
                    {
                        for (int i = 0; i < dt.Rows.Count; i++)
                        {
                            if (dt.Rows[i]["DocID"].ToString() == "1")
                            {
                                PattadarPassBookID = dt.Rows[i]["DocID"].ToString();
                                PattadarPassBook_FilePath = dt.Rows[i]["DocPath"].ToString();
                                PattadarPassBook_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    PattadarPassBook_DocDate = DocDate;
                                }

                            }
                            if (dt.Rows[i]["DocID"].ToString() == "2")
                            {
                                OneBID = dt.Rows[i]["DocID"].ToString();
                                OneB_FilePath = dt.Rows[i]["DocPath"].ToString();
                                OneB_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    OneB_DocDate = DocDate;
                                }
                            }
                            if (dt.Rows[i]["DocID"].ToString() == "3")
                            {
                                AdangalID = dt.Rows[i]["DocID"].ToString();
                                Adangal_FilePath = dt.Rows[i]["DocPath"].ToString();
                                Adangal_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    Adangal_DocDate = DocDate;
                                }
                            }
                            if (dt.Rows[i]["DocID"].ToString() == "4")
                            {
                                DFormPattaID = dt.Rows[i]["DocID"].ToString();
                                DFormPatta_FilePath = dt.Rows[i]["DocPath"].ToString();
                                DFormPatta_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    DFormPatta_DocDate = DocDate;
                                }
                            }
                            if (dt.Rows[i]["DocID"].ToString() == "5")
                            {
                                ECID = dt.Rows[i]["DocID"].ToString();
                                EC_FilePath = dt.Rows[i]["DocPath"].ToString();
                                EC_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    EC_DocDate = DocDate;
                                }
                            }
                            if (dt.Rows[i]["DocID"].ToString() == "6")
                            {
                                RegistrationDocumentID = dt.Rows[i]["DocID"].ToString();
                                RegistrationDocument_FilePath = dt.Rows[i]["DocPath"].ToString();
                                RegistrationDocument_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    RegistrationDocument_DocDate = DocDate;
                                }
                            }
                            if (dt.Rows[i]["DocID"].ToString() == "7")
                            {
                                LinkDocumentID = dt.Rows[i]["DocID"].ToString();
                                LinkDocument_FilePath = dt.Rows[i]["DocPath"].ToString();
                                LinkDocument_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    LinkDocument_DocDate = DocDate;
                                }
                            }
                            if (dt.Rows[i]["DocID"].ToString() == "8")
                            {
                                WillID = dt.Rows[i]["DocID"].ToString();
                                Will_FilePath = dt.Rows[i]["DocPath"].ToString();
                                Will_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    Will_DocDate = DocDate;
                                }
                            }
                            if (dt.Rows[i]["DocID"].ToString() == "9")
                            {
                                FamilyMemberCertificateID = dt.Rows[i]["DocID"].ToString();
                                FamilyMemberCertificate_FilePath = dt.Rows[i]["DocPath"].ToString();
                                FamilyMemberCertificate_DocNo = dt.Rows[i]["DocNo"].ToString();
                                string DocDate = "";
                                if (!string.IsNullOrEmpty(dt.Rows[i]["DocDate"].ToString()))
                                {
                                    string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
                                    if (strary.Length > 0)
                                    {
                                        DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
                                    }
                                    FamilyMemberCertificate_DocDate = DocDate;
                                }
                            }
                        }
                    }

                }

                appendix1.PattadarPassBookID = PattadarPassBookID;
                appendix1.PattadarPassBook_FilePath = PattadarPassBook_FilePath;
                appendix1.PattadarPassBook_DocNo = PattadarPassBook_DocNo;
                appendix1.PattadarPassBook_DocDate = PattadarPassBook_DocDate;

                appendix1.OneBID = OneBID;
                appendix1.OneB_FilePath = OneB_FilePath;
                appendix1.OneB_DocNo = OneB_DocNo;
                appendix1.OneB_DocDate = OneB_DocDate;

                appendix1.AdangalID = AdangalID;
                appendix1.Adangal_FilePath = Adangal_FilePath;
                appendix1.Adangal_DocNo = Adangal_DocNo;
                appendix1.Adangal_DocDate = Adangal_DocDate;

                appendix1.DFormPattaID = DFormPattaID;
                appendix1.DFormPatta_FilePath = DFormPatta_FilePath;
                appendix1.DFormPatta_DocNo = DFormPatta_DocNo;
                appendix1.DFormPatta_DocDate = DFormPatta_DocDate;

                appendix1.ECID = ECID;
                appendix1.EC_FilePath = EC_FilePath;
                appendix1.EC_DocNo = EC_DocNo;
                appendix1.EC_DocDate = EC_DocDate;

                appendix1.RegistrationDocumentID = RegistrationDocumentID;
                appendix1.RegistrationDocument_FilePath = RegistrationDocument_FilePath;
                appendix1.RegistrationDocument_DocNo = RegistrationDocument_DocNo;
                appendix1.RegistrationDocument_DocDate = RegistrationDocument_DocDate;

                appendix1.LinkDocumentID = LinkDocumentID;
                appendix1.LinkDocument_FilePath = LinkDocument_FilePath;
                appendix1.LinkDocument_DocNo = LinkDocument_DocNo;
                appendix1.LinkDocument_DocDate = LinkDocument_DocDate;

                appendix1.WillID = WillID;
                appendix1.Will_FilePath = Will_FilePath;
                appendix1.Will_DocNo = Will_DocNo;
                appendix1.Will_DocDate = Will_DocDate;

                appendix1.FamilyMemberCertificateID = FamilyMemberCertificateID;
                appendix1.FamilyMemberCertificate_FilePath = FamilyMemberCertificate_FilePath;
                appendix1.FamilyMemberCertificate_DocNo = FamilyMemberCertificate_DocNo;
                appendix1.FamilyMemberCertificate_DocDate = FamilyMemberCertificate_DocDate;

                appendix1.Agri_LAO_ChildID = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();

                appendix1.Create_By = hfuserid.Value.Trim();

                appendix1.PNID = ddlPNID.SelectedValue.Trim();

                Appendix1Bal objbal = new Appendix1Bal();

                #region " Sub Division "


                DataTable dtSubDiv = new DataTable();
                dtSubDiv.Columns.AddRange(new DataColumn[6] { new DataColumn("Sub_DivisionNo"), new DataColumn("Extent"), new DataColumn("East")
                                                                        , new DataColumn("West"), new DataColumn("North"), new DataColumn("South")});

                DataTable dtParty = new DataTable();
                dtParty.Columns.AddRange(new DataColumn[26] { new DataColumn("CategoryID"), new DataColumn("OtherCategory"),
                                                             new DataColumn("Name"), new DataColumn("FatherName"), new DataColumn("AadhaarNo"),
                                                            new DataColumn("MobileNo"),
                                                            new DataColumn("Remarks"), new DataColumn("Remarks_Doc_Path"),
                        //new DataColumn("Doc_TypeID"), new DataColumn("Doc_Path"),

                        new DataColumn("PattadarPassBookID"),  new DataColumn("PattadarPassBook_FilePath"),
                        new DataColumn("OneBID"),  new DataColumn("OneB_FilePath"),
                        new DataColumn("AdangalID"),  new DataColumn("Adangal_FilePath"),
                        new DataColumn("DFormPattaID"),  new DataColumn("DFormPatta_FilePath"),
                        new DataColumn("ECID"),  new DataColumn("EC_FilePath"),
                        new DataColumn("RegistrationDocumentID"),  new DataColumn("RegistrationDocument_FilePath"),
                        new DataColumn("LinkDocumentID"),  new DataColumn("LinkDocument_FilePath"),
                        new DataColumn("WillID"),  new DataColumn("Will_FilePath"),
                        new DataColumn("FamilyMemberCertificateID"),  new DataColumn("FamilyMemberCertificate_FilePath")

                                                            });
                string SubdivFilepath = "";
                //if (rbtnPart.Checked)
                //{
                if (!string.IsNullOrEmpty(txtSubDivNo.Text) && !string.IsNullOrEmpty(txtExtent.Text) && !string.IsNullOrEmpty(txtEastB.Text) &&
                !string.IsNullOrEmpty(txtWestB.Text) && !string.IsNullOrEmpty(txtNorthB.Text) && !string.IsNullOrEmpty(txtSouthB.Text))
                {
                    dtSubDiv.Rows.Add(txtSubDivNo.Text.Trim(), txtExtent.Text, txtEastB.Text, txtWestB.Text, txtNorthB.Text, txtSouthB.Text);
                    if (flSuddivrecord.HasFile)
                    {
                        SubdivFilepath = savefile("Edit\\Docs\\1A\\SubDiv\\", flSuddivrecord);
                    }
                    else if (!string.IsNullOrEmpty(txtSuddivrecord.Value))
                    {
                        SubdivFilepath = txtSuddivrecord.Value;
                    }

                }
                appendix1.Sub_Division_FilePath = SubdivFilepath;

                if (ViewState["Party"] != null)
                {
                    DataTable dt = ViewState["Party"] as DataTable;
                    if (dt.Rows.Count > 0)
                    {
                        for (int i = 0; i < dt.Rows.Count; i++)
                        {

                            dtParty.Rows.Add(dt.Rows[i]["CategoryID"].ToString(), dt.Rows[i]["OtherCategory"].ToString(), dt.Rows[i]["Name"].ToString(),
                                dt.Rows[i]["FatherName"].ToString(), dt.Rows[i]["AadhaarNo"].ToString(), dt.Rows[i]["MobileNo"].ToString(),
                                //dt.Rows[i]["Doc_TypeID"].ToString(), dt.Rows[i]["Doc_Path"].ToString(), 
                                dt.Rows[i]["Remarks"].ToString(), dt.Rows[i]["Remarks_Doc_Path"].ToString(),

                                dt.Rows[i]["PattadarPassBookID"].ToString(), dt.Rows[i]["PattadarPassBook_FilePath"].ToString(),
                                dt.Rows[i]["OneBID"].ToString(), dt.Rows[i]["OneB_FilePath"].ToString(),
                                dt.Rows[i]["AdangalID"].ToString(), dt.Rows[i]["Adangal_FilePath"].ToString(),
                                dt.Rows[i]["DFormPattaID"].ToString(), dt.Rows[i]["DFormPatta_FilePath"].ToString(),
                                dt.Rows[i]["ECID"].ToString(), dt.Rows[i]["EC_FilePath"].ToString(),
                                dt.Rows[i]["RegistrationDocumentID"].ToString(), dt.Rows[i]["RegistrationDocument_FilePath"].ToString(),
                                dt.Rows[i]["LinkDocumentID"].ToString(), dt.Rows[i]["LinkDocument_FilePath"].ToString(),
                                dt.Rows[i]["WillID"].ToString(), dt.Rows[i]["Will_FilePath"].ToString(),
                                dt.Rows[i]["FamilyMemberCertificateID"].ToString(), dt.Rows[i]["FamilyMemberCertificate_FilePath"].ToString()

                                );
                        }

                    }
                }




                //}
                //appdx1A.Agri_LAO_ChildID = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();
                appendix1.Agri_SubDiv_Type = dtSubDiv;
                appendix1.Agri_Int_Parties_Type = dtParty;
                //appdx1A.Create_By = hfuserid.Value.Trim();

                appendix1.ProjectID = ddlProjectName.SelectedValue.Trim();
                //appdx1A.RequisitionNo = hfappid.Value.Trim();
                #endregion

                #region " Subdivision & Claimant "

                DataTable dtSubdivIntParty = new DataTable();
                dtSubdivIntParty.Columns.AddRange(new DataColumn[31] {new DataColumn("App1_AgriChildID"), new DataColumn("CategoryID"), new DataColumn("OtherCategory"),
                                                            new DataColumn("RSR_SubDivision"), new DataColumn("RSR_SubDivisionExtent"),new DataColumn("AadhaarNo"),
                                                            new DataColumn("Mobile_Number"),new DataColumn("NameOfPattadhar"), new DataColumn("Father_HusbandName"),
                                                            new DataColumn("East"), new DataColumn("West"), new DataColumn("North"), new DataColumn("South"),
                                                            new DataColumn("PattadarPassBookID"),  new DataColumn("PattadarPassBook_FilePath"),
                                                            new DataColumn("OneBID"),  new DataColumn("OneB_FilePath"),
                                                            new DataColumn("AdangalID"),  new DataColumn("Adangal_FilePath"),
                                                            new DataColumn("DFormPattaID"),  new DataColumn("DFormPatta_FilePath"),
                                                            new DataColumn("ECID"),  new DataColumn("EC_FilePath"),
                                                            new DataColumn("RegistrationDocumentID"),  new DataColumn("RegistrationDocument_FilePath"),
                                                            new DataColumn("LinkDocumentID"),  new DataColumn("LinkDocument_FilePath"),
                                                            new DataColumn("WillID"),  new DataColumn("Will_FilePath"),
                                                            new DataColumn("FamilyMemberCertificateID"),  new DataColumn("FamilyMemberCertificate_FilePath")

                                                            });
                if (ViewState["SIParty"] != null && rbtnlstSubdivIntParty.SelectedItem.Value.Trim() == "Y")
                {
                    DataTable dt = ViewState["SIParty"] as DataTable;
                    if (dt.Rows.Count > 0)
                    {
                        for (int i = 0; i < dt.Rows.Count; i++)
                        {
                            dtSubdivIntParty.Rows.Add(lblApp1_Agri_Child_LAO_IDEdit.Text.Trim(), dt.Rows[i]["CategoryID"].ToString(), dt.Rows[i]["OtherCategory"].ToString(),
                                 dt.Rows[i]["Sub_DivisionNo"].ToString(), dt.Rows[i]["Extent"].ToString(),
                                 dt.Rows[i]["AadhaarNo"].ToString(), dt.Rows[i]["MobileNo"].ToString(),
                                 dt.Rows[i]["Name"].ToString(), dt.Rows[i]["FatherName"].ToString(),
                                 dt.Rows[i]["East"].ToString(), dt.Rows[i]["West"].ToString(),
                                 dt.Rows[i]["North"].ToString(), dt.Rows[i]["South"].ToString(),
                                dt.Rows[i]["PattadarPassBookID"].ToString(), dt.Rows[i]["PattadarPassBook_FilePath"].ToString(),
                                dt.Rows[i]["OneBID"].ToString(), dt.Rows[i]["OneB_FilePath"].ToString(),
                                dt.Rows[i]["AdangalID"].ToString(), dt.Rows[i]["Adangal_FilePath"].ToString(),
                                dt.Rows[i]["DFormPattaID"].ToString(), dt.Rows[i]["DFormPatta_FilePath"].ToString(),
                                dt.Rows[i]["ECID"].ToString(), dt.Rows[i]["EC_FilePath"].ToString(),
                                dt.Rows[i]["RegistrationDocumentID"].ToString(), dt.Rows[i]["RegistrationDocument_FilePath"].ToString(),
                                dt.Rows[i]["LinkDocumentID"].ToString(), dt.Rows[i]["LinkDocument_FilePath"].ToString(),
                                dt.Rows[i]["WillID"].ToString(), dt.Rows[i]["Will_FilePath"].ToString(),
                                dt.Rows[i]["FamilyMemberCertificateID"].ToString(), dt.Rows[i]["FamilyMemberCertificate_FilePath"].ToString()

                                );
                        }

                    }
                }

                appendix1.Agri_SubD_Intere_Part = dtSubdivIntParty;
                appendix1.Subdiv_Flag = rbtnlstSubDiv.SelectedItem.Value.Trim();
                appendix1.InterestedParty_Flag = rbtnlstIntParty.SelectedItem.Value.Trim();
                appendix1.Subdiv_InterestedParty_Flag = rbtnlstSubdivIntParty.SelectedItem.Value.Trim();




                #endregion

                DataTable result = objbal.UpdateAppendix1ACOEditNew(appendix1);


                if (result != null && result.Rows.Count > 0 && !string.IsNullOrEmpty(result.Rows[0]["ID"].ToString()) &&
                            result.Rows[0]["ID"].ToString().Trim() == "1")
                {

                    #region " Trees Flow "

                    Appendix1Dal appendix1T = new Appendix1Dal();
                    appendix1T.LandType = "1";// rbtnlstAGNonAG.SelectedItem.Value.Trim();
                    appendix1T.ProjectID = ddlProjectName.SelectedValue;
                    appendix1T.ReqID = hfappid.Value.Trim(); // ddlappno.SelectedValue.Trim();
                    appendix1T.PNID = ddlPNID.SelectedValue.Trim();
                    appendix1T.DistrictID = ddlDistrict.SelectedValue.Trim();
                    appendix1T.MandalID = ddlMandalNew.SelectedValue.Trim();
                    appendix1T.VillageID = ddlVillageNew.SelectedValue.Trim();


                    #region " Table Type "

                    DataTable dtTData = new DataTable();

                    dtTData.Columns.AddRange(new DataColumn[12] {
                            new DataColumn("Rowid"), new DataColumn("NameOfFarmer"), new DataColumn("AadharNo"),new DataColumn("RSR_SurveyNo"),new DataColumn("Extent"),
                            new DataColumn("Catagery"),new DataColumn("Type_of_Catagery"),new DataColumn("Catagery_Cnt"),new DataColumn("Received_Date"),
                            new DataColumn("Forword_Date"),new DataColumn("Status"), new DataColumn("Remarks")
                        });
                    if (gvTreeStructCorpDetails.Rows.Count > 0)
                    {
                        foreach (GridViewRow row in gvTreeStructCorpDetails.Rows)
                        {
                            if (row.RowType == DataControlRowType.DataRow)
                            {
                                Label lblUnique_Rowid = row.FindControl("lblUnique_Rowid") as Label;
                                Label lblTableName = row.FindControl("lblTableName") as Label;
                                Label lblNameOfPattadhar = row.FindControl("lblNameOfPattadhar") as Label;
                                Label lblAadharNo = row.FindControl("lblAadharNo") as Label;
                                Label lblRSR_SubDivision = row.FindControl("lblRSR_SubDivision") as Label;
                                Label lblExtent = row.FindControl("lblExtent") as Label;
                                Label lblStructures = row.FindControl("lblStructures") as Label;
                                Label lblType_of_Structure = row.FindControl("lblType_of_Structure") as Label;
                                TextBox txtTreesCount = row.FindControl("txtTreesCount") as TextBox;
                                Label lblDateofreceived = row.FindControl("lblDateofreceived") as Label;
                                Label lblDateofForward = row.FindControl("lblDateofForward") as Label;
                                //Label lblStatus = row.FindControl("lblStatus") as Label;
                                TextBox txtRemarks = row.FindControl("txtRemarks") as TextBox;


                                //string Date = "2023-08-22";
                                string ForwardDate = DateTime.Now.ToString("yyyy-MM-dd");

                                for (int intdex = 0; intdex < dtTData.Rows.Count; intdex++)
                                {
                                   if (dtTData.Rows[intdex]["Rowid"].ToString().Trim().ToUpper() != lblUnique_Rowid.Text.Trim().ToUpper()
                                   && dtTData.Rows[intdex]["NameOfFarmer"].ToString().Trim().ToUpper() != lblNameOfPattadhar.Text.Trim().ToUpper()
                                   && dtTData.Rows[intdex]["AadharNo"].ToString().Trim().ToUpper() != lblAadharNo.Text.Trim().ToUpper()
                                   && dtTData.Rows[intdex]["RSR_SurveyNo"].ToString().Trim().ToUpper() != lblRSR_SubDivision.Text.Trim().ToUpper()
                                   && dtTData.Rows[intdex]["Extent"].ToString().Trim().ToUpper() != lblExtent.Text.Trim().ToUpper()
                                   && dtTData.Rows[intdex]["Catagery"].ToString().Trim().ToUpper() != lblStructures.Text.Trim().ToUpper()
                                   && dtTData.Rows[intdex]["Type_of_Catagery"].ToString().Trim().ToUpper() != lblType_of_Structure.Text.Trim().ToUpper()
                                   && dtTData.Rows[intdex]["Catagery_Cnt"].ToString().Trim().ToUpper() != txtTreesCount.Text.Trim().ToUpper()

                                   )
                                    {
                                        dtTData.Rows.Add(lblUnique_Rowid.Text.Trim(), lblNameOfPattadhar.Text.Trim(), lblAadharNo.Text.Trim(),
                                           lblRSR_SubDivision.Text.Trim(),
                                          lblExtent.Text.Trim(), lblStructures.Text.Trim(), lblType_of_Structure.Text.Trim(), txtTreesCount.Text.Trim(),
                                          lblDateofreceived.Text.Trim(), ForwardDate.Trim(), "", txtRemarks.Text
                                          );


                                    }
                                }

                               


                            }
                        }
                    }
                    #endregion
                    if (dtTData.Rows.Count>0)
                    {
                        appendix1T.PNwiseType_RR_TRESS_FLOW = dtTData;
                        appendix1T.CreatedBy = hfuserid.Value.Trim();

                        int resultTrees = objbal.SavePNwiseTreesDetails(appendix1T);
                    }
                    
                   
                    gvTreeStructCorpDetails.DataSource = null;
                    gvTreeStructCorpDetails.DataBind();
                    divTrees.Visible = false;

                    #endregion

                    clearSibDivControlls();
                    clearControlls();
                    BindAppendix1ADetails(hfappid.Value);

                    

                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to Deputy Inspector of Survey','success');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Interested Party Details already exists','error');", true);
                }

            }
            catch (Exception ex)
            {

                throw;
            }
        }

        //protected void btnSave_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        //ots.DformFilepath = savefile("D-Form", fileuploaddform);

        //        Appendix1Dal appendix1 = new Appendix1Dal();
        //        //appendix1.Agri_LAO_ChildID = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();
        //        appendix1.Req_Number = hfappid.Value.Trim();
        //        appendix1.MandalID = ddlMandalNew.SelectedValue.Trim();
        //        appendix1.VillageID = ddlVillageNew.SelectedValue.Trim();

        //        appendix1.RSR_SurveyNo = txtRSRSurveyNo.Text;
        //        appendix1.RSR_TotalExtent = txtRSRExtent.Text;
        //        appendix1.RSR_SubDivision = txtRSRSubDivisionNew.Text;
        //        appendix1.RSR_SubDivisionExtent = txtRSRSubDivExtent.Text;
        //        appendix1.ClasificationLand = txtLandClassification.Text;
        //        appendix1.LandTypeID = txtLandType.Text;
        //        appendix1.KhataNo = txtKhathaNo.Text;
        //        appendix1.AadharNo = txtAadharNo.Text;
        //        appendix1.NameOfPattadhar = txtPattadharName.Text;
        //        appendix1.Father_HusbandName = txtFatherName.Text;
        //        appendix1.Mobile_Number = txtPhoneNo.Text;
        //        appendix1.PattadharExtent = txtPattadharExtent.Text;

        //        string ExtentSelection = "";
        //        if (rbtnFull.Checked)
        //        {
        //            ExtentSelection = "F";
        //        }
        //        else if (rbtnPart.Checked)
        //        {
        //            ExtentSelection = "P";
        //        }


        //        appendix1.ExtentSelection = ExtentSelection;
        //        appendix1.AreaUnderRequisition = txtAreaunderRequisition.Text;
        //        appendix1.East = txtEast.Text;
        //        appendix1.West = txtWest.Text;
        //        appendix1.North = txtNorth.Text;
        //        appendix1.South = txtSouth.Text;

        //        string Type = "", SubType = "";
        //        if (!string.IsNullOrEmpty(ddlTypeEdit.SelectedValue))
        //        {
        //            Type = ddlTypeEdit.SelectedItem.Text;
        //        }
        //        if (!string.IsNullOrEmpty(ddlSubTypeEdit.SelectedValue))
        //        {
        //            SubType = ddlSubTypeEdit.SelectedItem.Text;
        //        }

        //        appendix1.Structure_Type = Type.Trim();
        //        appendix1.Structure_Sub_Type = SubType.Trim();

        //        //appendix1.Structure_Type = ddlTypeEdit.SelectedItem.Text;
        //        //appendix1.Structure_Sub_Type = ddlSubTypeEdit.SelectedItem.Text;
        //        appendix1.Structure_Count = txtCount.Text;

        //        string PattadarPassBookID = "", PattadarPassBook_FilePath = "", OneBID = "", OneB_FilePath = "", AdangalID = "", Adangal_FilePath = "",
        //            DFormPattaID = "", DFormPatta_FilePath = "", ECID = "", EC_FilePath = "", RegistrationDocumentID = "", RegistrationDocument_FilePath = "",
        //            LinkDocumentID = "", LinkDocument_FilePath = "", WillID = "", Will_FilePath = "",
        //            FamilyMemberCertificateID = "", FamilyMemberCertificate_FilePath = "",
        //            PattadarPassBook_DocNo = "", PattadarPassBook_DocDate = "", OneB_DocNo = "", OneB_DocDate = "",
        //            Adangal_DocNo = "", Adangal_DocDate = "", DFormPatta_DocNo = "", DFormPatta_DocDate = "",
        //            RegistrationDocument_DocNo = "", EC_DocNo = "", EC_DocDate = "",
        //            RegistrationDocument_DocDate = "", LinkDocument_DocNo = "", LinkDocument_DocDate = "",
        //            Will_DocNo = "", Will_DocDate = "", FamilyMemberCertificate_DocNo = "", FamilyMemberCertificate_DocDate = ""; 
        //        if (ViewState["Docs"] != null)
        //        {
        //            DataTable dt = ViewState["Docs"] as DataTable;
        //            if (dt.Rows.Count > 0)
        //            {
        //                for (int i = 0; i < dt.Rows.Count; i++)
        //                {
        //                    if (dt.Rows[i]["DocID"].ToString() == "1")
        //                    {
        //                        PattadarPassBookID = dt.Rows[i]["DocID"].ToString();
        //                        PattadarPassBook_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        PattadarPassBook_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        PattadarPassBook_DocDate = DocDate;
        //                    }
        //                    if (dt.Rows[i]["DocID"].ToString() == "2")
        //                    {
        //                        OneBID = dt.Rows[i]["DocID"].ToString();
        //                        OneB_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        OneB_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        OneB_DocDate = DocDate;
        //                    }
        //                    if (dt.Rows[i]["DocID"].ToString() == "3")
        //                    {
        //                        AdangalID = dt.Rows[i]["DocID"].ToString();
        //                        Adangal_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        Adangal_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        Adangal_DocDate = DocDate;
        //                    }
        //                    if (dt.Rows[i]["DocID"].ToString() == "4")
        //                    {
        //                        DFormPattaID = dt.Rows[i]["DocID"].ToString();
        //                        DFormPatta_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        DFormPatta_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        DFormPatta_DocDate = DocDate;
        //                    }
        //                    if (dt.Rows[i]["DocID"].ToString() == "5")
        //                    {
        //                        ECID = dt.Rows[i]["DocID"].ToString();
        //                        EC_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        EC_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        EC_DocDate = DocDate;
        //                    }
        //                    if (dt.Rows[i]["DocID"].ToString() == "6")
        //                    {
        //                        RegistrationDocumentID = dt.Rows[i]["DocID"].ToString();
        //                        RegistrationDocument_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        RegistrationDocument_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        RegistrationDocument_DocDate = DocDate;
        //                    }
        //                    if (dt.Rows[i]["DocID"].ToString() == "7")
        //                    {
        //                        LinkDocumentID = dt.Rows[i]["DocID"].ToString();
        //                        LinkDocument_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        LinkDocument_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        LinkDocument_DocDate = DocDate;
        //                    }
        //                    if (dt.Rows[i]["DocID"].ToString() == "8")
        //                    {
        //                        WillID = dt.Rows[i]["DocID"].ToString();
        //                        Will_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        Will_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        Will_DocDate = DocDate;
        //                    }
        //                    if (dt.Rows[i]["DocID"].ToString() == "9")
        //                    {
        //                        FamilyMemberCertificateID = dt.Rows[i]["DocID"].ToString();
        //                        FamilyMemberCertificate_FilePath = dt.Rows[i]["DocPath"].ToString();
        //                        FamilyMemberCertificate_DocNo = dt.Rows[i]["DocNo"].ToString();
        //                        string DocDate = "";
        //                        string[] strary = dt.Rows[i]["DocDate"].ToString().Split('/');
        //                        if (strary.Length > 0)
        //                        {
        //                            DocDate = strary[2] + "-" + strary[1] + "-" + strary[0];
        //                        }
        //                        FamilyMemberCertificate_DocDate = DocDate;
        //                    }
        //                }
        //            }

        //        }

        //        appendix1.PattadarPassBookID = PattadarPassBookID;
        //        appendix1.PattadarPassBook_FilePath = PattadarPassBook_FilePath;
        //        appendix1.PattadarPassBook_DocNo = PattadarPassBook_DocNo;
        //        appendix1.PattadarPassBook_DocDate = PattadarPassBook_DocDate;

        //        appendix1.OneBID = OneBID;
        //        appendix1.OneB_FilePath = OneB_FilePath;
        //        appendix1.OneB_DocNo = OneB_DocNo;
        //        appendix1.OneB_DocDate = OneB_DocDate;

        //        appendix1.AdangalID = AdangalID;
        //        appendix1.Adangal_FilePath = Adangal_FilePath;
        //        appendix1.Adangal_DocNo = Adangal_DocNo;
        //        appendix1.Adangal_DocDate = Adangal_DocDate;

        //        appendix1.DFormPattaID = DFormPattaID;
        //        appendix1.DFormPatta_FilePath = DFormPatta_FilePath;
        //        appendix1.DFormPatta_DocNo = DFormPatta_DocNo;
        //        appendix1.DFormPatta_DocDate = DFormPatta_DocDate;

        //        appendix1.ECID = ECID;
        //        appendix1.EC_FilePath = EC_FilePath;
        //        appendix1.EC_DocNo = EC_DocNo;
        //        appendix1.EC_DocDate = EC_DocDate;

        //        appendix1.RegistrationDocumentID = RegistrationDocumentID;
        //        appendix1.RegistrationDocument_FilePath = RegistrationDocument_FilePath;
        //        appendix1.RegistrationDocument_DocNo = RegistrationDocument_DocNo;
        //        appendix1.RegistrationDocument_DocDate = RegistrationDocument_DocDate;

        //        appendix1.LinkDocumentID = LinkDocumentID;
        //        appendix1.LinkDocument_FilePath = LinkDocument_FilePath;
        //        appendix1.LinkDocument_DocNo = LinkDocument_DocNo;
        //        appendix1.LinkDocument_DocDate = LinkDocument_DocDate;

        //        appendix1.WillID = WillID;
        //        appendix1.Will_FilePath = Will_FilePath;
        //        appendix1.Will_DocNo = Will_DocNo;
        //        appendix1.Will_DocDate = Will_DocDate;

        //        appendix1.FamilyMemberCertificateID = FamilyMemberCertificateID;
        //        appendix1.FamilyMemberCertificate_FilePath = FamilyMemberCertificate_FilePath;
        //        appendix1.FamilyMemberCertificate_DocNo = FamilyMemberCertificate_DocNo;
        //        appendix1.FamilyMemberCertificate_DocDate = FamilyMemberCertificate_DocDate;

        //        appendix1.Agri_LAO_ChildID = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();

        //        appendix1.Create_By = hfuserid.Value.Trim();

        //        appendix1.PNID = ddlPNID.SelectedValue.Trim();

        //        Appendix1Bal objbal = new Appendix1Bal();

        //        int result =  objbal.UpdateAppendix1ACOEdit(appendix1);


        //        if (result > 0)
        //        {
        //            if (rbtnPart.Checked)
        //            {
        //                //if (hfSubDiv.Value.Trim() == "1")
        //                //{
        //                Appendix1Dal appdx1A = new Appendix1Dal();
        //                DataTable dtSubDiv = new DataTable();
        //                dtSubDiv.Columns.AddRange(new DataColumn[6] { new DataColumn("Sub_DivisionNo"), new DataColumn("Extent"), new DataColumn("East")
        //                                                                , new DataColumn("West"), new DataColumn("North"), new DataColumn("South")});
        //                if (!string.IsNullOrEmpty(txtSubDivNo.Text) && !string.IsNullOrEmpty(txtExtent.Text) && !string.IsNullOrEmpty(txtEastB.Text) &&
        //                    !string.IsNullOrEmpty(txtWestB.Text) && !string.IsNullOrEmpty(txtNorthB.Text) && !string.IsNullOrEmpty(txtSouthB.Text))
        //                {
        //                    dtSubDiv.Rows.Add(txtSubDivNo.Text.Trim(), txtExtent.Text, txtEastB.Text, txtWestB.Text, txtNorthB.Text, txtSouthB.Text);
        //                }

        //                DataTable dtParty = new DataTable();
        //                dtParty.Columns.AddRange(new DataColumn[26] { new DataColumn("CategoryID"), new DataColumn("OtherCategory"),
        //                                                     new DataColumn("Name"), new DataColumn("FatherName"), new DataColumn("AadhaarNo"),
        //                                                    new DataColumn("MobileNo"),
        //                                                    new DataColumn("Remarks"), new DataColumn("Remarks_Doc_Path"),
        //                //new DataColumn("Doc_TypeID"), new DataColumn("Doc_Path"),

        //                new DataColumn("PattadarPassBookID"),  new DataColumn("PattadarPassBook_FilePath"),
        //                new DataColumn("OneBID"),  new DataColumn("OneB_FilePath"),
        //                new DataColumn("AdangalID"),  new DataColumn("Adangal_FilePath"),
        //                new DataColumn("DFormPattaID"),  new DataColumn("DFormPatta_FilePath"),
        //                new DataColumn("ECID"),  new DataColumn("EC_FilePath"),
        //                new DataColumn("RegistrationDocumentID"),  new DataColumn("RegistrationDocument_FilePath"),
        //                new DataColumn("LinkDocumentID"),  new DataColumn("LinkDocument_FilePath"),
        //                new DataColumn("WillID"),  new DataColumn("Will_FilePath"),
        //                new DataColumn("FamilyMemberCertificateID"),  new DataColumn("FamilyMemberCertificate_FilePath")

        //                                                    });
        //                if (ViewState["Party"] != null)
        //                {
        //                    DataTable dt = ViewState["Party"] as DataTable;
        //                    if (dt.Rows.Count > 0)
        //                    {
        //                        for (int i = 0; i < dt.Rows.Count; i++)
        //                        {
        //                            dtParty.Rows.Add(dt.Rows[i]["CategoryID"].ToString(), dt.Rows[i]["OtherCategory"].ToString(), dt.Rows[i]["Name"].ToString(),
        //                                dt.Rows[i]["FatherName"].ToString(), dt.Rows[i]["AadhaarNo"].ToString(), dt.Rows[i]["MobileNo"].ToString(),
        //                                //dt.Rows[i]["Doc_TypeID"].ToString(), dt.Rows[i]["Doc_Path"].ToString(), 
        //                                dt.Rows[i]["Remarks"].ToString(), dt.Rows[i]["Remarks_Doc_Path"].ToString(),

        //                                dt.Rows[i]["PattadarPassBookID"].ToString(), dt.Rows[i]["PattadarPassBook_FilePath"].ToString(),
        //                                dt.Rows[i]["OneBID"].ToString(), dt.Rows[i]["OneB_FilePath"].ToString(),
        //                                dt.Rows[i]["AdangalID"].ToString(), dt.Rows[i]["Adangal_FilePath"].ToString(),
        //                                dt.Rows[i]["DFormPattaID"].ToString(), dt.Rows[i]["DFormPatta_FilePath"].ToString(),
        //                                dt.Rows[i]["ECID"].ToString(), dt.Rows[i]["EC_FilePath"].ToString(),
        //                                dt.Rows[i]["RegistrationDocumentID"].ToString(), dt.Rows[i]["RegistrationDocument_FilePath"].ToString(),
        //                                dt.Rows[i]["LinkDocumentID"].ToString(), dt.Rows[i]["LinkDocument_FilePath"].ToString(),
        //                                dt.Rows[i]["WillID"].ToString(), dt.Rows[i]["Will_FilePath"].ToString(),
        //                                dt.Rows[i]["FamilyMemberCertificateID"].ToString(), dt.Rows[i]["FamilyMemberCertificate_FilePath"].ToString()

        //                                );
        //                        }

        //                    }
        //                }

        //                appdx1A.Agri_LAO_ChildID = lblApp1_Agri_Child_LAO_IDEdit.Text.Trim();
        //                appdx1A.Agri_SubDiv_Type = dtSubDiv;
        //                appdx1A.Agri_Int_Parties_Type = dtParty;
        //                appdx1A.Create_By = hfuserid.Value.Trim();

        //                appdx1A.ProjectID = ddlProjectName.SelectedValue.Trim();
        //                appdx1A.RequisitionNo = hfappid.Value.Trim();


        //                DataTable subresult = objbal.SaveAppendix1ASubDivParty(appdx1A);
        //                if (subresult != null && subresult.Rows.Count > 0 && !string.IsNullOrEmpty(subresult.Rows[0]["ID"].ToString()) &&
        //                    subresult.Rows[0]["ID"].ToString().Trim() == "1"
        //                    )
        //                {
        //                    clearSibDivControlls();
        //                    clearControlls();
        //                    BindAppendix1ADetails(hfappid.Value);
        //                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to Deputy Tahsildar','success');", true);

        //                }
        //                else
        //                {
        //                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Interested Party Details already exists','error');", true);
        //                }
        //            }
        //            else
        //            {
        //                clearSibDivControlls();
        //                clearControlls();
        //                BindAppendix1ADetails(hfappid.Value);
        //                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Details Forwarded to Deputy Tahsildar','success');", true);

        //            }
        //        }
        //        else
        //        {
        //            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Saved Un-Successfully');", true);
        //        }

        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}


        public void clearSibDivControlls()
        {
            try
            {
                txtSubDivNo.Text = ""; txtExtent.Text = ""; txtEastB.Text = ""; txtWestB.Text = ""; txtNorthB.Text = ""; txtSouthB.Text = "";

                gvParty.DataSource = null;
                gvParty.DataBind();
                //hfSubDiv.Value = "0";

                ViewState["Party"] = null;

                divSubDivision.Visible = false;

                divInterestedParty.Visible = false;


                ViewState["SIParty"] = null;
                gvSIParty.DataSource = null;
                gvSIParty.DataBind();
                divSubdivInterestedParty.Visible = false;

                divSubDivInterested.Visible = false;

            }
            catch (Exception)
            {

                throw;
            }


        }


        public void clearControlls()
        {
            try
            {
                divDeatilsEdit.Visible = false;
                btnSave.Visible = false;
                gvDocs.DataSource = null;
                gvDocs.DataBind();

                ViewState["Docs"] = null;

                divDocs.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }


        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            try
            {
                //Response.Redirect("/APRR/Views/Appendix1BComp.aspx");

                string url = "/APRR/Views/Appendix1B_DTahEdit.aspx?" + QStringEncDecrypt.Encrypt("APPID=" + hfappid.Value + "&PID=" + ddlProjectName.SelectedValue.ToString() + "&PNID=" + ddlPNID.SelectedValue.ToString());
                Response.Redirect(url, true);

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void chkAG_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                divTrees.Visible = false;
                GridViewRow item = (sender as CheckBox).NamingContainer as GridViewRow;

                CheckBox chkAG = (CheckBox)item.FindControl("chkAG");
                divDeatilsEdit.Visible = false;
                divDocs.Visible = false;

                ddlSelecrDocName.ClearSelection();

                divSubDivision.Visible = false;
                divInterestedParty.Visible = false;
                divSubDivInterested.Visible = false;
                divSubdivInterestedParty.Visible = false;
                btnSave.Visible = false;

                if (chkAG.Checked == true)
                {
                    divDeatilsEdit.Visible = true;

                    divDocs.Visible = true;

                    btnSave.Visible = true;


                    Label lblChildAutoID = (Label)item.FindControl("lblChildAutoID");

                    foreach (GridViewRow row in gvAGFinal.Rows)
                    {
                        Label lblChildAutoID1 = row.FindControl("lblChildAutoID") as Label;
                        CheckBox chkAG1 = (CheckBox)row.FindControl("chkAG");
                        if (lblChildAutoID1.Text.Trim() != lblChildAutoID.Text.Trim())
                        {
                            chkAG1.Checked = false;
                        }
                    }

                    Label lblIsEdited = (Label)item.FindControl("lblIsEdited");

                    Label lblMandalID = (Label)item.FindControl("lblMandalID");
                    Label lblVillageID = (Label)item.FindControl("lblVillageID");

                    Label lblRSRSurveyNo = (Label)item.FindControl("lblRSRSurveyNo");
                    Label lblRSRExtent = (Label)item.FindControl("lblRSRExtent");
                    Label lblRSRSubDivision = (Label)item.FindControl("lblRSRSubDivision");
                    Label lblRSRSubDivExtent = (Label)item.FindControl("lblRSRSubDivExtent");
                    //Label txtLandClassification = (Label)item.FindControl("txtLandClassification");
                    Label lblLandClassificationID = (Label)item.FindControl("lblLandClassificationID");
                    Label lblLandTypeID = (Label)item.FindControl("lblLandTypeID");

                    Label lblKhathaNo = (Label)item.FindControl("lblKhathaNo");
                    Label lblAadharNo = (Label)item.FindControl("lblAadharNo");
                    Label lblPattadharName = (Label)item.FindControl("lblPattadharName");
                    Label lblFatherName = (Label)item.FindControl("lblFatherName");
                    Label lblPhoneNo = (Label)item.FindControl("lblPhoneNo");
                    Label lblPattadharExtent = (Label)item.FindControl("lblPattadharExtent");

                    Label lblExtentSelection = (Label)item.FindControl("lblExtentSelection");
                    //RadioButton rbtnFull = (RadioButton)item.FindControl("rbtnFull");
                    //RadioButton rbtnPart = (RadioButton)item.FindControl("rbtnPart");



                    string FullPart = "";
                    //if (rbtnFull.Checked)
                    //{
                    //    FullPart = "Full";
                    //}
                    //else if (rbtnPart.Checked)
                    //{
                    //    FullPart = "Part";
                    //}

                    Label lblAreaunderRequisition = (Label)item.FindControl("lblAreaunderRequisition");
                    Label lblEast = (Label)item.FindControl("lblEast");
                    Label lblWest = (Label)item.FindControl("lblWest");
                    Label lblNorth = (Label)item.FindControl("lblNorth");
                    Label lblSouth = (Label)item.FindControl("lblSouth");
                    Label lblApp1_Agri_Child_LAO_ID = (Label)item.FindControl("lblApp1_Agri_Child_LAO_ID");
                    Label lblFlag = (Label)item.FindControl("lblFlag");

                    Label lblType = (Label)item.FindControl("lblType");
                    //Label lblSubType = (Label)item.FindControl("lblSubType");
                    Label lblCount = (Label)item.FindControl("lblCount");

                    lblChildAutoIDEdit.Text = lblChildAutoID.Text;

                    lblApp1_Agri_Child_LAO_IDEdit.Text = lblApp1_Agri_Child_LAO_ID.Text;

                    lblFlagEdit.Text = lblFlag.Text;

                    ViewState["ChildAutoID"] = lblChildAutoID.Text;
                    lblIsEdited.Text = lblIsEdited.Text;

                    UsersBAL objbal = new UsersBAL();
                    DataTable dtMandal = new DataTable();

                    dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                    //ddlMandal.Items.Clear();
                    if (dtMandal.Rows.Count > 0)
                    {

                        ddlMandalNew.DataSource = dtMandal;
                        ddlMandalNew.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                        ddlMandalNew.DataValueField = "MandalID";
                        ddlMandalNew.DataBind();

                    }

                    ddlMandalNew.Items.Insert(0, new ListItem("Select", ""));

                    ddlMandalNew.ClearSelection();
                    ddlMandalNew.Items.FindByValue(lblMandalID.Text.Trim()).Selected = true;


                    DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalNew.SelectedValue.ToString().Trim());
                    ddlVillageNew.Items.Clear();
                    if (dtvill.Rows.Count > 0)
                    {
                        ddlVillageNew.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                        ddlVillageNew.DataTextField = "VillageName";
                        ddlVillageNew.DataValueField = "VillageID";
                        ddlVillageNew.DataBind();
                    }
                    ddlVillageNew.Items.Insert(0, new ListItem("Select", ""));

                    ddlVillageNew.ClearSelection();
                    ddlVillageNew.Items.FindByValue(lblVillageID.Text.Trim()).Selected = true;

                    txtRSRSurveyNo.Text = lblRSRSurveyNo.Text;
                    txtRSRExtent.Text = lblRSRExtent.Text;

                    txtRSRSubDivisionNew.Text = lblRSRSubDivision.Text;
                    txtRSRSubDivExtent.Text = lblRSRSubDivExtent.Text;

                    Appendix1Bal objbal1 = new Appendix1Bal();

                    #region "Classification Of Land  "

                    txtLandClassification.Text = lblLandClassificationID.Text.Trim();

                    //DataTable dtLand = new DataTable();
                    //dtLand = objbal1.GetNonAGClassificationOfLand();
                    //ddlLandClassification.Items.Clear();
                    //if (dtLand.Rows.Count > 0)
                    //{
                    //    ddlLandClassification.DataSource = dtLand;
                    //    ddlLandClassification.DataTextField = "TeluguDescription"; //ID,Description, TeluguDescription
                    //    ddlLandClassification.DataValueField = "TeluguDescription";
                    //    ddlLandClassification.DataBind();
                    //}
                    //ddlLandClassification.Items.Insert(0, new ListItem("Select", ""));
                    //if (!string.IsNullOrEmpty(lblLandClassificationID.Text))
                    //{
                    //    ddlLandClassification.ClearSelection();
                    //    ddlLandClassification.Items.FindByValue(lblLandClassificationID.Text.Trim()).Selected = true;
                    //}

                    #endregion

                    #region " Land Type "

                    txtLandType.Text = lblLandTypeID.Text.Trim();

                    //DataTable dtLandType = new DataTable();
                    //dtLandType = objbal1.GetAGLandType();
                    //ddlLandType.Items.Clear();
                    //if (dtLandType.Rows.Count > 0)
                    //{
                    //    ddlLandType.DataSource = dtLandType;
                    //    ddlLandType.DataTextField = "LandTypeNameTelugu"; //LandTypeId,LandTypeName, LandTypeNameTelugu
                    //    ddlLandType.DataValueField = "LandTypeNameTelugu";
                    //    ddlLandType.DataBind();
                    //}
                    //ddlLandType.Items.Insert(0, new ListItem("Select", ""));
                    //if (!string.IsNullOrEmpty(lblLandTypeID.Text))
                    //{
                    //    ddlLandType.ClearSelection();
                    //    ddlLandType.Items.FindByValue(lblLandTypeID.Text.Trim()).Selected = true;
                    //}

                    #endregion

                    #region " Type "
                    //DataTable dtType = new DataTable();
                    //dtType = objbal1.GetNonAGType();
                    //ddlTypeEdit.Items.Clear();
                    //if (dtType.Rows.Count > 0)
                    //{
                    //    ddlTypeEdit.DataSource = dtType;
                    //    ddlTypeEdit.DataTextField = "TypeName"; //TypeId,TypeName
                    //    ddlTypeEdit.DataValueField = "TypeId";
                    //    ddlTypeEdit.DataBind();
                    //}
                    //ddlTypeEdit.Items.Insert(0, new ListItem("Select", ""));

                    //if (!string.IsNullOrEmpty(lblType.Text))
                    //{
                    //    ddlTypeEdit.ClearSelection();
                    //    ddlTypeEdit.Items.FindByText(lblType.Text.Trim()).Selected = true;
                    //}

                    #endregion

                    #region " Sub Type "

                    //DataTable dtSubType = new DataTable();
                    //dtSubType = objbal1.GetAppendix1AGSubType(ddlTypeEdit.SelectedItem.Value.Trim());
                    //ddlSubTypeEdit.Items.Clear();
                    //if (dtSubType.Rows.Count > 0)
                    //{
                    //    ddlSubTypeEdit.DataSource = dtSubType;
                    //    ddlSubTypeEdit.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                    //    ddlSubTypeEdit.DataValueField = "SubTypeId";
                    //    ddlSubTypeEdit.DataBind();
                    //}
                    //ddlSubTypeEdit.Items.Insert(0, new ListItem("Select", ""));
                    //if (!string.IsNullOrEmpty(lblSubType.Text))
                    //{
                    //    ddlSubTypeEdit.ClearSelection();
                    //    ddlSubTypeEdit.Items.FindByText(lblSubType.Text.Trim()).Selected = true;
                    //}

                    txtTreesCount.Text = lblType.Text;
                    txtCount.Text = lblCount.Text;

                    #endregion

                    txtKhathaNo.Text = lblKhathaNo.Text;
                    txtAadharNo.Text = lblAadharNo.Text;
                    txtPattadharName.Text = lblPattadharName.Text;
                    txtFatherName.Text = lblFatherName.Text;
                    txtPhoneNo.Text = lblPhoneNo.Text;
                    txtPattadharExtent.Text = lblPattadharExtent.Text;

                    rbtnFull.Checked = false;
                    rbtnPart.Checked = false;

                    if (!string.IsNullOrEmpty(lblExtentSelection.Text) && lblExtentSelection.Text.Trim().ToUpper() == "FULL")
                    {
                        rbtnFull.Checked = true;
                        divSubDivInterested.Visible = true;
                    }
                    else
                    {
                        divSubDivInterested.Visible = true;
                        rbtnPart.Checked = true;
                    }

                    txtAreaunderRequisition.Text = lblAreaunderRequisition.Text;
                    txtEast.Text = lblEast.Text;
                    txtWest.Text = lblWest.Text;
                    txtNorth.Text = lblNorth.Text;
                    txtSouth.Text = lblSouth.Text;

                    Label lblPattadarPassBookID = (Label)item.FindControl("lblPattadarPassBookID");
                    Label lblPattadarPassBook_FilePath = (Label)item.FindControl("lblPattadarPassBook_FilePath");
                    Label lblPattadarPassBook_DocNo = (Label)item.FindControl("lblPattadarPassBook_DocNo");
                    Label lblPattadarPassBook_DocDate = (Label)item.FindControl("lblPattadarPassBook_DocDate");

                    Label lblOneBID = (Label)item.FindControl("lblOneBID");
                    Label lblOneB_FilePath = (Label)item.FindControl("lblOneB_FilePath");
                    Label lblOneB_DocNo = (Label)item.FindControl("lblOneB_DocNo");
                    Label lblOneB_DocDate = (Label)item.FindControl("lblOneB_DocDate");

                    Label lblAdangalID = (Label)item.FindControl("lblAdangalID");
                    Label lblAdangal_FilePath = (Label)item.FindControl("lblAdangal_FilePath");
                    Label lblAdangal_DocNo = (Label)item.FindControl("lblAdangal_DocNo");
                    Label lblAdangal_DocDate = (Label)item.FindControl("lblAdangal_DocDate");

                    Label lblDFormPattaID = (Label)item.FindControl("lblDFormPattaID");
                    Label lblDFormPatta_FilePath = (Label)item.FindControl("lblDFormPatta_FilePath");
                    Label lblDFormPatta_DocNo = (Label)item.FindControl("lblDFormPatta_DocNo");
                    Label lblDFormPatta_DocDate = (Label)item.FindControl("lblDFormPatta_DocDate");

                    Label lblECID = (Label)item.FindControl("lblECID");
                    Label lblEC_FilePath = (Label)item.FindControl("lblEC_FilePath");
                    Label lblEC_DocNo = (Label)item.FindControl("lblEC_DocNo");
                    Label lblEC_DocDate = (Label)item.FindControl("lblEC_DocDate");

                    Label lblRegistrationDocumentID = (Label)item.FindControl("lblRegistrationDocumentID");
                    Label lblRegistrationDocument_FilePath = (Label)item.FindControl("lblRegistrationDocument_FilePath");
                    Label lblRegistrationDocument_DocNo = (Label)item.FindControl("lblRegistrationDocument_DocNo");
                    Label lblRegistrationDocument_DocDate = (Label)item.FindControl("lblRegistrationDocument_DocDate");

                    Label lblLinkDocumentID = (Label)item.FindControl("lblLinkDocumentID");
                    Label lblLinkDocument_FilePath = (Label)item.FindControl("lblLinkDocument_FilePath");
                    Label lblLinkDocument_DocNo = (Label)item.FindControl("lblLinkDocument_DocNo");
                    Label lblLinkDocument_DocDate = (Label)item.FindControl("lblLinkDocument_DocDate");

                    Label lblWillID = (Label)item.FindControl("lblWillID");
                    Label lblWill_FilePath = (Label)item.FindControl("lblWill_FilePath");
                    Label lblWill_DocNo = (Label)item.FindControl("lblWill_DocNo");
                    Label lblWill_DocDate = (Label)item.FindControl("lblWill_DocDate");

                    Label lblFamilyMemberCertificateID = (Label)item.FindControl("lblFamilyMemberCertificateID");
                    Label lblFamilyMemberCertificate_FilePath = (Label)item.FindControl("lblFamilyMemberCertificate_FilePath");
                    Label lblFamilyMemberCertificate_DocNo = (Label)item.FindControl("lblFamilyMemberCertificate_DocNo");
                    Label lblFamilyMemberCertificate_DocDate = (Label)item.FindControl("lblFamilyMemberCertificate_DocDate");

                    Label lblPattadarPassBookName = (Label)item.FindControl("lblPattadarPassBookName");
                    Label lblOneBName = (Label)item.FindControl("lblOneBName");
                    Label lblAdangalName = (Label)item.FindControl("lblAdangalName");
                    Label lblDFormPattaName = (Label)item.FindControl("lblDFormPattaName");
                    Label lblECName = (Label)item.FindControl("lblECName");
                    Label lblRegistrationDocumentName = (Label)item.FindControl("lblRegistrationDocumentName");
                    Label lblLinkDocumentName = (Label)item.FindControl("lblLinkDocumentName");
                    Label lblWillName = (Label)item.FindControl("lblWillName");
                    Label lblFamilyMemberCertificateName = (Label)item.FindControl("lblFamilyMemberCertificateName");

                    DataTable dt1 = new DataTable();
                    dt1.Columns.AddRange(new DataColumn[5] { new DataColumn("DocID"), new DataColumn("DocName"), new DataColumn("DocPath"),
                    new DataColumn("DocNo"),new DataColumn("DocDate")});
                    if (!string.IsNullOrEmpty(lblPattadarPassBookName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblPattadarPassBookID.Text, lblPattadarPassBookName.Text, lblPattadarPassBook_FilePath.Text
                            , lblPattadarPassBook_DocNo.Text, lblPattadarPassBook_DocDate.Text);
                    }
                    if (!string.IsNullOrEmpty(lblOneBName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblOneBID.Text, lblOneBName.Text, lblOneB_FilePath.Text, lblOneB_DocNo.Text, lblOneB_DocDate.Text);
                    }
                    if (!string.IsNullOrEmpty(lblAdangalName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblAdangalID.Text, lblAdangalName.Text, lblAdangal_FilePath.Text, lblAdangal_DocNo.Text, lblAdangal_DocDate.Text);
                    }
                    if (!string.IsNullOrEmpty(lblDFormPattaName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblDFormPattaID.Text, lblDFormPattaName.Text, lblDFormPatta_FilePath.Text, lblDFormPatta_DocNo.Text, lblDFormPatta_DocDate.Text);
                    }
                    if (!string.IsNullOrEmpty(lblECName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblECID.Text, lblECName.Text, lblEC_FilePath.Text, lblEC_DocNo.Text, lblEC_DocDate.Text);
                    }
                    if (!string.IsNullOrEmpty(lblRegistrationDocumentName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblRegistrationDocumentID.Text, lblRegistrationDocumentName.Text, lblRegistrationDocument_FilePath.Text,
                            lblRegistrationDocument_DocNo.Text, lblRegistrationDocument_DocDate.Text);
                    }
                    if (!string.IsNullOrEmpty(lblLinkDocumentName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblLinkDocumentID.Text, lblLinkDocumentName.Text, lblLinkDocument_FilePath.Text, lblLinkDocument_DocNo.Text, lblLinkDocument_DocDate.Text);
                    }
                    if (!string.IsNullOrEmpty(lblWillName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblWillID.Text, lblWillName.Text, lblWill_FilePath.Text, lblWill_DocNo.Text, lblWill_DocDate.Text);
                    }
                    if (!string.IsNullOrEmpty(lblFamilyMemberCertificateName.Text.Trim()))
                    {
                        dt1.Rows.Add(lblFamilyMemberCertificateID.Text, lblFamilyMemberCertificateName.Text, lblFamilyMemberCertificate_FilePath.Text
                            , lblFamilyMemberCertificate_DocNo.Text, lblFamilyMemberCertificate_DocDate.Text);
                    }

                    ViewState["Docs"] = dt1;

                    gvDocs.DataSource = dt1;
                    gvDocs.DataBind();

                    Label lblSubdiv_Flag = (Label)item.FindControl("lblSubdiv_Flag");
                    Label lblInterestedParty_Flag = (Label)item.FindControl("lblInterestedParty_Flag");
                    Label lblSubdiv_InterestedParty_Flag = (Label)item.FindControl("lblSubdiv_InterestedParty_Flag");





                    DataSet dsSubDiv = new DataSet();
                    dsSubDiv = objbal1.GetAppendix1ASubDivInterestedPartyDetails(lblApp1_Agri_Child_LAO_ID.Text.Trim());

                    #region " Subdivision "
                    rbtnlstSubDiv.ClearSelection();
                    rbtnlstSubDiv.Items.FindByValue(lblSubdiv_Flag.Text.Trim()).Selected = true;

                    if (rbtnlstSubDiv.SelectedItem.Value == "Y")
                    {
                        divSubDivision.Visible = true;
                        DataTable dtSubDiv = new DataTable();
                        txtSubDivNo.Text = ""; txtExtent.Text = ""; txtEastB.Text = ""; txtWestB.Text = ""; txtNorthB.Text = ""; txtSouthB.Text = "";
                        hlSuddivrecord.Visible = false;
                        if (dsSubDiv.Tables.Count > 0)
                        {
                            dtSubDiv = dsSubDiv.Tables[0];
                            if (dtSubDiv.Rows.Count > 0)
                            {
                                txtSubDivNo.Text = dtSubDiv.Rows[0]["Sub_DivisionNo"].ToString();
                                txtExtent.Text = dtSubDiv.Rows[0]["Extent"].ToString();
                                txtEastB.Text = dtSubDiv.Rows[0]["East"].ToString();
                                txtWestB.Text = dtSubDiv.Rows[0]["West"].ToString();
                                txtNorthB.Text = dtSubDiv.Rows[0]["North"].ToString();
                                txtSouthB.Text = dtSubDiv.Rows[0]["South"].ToString();

                                if (!string.IsNullOrEmpty(dtSubDiv.Rows[0]["Sub_Division_FilePath"].ToString()))
                                {
                                    hlSuddivrecord.Visible = true;
                                    txtSuddivrecord.Value = dtSubDiv.Rows[0]["Sub_Division_FilePath"].ToString();
                                    string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(dtSubDiv.Rows[0]["Sub_Division_FilePath"].ToString().Trim());
                                    hlSuddivrecord.NavigateUrl = url;
                                }
                                //Sub_Division_FilePath
                            }
                        }
                    }
                    #endregion

                    #region " Interested Pary "

                    rbtnlstIntParty.ClearSelection();
                    rbtnlstIntParty.Items.FindByValue(lblInterestedParty_Flag.Text.Trim()).Selected = true;
                    DataTable dtInterestedParty = new DataTable();

                    DataTable dtDocType = new DataTable();
                    dtDocType = objbal1.GetDocTypeAG();

                    if (rbtnlstIntParty.SelectedItem.Value == "Y")
                    {
                        divInterestedParty.Visible = true;
                        txtOther.Visible = false;
                        BindCategory();



                        //CategoryID	DocID	DocName	Path
                        gvPartyDoc.DataSource = dtDocType;
                        gvPartyDoc.DataBind();


                        //Agri_U_ID,Agri_LAO_ChildID,Sub_DivisionNo,Extent,East,West,North,South

                        //,Agri_LAO_ChildID,CategoryID,OtherCategory,Name,FatherName,AadhaarNo,MobileNo,Doc_TypeID,Doc_Path,Remarks,Remarks_Doc_Path


                        if (dsSubDiv.Tables.Count > 1)
                        {
                            dtInterestedParty = dsSubDiv.Tables[1];
                        }

                        ViewState["Party"] = dtInterestedParty;



                    }
                    gvParty.DataSource = dtInterestedParty;
                    gvParty.DataBind();
                    #endregion

                    #region " Subdivision & Claimant "

                    rbtnlstSubdivIntParty.ClearSelection();
                    rbtnlstSubdivIntParty.Items.FindByValue(lblSubdiv_InterestedParty_Flag.Text.Trim()).Selected = true;
                    DataTable dtSI = new DataTable();
                    if (rbtnlstSubdivIntParty.SelectedItem.Value == "Y")
                    {
                        divSubdivInterestedParty.Visible = true;
                        dtSI = objbal1.GetAppendix1ASIDetails(lblApp1_Agri_Child_LAO_ID.Text.Trim());
                        ViewState["SIParty"] = dtSI;

                        SIBindCategory();

                        gvSIPartyDoc.DataSource = dtDocType;
                        gvSIPartyDoc.DataBind();
                        txtSIOther.Visible = false;
                    }
                    gvSIParty.DataSource = dtSI;
                    gvSIParty.DataBind();

                    #endregion



                    #region " Trees Flow "
                    //lblApp1_LAO_AutoID
                    Label lblApp1_LAO_AutoID = (Label)item.FindControl("lblApp1_LAO_AutoID");


                    if (!string.IsNullOrEmpty(lblChildAutoID.Text))
                    {
                        divTrees.Visible = true;
                        Appendix1Bal objAppbal = new Appendix1Bal();
                        DataTable dtTrees = new DataTable();
                        dtTrees = objAppbal.GetPNwiseTreesDetailsNew(lblChildAutoID.Text.Trim());
                        gvTreeStructCorpDetails.DataSource = dtTrees;
                        gvTreeStructCorpDetails.DataBind();
                    }


                    #endregion

                }

            }
            catch (Exception)
            {


                throw;
            }
        }

        

        protected void ddlTypeEdit_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                //DropDownList ddlType = (DropDownList)sender;
                //GridViewRow row = (GridViewRow)ddlType.Parent.Parent;
                //Label lblSubType = row.FindControl("lblSubType") as Label;
                //DropDownList ddlSubType = row.FindControl("ddlSubType") as DropDownList;
                #region " Sub Type  "
                //DataTable dtSubType = new DataTable();
                //dtSubType = objbal.GetAppendix1AGSubType(ddlTypeEdit.SelectedItem.Value.Trim());
                //ddlSubTypeEdit.Items.Clear();
                //if (dtSubType.Rows.Count > 0)
                //{
                //    ddlSubTypeEdit.DataSource = dtSubType;
                //    ddlSubTypeEdit.DataTextField = "SubTypeName"; //TypeId,SubTypeId,SubTypeName 
                //    ddlSubTypeEdit.DataValueField = "SubTypeId";
                //    ddlSubTypeEdit.DataBind();
                //}
                //ddlSubTypeEdit.Items.Insert(0, new ListItem("Select", ""));

                #endregion

            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlMandalNew_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandalNew.SelectedValue.ToString().Trim());
                ddlVillageNew.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillageNew.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillageNew.DataTextField = "VillageName";
                    ddlVillageNew.DataValueField = "VillageID";
                    ddlVillageNew.DataBind();
                }
                ddlVillageNew.Items.Insert(0, new ListItem("Select", ""));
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
                //string Email = ((TextBox)gvEmailMobileDetails.FooterRow.FindControl("txtEmail_ID")).Text;
                //string Phoneno = ((TextBox)gvEmailMobileDetails.FooterRow.FindControl("txtPhone_No")).Text;//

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
                            docpath = savefile("Edit\\Docs\\1A\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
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
                        docpath = savefile("Edit\\Docs\\1A\\" + ddlSelecrDocName.SelectedItem.Text, flDoc);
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


        #region  " Add Interested Party "

        public void BindCategory()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlCategoryP.Items.Clear();

                //dtDist = objbal.GetProjects(ProjectID); //
                dtDist = objbal.GetAGCategory();
                if (dtDist.Rows.Count > 0)
                {
                    ddlCategoryP.DataSource = dtDist;
                    ddlCategoryP.DataTextField = "CategoryName"; //ID,CategoryName
                    ddlCategoryP.DataValueField = "ID";
                    ddlCategoryP.DataBind();
                }
                ddlCategoryP.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnAddParty_Click(object sender, EventArgs e)
        {
            try
            {
                if (ViewState["Party"] == null)
                {
                    DataTable dt1 = new DataTable();
                    dt1.Columns.AddRange(new DataColumn[27] { new DataColumn("CategoryID"), new DataColumn("Category"),new DataColumn("OtherCategory"),
                                                             new DataColumn("Name"), new DataColumn("FatherName"), new DataColumn("AadhaarNo"),
                                                            new DataColumn("MobileNo"),
                        new DataColumn("PattadarPassBookID"),  new DataColumn("PattadarPassBook_FilePath"),
                        new DataColumn("OneBID"),  new DataColumn("OneB_FilePath"),
                        new DataColumn("AdangalID"),  new DataColumn("Adangal_FilePath"),
                        new DataColumn("DFormPattaID"),  new DataColumn("DFormPatta_FilePath"),
                        new DataColumn("ECID"),  new DataColumn("EC_FilePath"),
                        new DataColumn("RegistrationDocumentID"),  new DataColumn("RegistrationDocument_FilePath"),
                        new DataColumn("LinkDocumentID"),  new DataColumn("LinkDocument_FilePath"),
                        new DataColumn("WillID"),  new DataColumn("Will_FilePath"),
                        new DataColumn("FamilyMemberCertificateID"),  new DataColumn("FamilyMemberCertificate_FilePath"),

                        new DataColumn("Remarks"), new DataColumn("Remarks_Doc_Path")
                    });

                    ViewState["Party"] = dt1;
                }

                string PattadarPassBookID = "0", PattadarPassBook_FilePath = "", OneBID = "0", OneB_FilePath = "", AdangalID = "0", Adangal_FilePath = "",
                   DFormPattaID = "0", DFormPatta_FilePath = "", ECID = "0", EC_FilePath = "", RegistrationDocumentID = "0", RegistrationDocument_FilePath = "",
                   LinkDocumentID = "0", LinkDocument_FilePath = "", WillID = "0", Will_FilePath = "",
                   FamilyMemberCertificateID = "0", FamilyMemberCertificate_FilePath = "";

                DataTable dtspace = new DataTable();
                DataTable dt = (DataTable)ViewState["Party"];
                if (dt != null && dt.Rows.Count > 0)
                {
                    bool itemExists = false;
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                        {
                            //if (dt.Rows[intdex]["CategoryID"].ToString().Trim().ToUpper() == ddlCategoryP.SelectedValue.Trim().ToUpper() &&
                            //    dt.Rows[intdex]["Name"].ToString().Trim().ToUpper() == txtNameP.Text.Trim().ToUpper() &&
                            //    dt.Rows[intdex]["FatherName"].ToString().Trim().ToUpper() == txtFatherNameP.Text.Trim().ToUpper() &&
                            //    dt.Rows[intdex]["AadhaarNo"].ToString().Trim().ToUpper() == txtAadharNoP.Text.Trim().ToUpper() &&
                            //    dt.Rows[intdex]["MobileNo"].ToString().Trim().ToUpper() == txtMobileNoP.Text.Trim().ToUpper())
                            if (dt.Rows[intdex]["CategoryID"].ToString().Trim().ToUpper() == ddlCategoryP.SelectedValue.Trim().ToUpper() &&
                              dt.Rows[intdex]["Name"].ToString().Trim().ToUpper() == txtNameP.Text.Trim().ToUpper() &&
                              dt.Rows[intdex]["FatherName"].ToString().Trim().ToUpper() == txtFatherNameP.Text.Trim().ToUpper() )
                            {
                                itemExists = true;
                                break;
                            }
                        }
                    }

                    if (itemExists)
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Interested Party Details already Added','error');", true);
                    }
                    else
                    {
                        string OtherCat = "";
                        if (ddlCategoryP.SelectedValue.Trim() == "99")
                        {
                            OtherCat = txtOther.Text;
                        }
                        string docpath = "";
                        //if (flUploadDocumentP.HasFile)
                        //{
                        //    docpath = savefile("Edit\\Docs\\1A\\" + ddlUploadDocumentP.SelectedItem.Text, flUploadDocumentP);
                        //}

                        #region " Party Docs "

                        if (gvPartyDoc.Rows.Count > 0)
                        {
                            foreach (GridViewRow row in gvPartyDoc.Rows)
                            {
                                Label lblPatta_Type = row.FindControl("lblPatta_Type") as Label;
                                Label lblid = row.FindControl("lblid") as Label;
                                FileUpload flUploadDocumentP = row.FindControl("flUploadDocumentP") as FileUpload;

                                if (lblid.Text.Trim() == "1" && flUploadDocumentP.HasFile)
                                {
                                    PattadarPassBookID = lblid.Text;
                                    PattadarPassBook_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "2" && flUploadDocumentP.HasFile)
                                {
                                    OneBID = lblid.Text;
                                    OneB_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "3" && flUploadDocumentP.HasFile)
                                {
                                    AdangalID = lblid.Text;
                                    Adangal_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "4" && flUploadDocumentP.HasFile)
                                {
                                    DFormPattaID = lblid.Text;
                                    DFormPatta_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "5" && flUploadDocumentP.HasFile)
                                {
                                    ECID = lblid.Text;
                                    EC_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "6" && flUploadDocumentP.HasFile)
                                {
                                    RegistrationDocumentID = lblid.Text;
                                    RegistrationDocument_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "7" && flUploadDocumentP.HasFile)
                                {
                                    LinkDocumentID = lblid.Text;
                                    LinkDocument_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "8" && flUploadDocumentP.HasFile)
                                {
                                    WillID = lblid.Text;
                                    Will_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "9" && flUploadDocumentP.HasFile)
                                {
                                    FamilyMemberCertificateID = lblid.Text;
                                    FamilyMemberCertificate_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                            }
                        }

                        #endregion

                        string Supportdocpath = "";
                        if (flObj.HasFile)
                        {
                            Supportdocpath = savefile("Edit\\Docs\\1A\\Objections", flObj);
                        }

                        //dt.Rows.Add(ddlCategoryP.SelectedValue.Trim(), ddlCategoryP.SelectedItem.Text, OtherCat, txtNameP.Text, txtFatherNameP.Text,
                        // txtAadharNoP.Text, txtMobileNoP.Text, ddlUploadDocumentP.SelectedValue, ddlUploadDocumentP.SelectedItem.Text, docpath,
                        // txtRemarksObj.Text, Supportdocpath);
                        dt.Rows.Add(ddlCategoryP.SelectedValue.Trim(), ddlCategoryP.SelectedItem.Text, OtherCat, txtNameP.Text, txtFatherNameP.Text,
                        txtAadharNoP.Text, txtMobileNoP.Text,
                        PattadarPassBookID, PattadarPassBook_FilePath, OneBID, OneB_FilePath, AdangalID, Adangal_FilePath,
                        DFormPattaID, DFormPatta_FilePath, ECID, EC_FilePath, RegistrationDocumentID, RegistrationDocument_FilePath,
                        LinkDocumentID, LinkDocument_FilePath, WillID, Will_FilePath, FamilyMemberCertificateID, FamilyMemberCertificate_FilePath,
                        txtRemarksObj.Text, Supportdocpath);
                        ViewState["Party"] = dt;
                        gvParty.DataSource = dt;
                        gvParty.DataBind();
                    }
                }
                else
                {
                    string OtherCat = "";
                    if (ddlCategoryP.SelectedValue.Trim() == "99")
                    {
                        OtherCat = txtOther.Text;
                    }
                    string docpath = "";
                    //if (flUploadDocumentP.HasFile)
                    //{
                    //    docpath = savefile("Edit\\Docs\\1A\\" + ddlUploadDocumentP.SelectedItem.Text, flUploadDocumentP);
                    //}
                    #region " Party Docs "

                    if (gvPartyDoc.Rows.Count > 0)
                    {
                        foreach (GridViewRow row in gvPartyDoc.Rows)
                        {
                            Label lblPatta_Type = row.FindControl("lblPatta_Type") as Label;
                            Label lblid = row.FindControl("lblid") as Label;
                            FileUpload flUploadDocumentP = row.FindControl("flUploadDocumentP") as FileUpload;

                            if (lblid.Text.Trim() == "1" && flUploadDocumentP.HasFile)
                            {
                                PattadarPassBookID = lblid.Text;
                                PattadarPassBook_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "2" && flUploadDocumentP.HasFile)
                            {
                                OneBID = lblid.Text;
                                OneB_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "3" && flUploadDocumentP.HasFile)
                            {
                                AdangalID = lblid.Text;
                                Adangal_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "4" && flUploadDocumentP.HasFile)
                            {
                                DFormPattaID = lblid.Text;
                                DFormPatta_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "5" && flUploadDocumentP.HasFile)
                            {
                                ECID = lblid.Text;
                                EC_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "6" && flUploadDocumentP.HasFile)
                            {
                                RegistrationDocumentID = lblid.Text;
                                RegistrationDocument_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "7" && flUploadDocumentP.HasFile)
                            {
                                LinkDocumentID = lblid.Text;
                                LinkDocument_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "8" && flUploadDocumentP.HasFile)
                            {
                                WillID = lblid.Text;
                                Will_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "9" && flUploadDocumentP.HasFile)
                            {
                                FamilyMemberCertificateID = lblid.Text;
                                FamilyMemberCertificate_FilePath = savefile("Edit\\Docs\\1A\\InteParty\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                        }
                    }

                    #endregion
                    string Supportdocpath = "";
                    if (flObj.HasFile)
                    {
                        Supportdocpath = savefile("Edit\\Docs\\1A\\Objections", flObj);
                    }

                    //dt.Rows.Add(txtRemarksObj.Text, docpath);


                    dt.Rows.Add(ddlCategoryP.SelectedValue.Trim(), ddlCategoryP.SelectedItem.Text, OtherCat, txtNameP.Text, txtFatherNameP.Text,
                        txtAadharNoP.Text, txtMobileNoP.Text,
                        PattadarPassBookID, PattadarPassBook_FilePath, OneBID, OneB_FilePath, AdangalID, Adangal_FilePath,
                        DFormPattaID, DFormPatta_FilePath, ECID, EC_FilePath, RegistrationDocumentID, RegistrationDocument_FilePath,
                        LinkDocumentID, LinkDocument_FilePath, WillID, Will_FilePath, FamilyMemberCertificateID, FamilyMemberCertificate_FilePath,
                        txtRemarksObj.Text, Supportdocpath);
                    ViewState["Party"] = dt;
                    gvParty.DataSource = dt;
                    gvParty.DataBind();



                }
                ddlCategoryP.ClearSelection(); txtNameP.Text = ""; txtFatherNameP.Text = ""; txtAadharNoP.Text = ""; txtMobileNoP.Text = "";
                //ddlUploadDocumentP.ClearSelection();
                txtRemarksObj.Text = "";
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindPartyGridView()
        {
            try
            {

                DataTable dtBG = (DataTable)ViewState["Party"];

                if (dtBG.Rows.Count > 0)
                {
                    gvParty.DataSource = dtBG;
                    gvParty.DataBind();
                }
                else
                {
                    gvParty.DataSource = dtBG;
                    gvParty.DataBind();
                    gvParty.UseAccessibleHeader = true;
                    gvParty.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvParty.FooterRow.TableSection = TableRowSection.TableFooter;
                }

            }
            catch (Exception ex)
            {

            }
        }
        protected void DeleteParty(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["Party"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["Party"] = dt;
                BindPartyGridView();
            }
            catch (Exception ex)
            {

            }
        }
        protected void gvParty_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblPattadarPassBookID = e.Row.FindControl("lblPattadarPassBookID") as Label;

                    Label lblPattadarPassBook_FilePath = e.Row.FindControl("lblPattadarPassBook_FilePath") as Label;
                    HyperLink hlPattadarPassBookDocView = e.Row.FindControl("hlPattadarPassBookDocView") as HyperLink;
                    hlPattadarPassBookDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblPattadarPassBook_FilePath.Text))
                    {
                        hlPattadarPassBookDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblPattadarPassBook_FilePath.Text.ToString().Trim());
                        hlPattadarPassBookDocView.NavigateUrl = url;
                    }

                    Label lblOneB_FilePath = e.Row.FindControl("lblOneB_FilePath") as Label;
                    HyperLink hlOneBDocView = e.Row.FindControl("hlOneBDocView") as HyperLink;
                    hlOneBDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblOneB_FilePath.Text))
                    {
                        hlOneBDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblOneB_FilePath.Text.ToString().Trim());
                        hlOneBDocView.NavigateUrl = url;
                    }

                    Label lblAdangal_FilePath = e.Row.FindControl("lblAdangal_FilePath") as Label;
                    HyperLink hlAdangalDocView = e.Row.FindControl("hlAdangalDocView") as HyperLink;
                    hlAdangalDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblAdangal_FilePath.Text))
                    {
                        hlAdangalDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblAdangal_FilePath.Text.ToString().Trim());
                        hlAdangalDocView.NavigateUrl = url;
                    }

                    Label lblDFormPatta_FilePath = e.Row.FindControl("lblDFormPatta_FilePath") as Label;
                    HyperLink hlDFormDocView = e.Row.FindControl("hlDFormDocView") as HyperLink;
                    hlDFormDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblDFormPatta_FilePath.Text))
                    {
                        hlDFormDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblDFormPatta_FilePath.Text.ToString().Trim());
                        hlDFormDocView.NavigateUrl = url;
                    }

                    Label lblEC_FilePath = e.Row.FindControl("lblEC_FilePath") as Label;
                    HyperLink hlECDocView = e.Row.FindControl("hlECDocView") as HyperLink;
                    hlECDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblEC_FilePath.Text))
                    {
                        hlECDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblEC_FilePath.Text.ToString().Trim());
                        hlECDocView.NavigateUrl = url;
                    }

                    Label lblRegistrationDocument_FilePath = e.Row.FindControl("lblRegistrationDocument_FilePath") as Label;
                    HyperLink hlRegDocView = e.Row.FindControl("hlRegDocView") as HyperLink;
                    hlRegDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblRegistrationDocument_FilePath.Text))
                    {
                        hlRegDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblRegistrationDocument_FilePath.Text.ToString().Trim());
                        hlRegDocView.NavigateUrl = url;
                    }

                    Label lblLinkDocument_FilePath = e.Row.FindControl("lblLinkDocument_FilePath") as Label;
                    HyperLink hlLinkDocView = e.Row.FindControl("hlLinkDocView") as HyperLink;
                    hlLinkDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblLinkDocument_FilePath.Text))
                    {
                        hlLinkDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblLinkDocument_FilePath.Text.ToString().Trim());
                        hlLinkDocView.NavigateUrl = url;
                    }

                    Label lblWill_FilePath = e.Row.FindControl("lblWill_FilePath") as Label;
                    HyperLink hlWillDocView = e.Row.FindControl("hlWillDocView") as HyperLink;
                    hlWillDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblWill_FilePath.Text))
                    {
                        hlWillDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblWill_FilePath.Text.ToString().Trim());
                        hlWillDocView.NavigateUrl = url;
                    }

                    Label lblFamilyMemberCertificate_FilePath = e.Row.FindControl("lblFamilyMemberCertificate_FilePath") as Label;
                    HyperLink hlFamilyDocView = e.Row.FindControl("hlFamilyDocView") as HyperLink;
                    hlFamilyDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblFamilyMemberCertificate_FilePath.Text))
                    {
                        hlFamilyDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblFamilyMemberCertificate_FilePath.Text.ToString().Trim());
                        hlFamilyDocView.NavigateUrl = url;
                    }





                }


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlCategoryP_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                txtOther.Visible = false;
                if (ddlCategoryP.SelectedItem.Value.Trim() == "99")
                {
                    txtOther.Visible = true;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        #endregion

        //protected void gvPartyDoc_RowDataBound(object sender, GridViewRowEventArgs e)
        //{
        //    try
        //    {
        //        if (e.Row.RowType == DataControlRowType.DataRow)
        //        {
        //            Label lblDocPath = e.Row.FindControl("lblDocPath") as Label;

        //            HyperLink hlAppendix1DocView = e.Row.FindControl("hlAppendix1DocView") as HyperLink;
        //            hlAppendix1DocView.Visible = false;
        //            if (!string.IsNullOrEmpty(lblDocPath.Text))
        //            {
        //                hlAppendix1DocView.Visible = true;
        //                string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblDocPath.Text.ToString().Trim());
        //                hlAppendix1DocView.NavigateUrl = url;
        //            }




        //        }


        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        protected void rbtnFull_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                //txtSubDivNo.Text = ""; txtExtent.Text = ""; txtEastB.Text = ""; txtWestB.Text = ""; txtNorthB.Text = ""; txtSouthB.Text = "";

                //gvParty.DataSource = null;
                //gvParty.DataBind();

                //TextBox txtPattadharExtent = (TextBox)item.FindControl("txtPattadharExtent");
                //TextBox txtAreaunderRequisition = (TextBox)item.FindControl("txtAreaunderRequisition");
                txtAreaunderRequisition.ReadOnly = false;
                if (rbtnFull.Checked == true)
                {
                    txtAreaunderRequisition.Text = txtPattadharExtent.Text;
                    txtAreaunderRequisition.ReadOnly = true;
                }
                else
                {
                    txtAreaunderRequisition.Text = "";
                }

            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void rbtnPart_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                //divSubDivInterested.Visible = true;
                //txtSubDivNo.Text = ""; txtExtent.Text = ""; txtEastB.Text = ""; txtWestB.Text = ""; txtNorthB.Text = ""; txtSouthB.Text = "";

                //gvParty.DataSource = null;
                //gvParty.DataBind();
                txtAreaunderRequisition.ReadOnly = false;
                if (rbtnFull.Checked == true)
                {
                    txtAreaunderRequisition.Text = txtPattadharExtent.Text;
                    txtAreaunderRequisition.ReadOnly = true;
                }
                else
                {
                    txtAreaunderRequisition.Text = "";
                }
            }
            catch (Exception)
            {

                throw;
            }

        }


        #region  " Add Sub Division & Interested Party "

        public void SIBindCategory()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlSICategoryP.Items.Clear();

                //dtDist = objbal.GetProjects(ProjectID); //
                dtDist = objbal.GetAGCategory();
                if (dtDist.Rows.Count > 0)
                {
                    ddlSICategoryP.DataSource = dtDist;
                    ddlSICategoryP.DataTextField = "CategoryName"; //ID,CategoryName
                    ddlSICategoryP.DataValueField = "ID";
                    ddlSICategoryP.DataBind();
                }
                ddlSICategoryP.Items.Insert(0, new ListItem("Select", ""));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnSIAddParty_Click(object sender, EventArgs e)
        {
            try
            {
                if (ViewState["SIParty"] == null)
                {
                    DataTable dt1 = new DataTable();
                    //                    CategoryID Category OtherCategory   RSR_SubDivision RSR_SubDivisionExtent   AadharNo Mobile_Number   NameOfPattadhar
                    //                                           Father_HusbandName   East West    North South
                    //PattadarPassBookID PattadarPassBook_FilePath   OneBID OneB_FilePath   AdangalID Adangal_FilePath    DFormPattaID DFormPatta_FilePath ECID EC_FilePath
                    //RegistrationDocumentID RegistrationDocument_FilePath   LinkDocumentID LinkDocument_FilePath   WillID Will_FilePath
                    //FamilyMemberCertificateID FamilyMemberCertificate_FilePath
                    dt1.Columns.AddRange(new DataColumn[31] {
                        new DataColumn("CategoryID"), new DataColumn("Category"),new DataColumn("OtherCategory"),
                        new DataColumn("Name"), new DataColumn("FatherName"), new DataColumn("AadhaarNo"),new DataColumn("MobileNo"),
                        new DataColumn("PattadarPassBookID"),  new DataColumn("PattadarPassBook_FilePath"),
                        new DataColumn("OneBID"),  new DataColumn("OneB_FilePath"),
                        new DataColumn("AdangalID"),  new DataColumn("Adangal_FilePath"),
                        new DataColumn("DFormPattaID"),  new DataColumn("DFormPatta_FilePath"),
                        new DataColumn("ECID"),  new DataColumn("EC_FilePath"),
                        new DataColumn("RegistrationDocumentID"),  new DataColumn("RegistrationDocument_FilePath"),
                        new DataColumn("LinkDocumentID"),  new DataColumn("LinkDocument_FilePath"),
                        new DataColumn("WillID"),  new DataColumn("Will_FilePath"),
                        new DataColumn("FamilyMemberCertificateID"),  new DataColumn("FamilyMemberCertificate_FilePath"),

                        new DataColumn("Sub_DivisionNo"), new DataColumn("Extent"), new DataColumn("East"),
                        new DataColumn("West"), new DataColumn("North"), new DataColumn("South")


                    });

                    ViewState["SIParty"] = dt1;
                }


                string PattadarPassBookID = "0", PattadarPassBook_FilePath = "", OneBID = "0", OneB_FilePath = "", AdangalID = "0", Adangal_FilePath = "",
                    DFormPattaID = "0", DFormPatta_FilePath = "", ECID = "0", EC_FilePath = "", RegistrationDocumentID = "0", RegistrationDocument_FilePath = "",
                    LinkDocumentID = "0", LinkDocument_FilePath = "", WillID = "0", Will_FilePath = "",
                    FamilyMemberCertificateID = "0", FamilyMemberCertificate_FilePath = "";

                DataTable dtspace = new DataTable();
                DataTable dt = (DataTable)ViewState["SIParty"];
                if (dt != null && dt.Rows.Count > 0)
                {
                    bool itemExists = false;
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        for (int intdex = 0; intdex < dt.Rows.Count; intdex++)
                        {
                            if (dt.Rows[intdex]["CategoryID"].ToString().Trim().ToUpper() == ddlSICategoryP.SelectedValue.Trim().ToUpper() &&
                                dt.Rows[intdex]["Name"].ToString().Trim().ToUpper() == txtSINameP.Text.Trim().ToUpper() &&
                                dt.Rows[intdex]["FatherName"].ToString().Trim().ToUpper() == txtSIFatherNameP.Text.Trim().ToUpper() &&
                                dt.Rows[intdex]["AadhaarNo"].ToString().Trim().ToUpper() == txtSIAadharNoP.Text.Trim().ToUpper() &&
                                dt.Rows[intdex]["MobileNo"].ToString().Trim().ToUpper() == txtSIMobileNoP.Text.Trim().ToUpper())
                            {
                                itemExists = true;
                                break;
                            }
                        }
                    }

                    if (itemExists)
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Sub Division & Claimant Details already Added','error');", true);
                    }
                    else
                    {



                        string OtherCat = "";
                        if (ddlSICategoryP.SelectedValue.Trim() == "99")
                        {
                            OtherCat = txtSIOther.Text;
                        }
                        string docpath = "";


                        #region " Party Docs "

                        if (gvSIPartyDoc.Rows.Count > 0)
                        {
                            foreach (GridViewRow row in gvSIPartyDoc.Rows)
                            {
                                Label lblPatta_Type = row.FindControl("lblPatta_Type") as Label;
                                Label lblid = row.FindControl("lblid") as Label;
                                FileUpload flUploadDocumentP = row.FindControl("flUploadDocumentP") as FileUpload;

                                if (lblid.Text.Trim() == "1" && flUploadDocumentP.HasFile)
                                {
                                    PattadarPassBookID = lblid.Text;
                                    PattadarPassBook_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "2" && flUploadDocumentP.HasFile)
                                {
                                    OneBID = lblid.Text;
                                    OneB_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "3" && flUploadDocumentP.HasFile)
                                {
                                    AdangalID = lblid.Text;
                                    Adangal_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "4" && flUploadDocumentP.HasFile)
                                {
                                    DFormPattaID = lblid.Text;
                                    DFormPatta_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "5" && flUploadDocumentP.HasFile)
                                {
                                    ECID = lblid.Text;
                                    EC_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "6" && flUploadDocumentP.HasFile)
                                {
                                    RegistrationDocumentID = lblid.Text;
                                    RegistrationDocument_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "7" && flUploadDocumentP.HasFile)
                                {
                                    LinkDocumentID = lblid.Text;
                                    LinkDocument_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "8" && flUploadDocumentP.HasFile)
                                {
                                    WillID = lblid.Text;
                                    Will_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                                if (lblid.Text.Trim() == "9" && flUploadDocumentP.HasFile)
                                {
                                    FamilyMemberCertificateID = lblid.Text;
                                    FamilyMemberCertificate_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                                }
                            }
                        }

                        #endregion






                        dt.Rows.Add(ddlSICategoryP.SelectedValue.Trim(), ddlSICategoryP.SelectedItem.Text, OtherCat, txtSINameP.Text, txtSIFatherNameP.Text,
                        txtSIAadharNoP.Text, txtSIMobileNoP.Text,
                        PattadarPassBookID, PattadarPassBook_FilePath, OneBID, OneB_FilePath, AdangalID, Adangal_FilePath,
                        DFormPattaID, DFormPatta_FilePath, ECID, EC_FilePath, RegistrationDocumentID, RegistrationDocument_FilePath,
                        LinkDocumentID, LinkDocument_FilePath, WillID, Will_FilePath, FamilyMemberCertificateID, FamilyMemberCertificate_FilePath,
                        txtSISubdivNo.Text, txtSIExtent.Text, txtSIEast.Text, txtSIWest.Text, txtSINorth.Text, txtSISouth.Text);

                        ViewState["SIParty"] = dt;
                        gvSIParty.DataSource = dt;
                        gvSIParty.DataBind();
                    }
                }
                else
                {
                    string OtherCat = "";
                    if (ddlSICategoryP.SelectedValue.Trim() == "99")
                    {
                        OtherCat = txtSIOther.Text;
                    }
                    string docpath = "";

                    #region " Party Docs "

                    if (gvSIPartyDoc.Rows.Count > 0)
                    {
                        foreach (GridViewRow row in gvSIPartyDoc.Rows)
                        {
                            Label lblPatta_Type = row.FindControl("lblPatta_Type") as Label;
                            Label lblid = row.FindControl("lblid") as Label;
                            FileUpload flUploadDocumentP = row.FindControl("flUploadDocumentP") as FileUpload;

                            if (lblid.Text.Trim() == "1" && flUploadDocumentP.HasFile)
                            {
                                PattadarPassBookID = lblid.Text;
                                PattadarPassBook_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "2" && flUploadDocumentP.HasFile)
                            {
                                OneBID = lblid.Text;
                                OneB_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "3" && flUploadDocumentP.HasFile)
                            {
                                AdangalID = lblid.Text;
                                Adangal_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "4" && flUploadDocumentP.HasFile)
                            {
                                DFormPattaID = lblid.Text;
                                DFormPatta_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "5" && flUploadDocumentP.HasFile)
                            {
                                ECID = lblid.Text;
                                EC_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "6" && flUploadDocumentP.HasFile)
                            {
                                RegistrationDocumentID = lblid.Text;
                                RegistrationDocument_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "7" && flUploadDocumentP.HasFile)
                            {
                                LinkDocumentID = lblid.Text;
                                LinkDocument_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "8" && flUploadDocumentP.HasFile)
                            {
                                WillID = lblid.Text;
                                Will_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                            if (lblid.Text.Trim() == "9" && flUploadDocumentP.HasFile)
                            {
                                FamilyMemberCertificateID = lblid.Text;
                                FamilyMemberCertificate_FilePath = savefile("Edit\\Docs\\1A\\SI\\" + lblPatta_Type.Text, flUploadDocumentP);
                            }
                        }
                    }

                    #endregion



                    dt.Rows.Add(ddlSICategoryP.SelectedValue.Trim(), ddlSICategoryP.SelectedItem.Text, OtherCat, txtSINameP.Text, txtSIFatherNameP.Text,
                        txtSIAadharNoP.Text, txtSIMobileNoP.Text,
                        PattadarPassBookID, PattadarPassBook_FilePath, OneBID, OneB_FilePath, AdangalID, Adangal_FilePath,
                        DFormPattaID, DFormPatta_FilePath, ECID, EC_FilePath, RegistrationDocumentID, RegistrationDocument_FilePath,
                        LinkDocumentID, LinkDocument_FilePath, WillID, Will_FilePath, FamilyMemberCertificateID, FamilyMemberCertificate_FilePath,
                        txtSISubdivNo.Text, txtSIExtent.Text, txtSIEast.Text, txtSIWest.Text, txtSINorth.Text, txtSISouth.Text);
                    ViewState["SIParty"] = dt;
                    gvSIParty.DataSource = dt;
                    gvSIParty.DataBind();



                }
                ddlSICategoryP.ClearSelection(); txtSINameP.Text = ""; txtSIFatherNameP.Text = ""; txtSIAadharNoP.Text = ""; txtSIMobileNoP.Text = "";

                txtSISubdivNo.Text = ""; txtSIExtent.Text = ""; txtSIEast.Text = ""; txtSIWest.Text = ""; txtSINorth.Text = ""; txtSISouth.Text = "";
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        public void SIBindPartyGridView()
        {
            try
            {

                DataTable dtBG = (DataTable)ViewState["SIParty"];

                if (dtBG.Rows.Count > 0)
                {
                    gvSIParty.DataSource = dtBG;
                    gvSIParty.DataBind();
                }
                else
                {
                    gvSIParty.DataSource = dtBG;
                    gvSIParty.DataBind();
                    gvSIParty.UseAccessibleHeader = true;
                    gvSIParty.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvSIParty.FooterRow.TableSection = TableRowSection.TableFooter;
                }

            }
            catch (Exception ex)
            {

            }
        }
        protected void SIDeleteParty(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = ViewState["SIParty"] as DataTable;
                LinkButton lnk = (LinkButton)sender;
                GridViewRow gvr = (GridViewRow)lnk.NamingContainer;
                int index = gvr.RowIndex;
                dt.Rows.RemoveAt(index);
                ViewState["SIParty"] = dt;
                SIBindPartyGridView();
            }
            catch (Exception ex)
            {

            }
        }
        protected void gvSIParty_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblPattadarPassBookID = e.Row.FindControl("lblPattadarPassBookID") as Label;

                    Label lblPattadarPassBook_FilePath = e.Row.FindControl("lblPattadarPassBook_FilePath") as Label;
                    HyperLink hlPattadarPassBookDocView = e.Row.FindControl("hlPattadarPassBookDocView") as HyperLink;
                    hlPattadarPassBookDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblPattadarPassBook_FilePath.Text))
                    {
                        hlPattadarPassBookDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblPattadarPassBook_FilePath.Text.ToString().Trim());
                        hlPattadarPassBookDocView.NavigateUrl = url;
                    }

                    Label lblOneB_FilePath = e.Row.FindControl("lblOneB_FilePath") as Label;
                    HyperLink hlOneBDocView = e.Row.FindControl("hlOneBDocView") as HyperLink;
                    hlOneBDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblOneB_FilePath.Text))
                    {
                        hlOneBDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblOneB_FilePath.Text.ToString().Trim());
                        hlOneBDocView.NavigateUrl = url;
                    }

                    Label lblAdangal_FilePath = e.Row.FindControl("lblAdangal_FilePath") as Label;
                    HyperLink hlAdangalDocView = e.Row.FindControl("hlAdangalDocView") as HyperLink;
                    hlAdangalDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblAdangal_FilePath.Text))
                    {
                        hlAdangalDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblAdangal_FilePath.Text.ToString().Trim());
                        hlAdangalDocView.NavigateUrl = url;
                    }

                    Label lblDFormPatta_FilePath = e.Row.FindControl("lblDFormPatta_FilePath") as Label;
                    HyperLink hlDFormDocView = e.Row.FindControl("hlDFormDocView") as HyperLink;
                    hlDFormDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblDFormPatta_FilePath.Text))
                    {
                        hlDFormDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblDFormPatta_FilePath.Text.ToString().Trim());
                        hlDFormDocView.NavigateUrl = url;
                    }

                    Label lblEC_FilePath = e.Row.FindControl("lblEC_FilePath") as Label;
                    HyperLink hlECDocView = e.Row.FindControl("hlECDocView") as HyperLink;
                    hlECDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblEC_FilePath.Text))
                    {
                        hlECDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblEC_FilePath.Text.ToString().Trim());
                        hlECDocView.NavigateUrl = url;
                    }

                    Label lblRegistrationDocument_FilePath = e.Row.FindControl("lblRegistrationDocument_FilePath") as Label;
                    HyperLink hlRegDocView = e.Row.FindControl("hlRegDocView") as HyperLink;
                    hlRegDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblRegistrationDocument_FilePath.Text))
                    {
                        hlRegDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblRegistrationDocument_FilePath.Text.ToString().Trim());
                        hlRegDocView.NavigateUrl = url;
                    }

                    Label lblLinkDocument_FilePath = e.Row.FindControl("lblLinkDocument_FilePath") as Label;
                    HyperLink hlLinkDocView = e.Row.FindControl("hlLinkDocView") as HyperLink;
                    hlLinkDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblLinkDocument_FilePath.Text))
                    {
                        hlLinkDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblLinkDocument_FilePath.Text.ToString().Trim());
                        hlLinkDocView.NavigateUrl = url;
                    }

                    Label lblWill_FilePath = e.Row.FindControl("lblWill_FilePath") as Label;
                    HyperLink hlWillDocView = e.Row.FindControl("hlWillDocView") as HyperLink;
                    hlWillDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblWill_FilePath.Text))
                    {
                        hlWillDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblWill_FilePath.Text.ToString().Trim());
                        hlWillDocView.NavigateUrl = url;
                    }

                    Label lblFamilyMemberCertificate_FilePath = e.Row.FindControl("lblFamilyMemberCertificate_FilePath") as Label;
                    HyperLink hlFamilyDocView = e.Row.FindControl("hlFamilyDocView") as HyperLink;
                    hlFamilyDocView.Visible = false;
                    if (!string.IsNullOrEmpty(lblFamilyMemberCertificate_FilePath.Text))
                    {
                        hlFamilyDocView.Visible = true;
                        string url = "/APRR/Views/Appendix1DocsView.aspx?" + QStringEncDecrypt.Encrypt(lblFamilyMemberCertificate_FilePath.Text.ToString().Trim());
                        hlFamilyDocView.NavigateUrl = url;
                    }





                }


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlSICategoryP_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                txtSIOther.Visible = false;
                if (ddlSICategoryP.SelectedItem.Value.Trim() == "99")
                {
                    txtSIOther.Visible = true;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }






        #endregion

        protected void rbtnlstSubDiv_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                divSubDivision.Visible = false;
                txtSubDivNo.Text = ""; txtExtent.Text = ""; txtEastB.Text = ""; txtWestB.Text = ""; txtNorthB.Text = ""; txtSouthB.Text = "";
                txtSuddivrecord.Value = "";
                hlSuddivrecord.Visible = false;
                if (rbtnlstSubDiv.SelectedItem.Value.Trim() == "Y")
                {
                    divSubDivision.Visible = true;
                }


            }
            catch (Exception ex)
            {


                throw;
            }
        }

        protected void rbtnlstIntParty_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                divInterestedParty.Visible = false;
                Appendix1Bal objbal1 = new Appendix1Bal();
                DataTable dtDocType = new DataTable();
                txtOther.Visible = false;
                ddlCategoryP.ClearSelection(); txtNameP.Text = ""; txtFatherNameP.Text = ""; txtAadharNoP.Text = ""; txtMobileNoP.Text = "";
                txtRemarksObj.Text = "";
                gvParty.DataSource = null;
                gvParty.DataBind();
                ViewState["Party"] = null;
                if (rbtnlstIntParty.SelectedItem.Value.Trim() == "Y")
                {
                    divInterestedParty.Visible = true;

                    BindCategory();


                    dtDocType = objbal1.GetDocTypeAG();

                }
                gvPartyDoc.DataSource = dtDocType;
                gvPartyDoc.DataBind();


            }
            catch (Exception ex)
            {


                throw;
            }
        }

        protected void rbtnlstSubdivIntParty_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Appendix1Bal objbal1 = new Appendix1Bal();
                DataTable dtDocType = new DataTable();
                divSubdivInterestedParty.Visible = false;
                txtSIOther.Visible = false;

                gvSIParty.DataSource = null;
                gvSIParty.DataBind();
                ViewState["SIParty"] = null;

                ddlSICategoryP.ClearSelection(); txtSINameP.Text = ""; txtSIFatherNameP.Text = ""; txtSIAadharNoP.Text = ""; txtSIMobileNoP.Text = "";
                txtSISubdivNo.Text = ""; txtSIExtent.Text = ""; txtSIEast.Text = ""; txtSIWest.Text = ""; txtSINorth.Text = ""; txtSISouth.Text = "";
                if (rbtnlstSubdivIntParty.SelectedItem.Value.Trim() == "Y")
                {
                    divSubdivInterestedParty.Visible = true;

                    SIBindCategory();
                    dtDocType = objbal1.GetDocTypeAG();
                }
                gvSIPartyDoc.DataSource = dtDocType;
                gvSIPartyDoc.DataBind();



            }
            catch (Exception ex)
            {


                throw;
            }
        }

    }
}