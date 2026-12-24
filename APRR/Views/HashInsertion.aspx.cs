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
    public partial class HashInsertion : System.Web.UI.Page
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


                        if (portalUser != null)
                        {
                            string userId = portalUser.UserID.ToString();
                            hfuserid.Value = userId;
                            Bindtoken();
                        }

                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        [WebMethod]
        public static string InsertSample(string ProjectID, string ProjectName, string TokenNo, string TokenName, string CreatedBy)
        {

            string Result = string.Empty;
            DataTable dt = new DataTable();
            try
            {

                TokenEncryBAL obj = new TokenEncryBAL();
                DataTable result = obj.InsertSample(ProjectID, ProjectName, TokenNo, TokenName, CreatedBy);

                if (result.Rows.Count > 0)
                {
                    Result = result.Rows[0]["ID"].ToString();
                    if (result.Rows[0]["ID"].ToString() == "1")
                    {

                        return "Success";
                    }
                    else if (result.Rows[0]["ID"].ToString() == "0")
                    {
                        return "Insertion failed";
                    }
                    else
                    {
                        return "Something Went Wrong";
                    }
                }
                else
                {
                    return "Insertion Failed";
                }


            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
            return Result;
        }

        public void Bindtoken()
        {
            SignBAL sbal = new SignBAL();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

            if (portalUser.Sign_Flag == "Y")
            {
                hfSignEnable.Value = "Y";
            }
            else
            {
                hfSignEnable.Value = "N";
            }
            //  hfSignEnable.Value = ConfigurationManager.AppSettings["SignEnable"].ToString();
            DataTable dt = sbal.ValidateSign(hfuserid.Value, "");
            if (dt.Rows.Count > 0)
            {
                hdntokentype.Value = dt.Rows[0]["TokenType"].ToString();
            }
            else
            {
                hdntokentype.Value = "";
            }
        }


    }
}