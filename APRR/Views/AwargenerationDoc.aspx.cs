using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class AwargenerationDoc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DataSet dtDLNC = new DataSet();
                UsersBAL objBal = new UsersBAL();
                string landtype = Request.QueryString["type"];
                string PID = Request.QueryString["PID"];
                string Appid = Request.QueryString["Appid"];
                string PNID = Request.QueryString["PNID"];
                string surveyno= Request.QueryString["surveyno"];
                //string landtype = "1";
                //string PID = "CRR00304";
                //string Appid = "2023551";
                //string PNID = "PN2023551001";

                dtDLNC = objBal.Get_AwardGenerationDetails(landtype, PID, Appid, PNID, surveyno);
                if (dtDLNC.Tables[0].Rows.Count > 0)
                {
                    lblpresant.Text = dtDLNC.Tables[0].Rows[0]["PresentName"].ToString();
                    lbldraftaward.Text = dtDLNC.Tables[0].Rows[0]["Draft_Award_No"].ToString();
                    lblrcno.Text = dtDLNC.Tables[0].Rows[0]["RC_No"].ToString();
                    lblDate.Text = dtDLNC.Tables[0].Rows[0]["Award_Date"].ToString();
                    divsub.InnerHtml = dtDLNC.Tables[0].Rows[0]["Subject"].ToString();
                    divread.InnerHtml = dtDLNC.Tables[0].Rows[0]["Read"].ToString();
                    divorder.InnerHtml = dtDLNC.Tables[0].Rows[0]["Order"].ToString();
                    if (dtDLNC.Tables[1].Rows.Count > 0)
                    {
                        gvAgri1.DataSource = dtDLNC.Tables[1];
                        gvAgri1.DataBind();
                        divproposedamt.InnerHtml = dtDLNC.Tables[0].Rows[0]["Proposed_Payment_Details"].ToString();

                    }
                    if (dtDLNC.Tables[2].Rows.Count > 0)
                    {
                        grdDLNC.DataSource = dtDLNC.Tables[2];
                        grdDLNC.DataBind();
                    }
                    divApportionment.InnerHtml= dtDLNC.Tables[0].Rows[0]["Apportionment"].ToString();
                    //lblSurveyNo.Text = dtDLNC.Tables[0].Rows[0]["Survey_No"].ToString();
                    string Surveyno = dtDLNC.Tables[0].Rows[0]["Survey_No"].ToString().Trim();
                    Get_SurveyExtentDetails(PID, Appid, landtype, PNID, Surveyno);
                }
                 
            }
        }
        protected void Get_SurveyExtentDetails(string ProjectID, string AppID, string LandType, string formcid, string SurveyNo)
        {
            try
            {
                DataTable dtSurvey = new DataTable();
                UsersBAL objBal = new UsersBAL();
                dtSurvey = objBal.Get_SurveyExtentDetails(ProjectID, AppID, LandType, formcid, SurveyNo);
                if (dtSurvey.Rows.Count > 0)
                {
                    //AreaUnderRequisition NameOfPattadhar Father_HusbandName DistName  MandalName VillageName

                    //lblName.Text = dtSurvey.Rows[0]["NameOfPattadhar"].ToString();
                   
                    //lblExtent.Text = dtSurvey.Rows[0]["AreaUnderRequisition"].ToString();
                    lblDistName.Text = dtSurvey.Rows[0]["DistName"].ToString();
                    //string CopyName = "Smt." + dtSurvey.Rows[0]["NameOfPattadhar"].ToString() + ", W/o " + dtSurvey.Rows[0]["Father_HusbandName"].ToString() + ", of " + dtSurvey.Rows[0]["MandalName"].ToString() + ", and " + dtSurvey.Rows[0]["VillageName"].ToString();
                    string CopyName = dtSurvey.Rows[0]["NameOfPattadhar"].ToString() + " , " + dtSurvey.Rows[0]["Father_HusbandName"].ToString() + " , " + dtSurvey.Rows[0]["MandalName"].ToString() + " , " + dtSurvey.Rows[0]["VillageName"].ToString();
                    lblName.Text = CopyName.Trim();
                    //lblFname.Text = dtSurvey.Rows[0]["Father_HusbandName"].ToString();
                    //lblMandal.Text = dtSurvey.Rows[0]["MandalName"].ToString();
                    //lblVillage.Text = dtSurvey.Rows[0]["VillageName"].ToString();
                    lblTMandal.Text = " , " + dtSurvey.Rows[0]["MandalName"].ToString();
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}