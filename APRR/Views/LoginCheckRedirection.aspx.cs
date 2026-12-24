using APRR.Utillities;
using BAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class LoginCheckRedirection : System.Web.UI.Page
    {
        string Suserid = string.Empty;
        string Spassword = string.Empty;
        string Srno = string.Empty;
        int mLoginAttempt = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                   

                    string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                    string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                    string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                    if (QueryStringparameters != null)
                    {
                        Suserid = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                        Spassword = QueryStringparameters[1].Split('=')[1].ToString().Trim();
                        Srno = QueryStringparameters[2].Split('=')[1].ToString().Trim();
                        mLoginAttempt = Convert.ToInt32(QueryStringparameters[3].Split('=')[1].ToString().Trim());
                        Session["randomno"] = Srno;
                        Session["mLoginAttempt"] = mLoginAttempt.ToString();

                        //   vijay//

                        HttpContext.Current.Session["LoginUserName"] = Suserid;

                        UsersBAL objuserbal = new UsersBAL();
                        DataTable dtuser = objuserbal.GetLoginUserData(Suserid);
                        if (dtuser.Rows.Count > 0)
                        {

                            HttpContext.Current.Session["UserType"] = dtuser.Rows[0]["role_id"].ToString();
                            HttpContext.Current.Session["PersonName"] = dtuser.Rows[0]["Name"].ToString();
                            HttpContext.Current.Session["Userdt"] = dtuser;
                        }
                        //   vijay//
                    }

                    Response.Redirect(GetNextPage(), true);
                }
            }
            catch (Exception)
            {

                throw;
            }




        }

        private string GetNextPage()
        {
            string url = "";
            // SqlConnection conn = null;
            //SqlTransaction tx = null;
            string portalPath = ConfigurationManager.AppSettings["APPLICATION_PORTAL_PATH"];
            // string adminUserPath = portalPath + "/Administrator";


            try
            {
                //conn = Connection.GetConnection1();
                //conn.Open();
                string action = "LoginSubmit";//Request.QueryString.Get("Action");
                string userId = (String)Session["LoginUserName"];

                if (!action.Equals("LoginSubmit"))
                {
                    if (userId == null)
                    {
                        // //string msg = ErrorCode.GetErrorMessage("ServiceController", "GetNextUrl", "login required ", "I", "17", conn, tx);
                        url = portalPath + "/Login.aspx";//?Msg=" + msg;
                        return url;
                    }

                    switch (action)
                    {
                        case "LogOut":
                            FormsAuthentication.SignOut();
                            Session.Abandon();
                            userId = null;
                            url = portalPath + "/Login.aspx";
                            break;
                    }
                    if (userId != null)
                    {
                        //url = PortalUserOptions(action, portalPath, conn, tx);
                    }
                }
                else
                {

                    //  SessionIDManager Manager = new SessionIDManager();     // vijay//
                    //  string NewID = Manager.CreateSessionID(Context);
                    //  string OldID = Context.Session.SessionID;
                    //  bool redirected = false;
                    //  bool IsAdded = false;
                    ////  Manager.SaveSessionID(Context, NewID, out redirected, out IsAdded);


                    switch (action)
                    {

                        case "LoginSubmit":
                            UserLoginredirection validatePortalUserAction = new UserLoginredirection();
                            url = validatePortalUserAction.GetNextUrl(this.Context, Suserid, Spassword, Srno);
                            break;

                        default:
                            url = portalPath + "/Errorpage.aspx?Msg=";//+ ErrorCode.GetErrorMessage("E", "6", conn, tx);
                            break;
                    }
                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
            finally
            {
                // if (conn.State == ConnectionState.Closed)
                //   conn.Close();

            }
            return url;
        }
    }
}