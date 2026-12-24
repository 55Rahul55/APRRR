using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class FormX_inputCapturing : System.Web.UI.Page
    {
        Appendix1Bal objbal = new Appendix1Bal();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                string userid = ""; string Did = "";
                if (portalUser != null)
                {

                    userid = portalUser.UserID.ToString();
                    Did = portalUser.District_ID.ToString();
                    // string Did = ddldist.SelectedValue.Trim();
                    BindProjects(Did, userid);

                   
                    hnduserId.Value = userid;

                }
            }
        }

        public void BindProjects(string Did, string userid)
        {
            try
            { 


                DataTable dtDist = new DataTable();
                ddlpName.Items.Clear();

                dtDist = objbal.GetNameoftheProject(Did, userid);
                if (dtDist.Rows.Count > 0)
                {
                    ddlpName.DataSource = dtDist;
                    ddlpName.DataTextField = "Project_Name"; //ProjectID	Project_Name
                    ddlpName.DataValueField = "ProjectID";
                    ddlpName.DataBind();
                }
                ddlpName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindRequisition(string Did, string userid, string ProjectName)
        {
            try
            {


                DataTable dtDist = new DataTable();
                ddlrequisition.Items.Clear();


                dtDist = objbal.GetRequisition(Did, userid, ProjectName);
                if (dtDist.Rows.Count > 0)
                {
                    ddlrequisition.DataSource = dtDist;
                    ddlrequisition.DataTextField = "Registration_ID"; //Registration_ID	
                    ddlrequisition.DataValueField = "Registration_ID";
                    ddlrequisition.DataBind();
                }
                ddlrequisition.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindPNId(string Did, string userid, string RequisitionId)
        {
            try
            {


                DataTable dtDist = new DataTable();
                ddlpnid.Items.Clear();


                dtDist = objbal.GetPNId(Did, userid, RequisitionId);
                if (dtDist.Rows.Count > 0)
                {
                    ddlpnid.DataSource = dtDist;
                    ddlpnid.DataTextField = "PNID"; //PNID	PNFinal_FilePath
                    ddlpnid.DataValueField = "PNID";
                    ddlpnid.DataBind();
                }
                ddlpnid.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDDId(string Did, string Projectid, string RequisitionId, string PNID)
        {
            try
            {


                DataTable dtDist = new DataTable();
                ddlDD.Items.Clear();


                dtDist = objbal.GetDDId(Did, Projectid, RequisitionId, PNID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlDD.DataSource = dtDist;
                    ddlDD.DataTextField = "DDID"; //DDID	PNFinal_FilePath
                    ddlDD.DataValueField = "DDID";
                    ddlDD.DataBind();
                }
                ddlDD.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlpName_SelectedIndexChanged(object sender, EventArgs e)
        {
            string ProjectName = ddlpName.SelectedValue.Trim();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string userid = portalUser.UserID.ToString();
            string Did = portalUser.District_ID.ToString();

            BindRequisition(Did, userid, ProjectName);
        }

        protected void ddlrequisition_SelectedIndexChanged(object sender, EventArgs e)
        {
            string RequisitionId = ddlrequisition.SelectedValue.Trim();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string userid = portalUser.UserID.ToString();
            string Did = portalUser.District_ID.ToString();

            BindPNId(Did, userid, RequisitionId);
        }

        protected void ddlpnid_SelectedIndexChanged(object sender, EventArgs e)
        {
            string Projectid = ddlpName.SelectedValue.Trim();
            string RequisitionId = ddlrequisition.SelectedValue.Trim();
            string PNID = ddlpnid.SelectedValue.Trim();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            // userid = portalUser.UserID.ToString();
            string Did = portalUser.District_ID.ToString();

            BindDDId(Did, Projectid, RequisitionId, PNID);
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            UsersBAL objbsal = new UsersBAL();
            FormX FormX = new FormX();

            FormX.ProjectID = ddlpName.SelectedValue.Trim();
            FormX.NameOfTheProject = ddlpName.SelectedItem.ToString();
            FormX.Requisition = ddlrequisition.SelectedValue.Trim();
            FormX.PNID = ddlpnid.SelectedValue.Trim();
            FormX.DDID = ddlDD.SelectedValue.Trim();
            FormX.RRSchemeID = ddlschimeid.SelectedValue.Trim();


            string DateofRR = txtdateofRRapproved.Text;
            string[] DOIRR = DateofRR.Split('/');
            string convertedDOIRR = DOIRR[1] + "/" + DOIRR[0] + "/" + DOIRR[2];

            FormX.DateOfRRScheme = convertedDOIRR;

            FormX.GazettePublication = txtGpublicationNo.Text;

            string Gpublication = txtdateodGpublication.Text;
            string[] DOGpublication = Gpublication.Split('/');
            string convertedDOGpublication = DOGpublication[1] + "/" + DOGpublication[0] + "/" + DOGpublication[2];

            FormX.DateOfGazettePublication = convertedDOGpublication;

            if (txtfRights.Text != "")
            {
                FormX.fishingRights = txtfRights.Text;
            }
            else
            {
                FormX.fishingRights = "NA";
            }

                
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string userid = portalUser.UserID.ToString();
            FormX.createdby = userid;
            FormX.Isactive = "";

            int result = objbsal.insert_FormX(FormX);

            if(result>0)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success','Successfully Inserted','success');", true);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','Insertion Faild!','error');", true);
            }
            
        }

        [WebMethod]

        public static List<FormX> GetFormXDetails(string UserID)
        {

            List<FormX> lst = new List<FormX>();
            //List<DashboardColumns> lstcolumns = new List<DashboardColumns>();
            //string jsonResult = "";
            try
            {

                UsersBAL obj = new UsersBAL();
                //DataTable dt = new DataTable();

                UsersBAL objbal = new UsersBAL();
                DataTable dtreport = obj.Get_FormX(UserID);


                if (dtreport.Rows.Count > 0)
                {

                    foreach (DataRow row in dtreport.Rows)
                    {
                        FormX lstProfiles = new FormX();

                        //NameOfTheProject,Requistion,PNID,DDID,RRSchemeID,DateOfRRSchemeApproved,GazettePubilicationNo    
                        //, DateOfGazettePublication, FishingRights,

                        //lstProfiles.Sno = row["Sno"].ToString();
                        lstProfiles.NameOfTheProject = row["NameOfTheProject"].ToString();
                        lstProfiles.Requisition = row["Requistion"].ToString();
                        lstProfiles.PNID = row["PNID"].ToString();
                        lstProfiles.DDID = row["DDID"].ToString();
                        lstProfiles.RRSchemeID = row["RRSchemeID"].ToString();

                        String DateofRR = row["DateOfRRSchemeApproved"].ToString();
                        string[] DateofRRS = DateofRR.Split(' ');
                        string[] DORR = DateofRRS[0].Split('/');
                        string convertedDORR = DORR[1] + "/" + DORR[0] + "/" + DORR[2];

                        lstProfiles.DateOfRRScheme = convertedDORR;
                        lstProfiles.GazettePublication = row["GazettePubilicationNo"].ToString();

                        String DateofGazettePublication = row["DateOfGazettePublication"].ToString();
                        string[] DateofGP = DateofGazettePublication.Split(' ');
                        string[] DOGP = DateofGP[0].Split('/');
                        string convertedDOGP = DOGP[1] + "/" + DOGP[0] + "/" + DOGP[2];

                        lstProfiles.DateOfGazettePublication = convertedDOGP;
                        lstProfiles.fishingRights = row["FishingRights"].ToString();
                       

                        lst.Add(lstProfiles);
                    }
                }

            }

            catch (Exception ex)
            {

                throw ex;
            }
            return lst;


        }

    }
}