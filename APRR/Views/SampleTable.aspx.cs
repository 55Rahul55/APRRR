using BAL;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Script.Serialization;
using System.Data.SqlClient;
using DAL;

namespace APRR.Views
{
    public partial class SampleTable : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


            try
            {

                // Page.MaintainScrollPositionOnPostBack = true;
                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //hf.Value = portalUser.UserID.ToString().Trim();

                    }
                   
                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        [WebMethod]
        public static string GetMVCurentDetails(Appendix1Dal.FinalClass inputparamJSON)
        {
            string jsonResult = "";
            try
            {
                JavaScriptSerializer js = new JavaScriptSerializer();
                string json = js.Serialize(inputparamJSON);
                Appendix1Dal.FinalClass sesdetails = new System.Web.Script.Serialization.JavaScriptSerializer().Deserialize<Appendix1Dal.FinalClass>(json);
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtMV = new DataTable();
                dtMV = objbal.GetMVDetails(sesdetails);
                MenuBAL obj = new MenuBAL();
                DataSet dsBoard = new DataSet();
                dsBoard = obj.GetLAODashboardRequests(sesdetails.DistID);

                if (dsBoard.Tables[2].Rows.Count > 0)
                {

                    jsonResult = JsonConvert.SerializeObject(dtMV);
                    jsonResult.Replace(@"\", string.Empty);
                }

            }
            catch (Exception ex)
            {
                jsonResult = JsonConvert.SerializeObject(ex.Message.ToString());
                jsonResult.Replace(@"\", string.Empty);
            }
            return jsonResult;
        }
    }
}