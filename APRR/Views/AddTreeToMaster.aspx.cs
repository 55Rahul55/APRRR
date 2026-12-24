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
    public partial class AddTreeToMaster : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                string rbvalue = string.Empty;
                DataTable dtList = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (rbnForest.Checked == true)
                {
                    rbvalue = "Forest";
                }
                else if (rbnHorticulture.Checked == true)
                {
                    rbvalue = "Horticulture";
                }
                else if (rbnAggriculture.Checked == true)
                {
                    rbvalue = "Agriculture";
                }
                else
                {

                }
                dtList = objbal.Insert_Add_tree_To_Master(rbvalue, txtTreename.Text);
                if (dtList.Rows.Count > 0)
                {
                    if (dtList.Rows[0]["ID"].ToString() == "1")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success','Saved Successfully','success')", true);
                    }
                    else if (dtList.Rows[0]["ID"].ToString() == "2")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Already Exists','error')", true);
                      //  return;
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Failed','error')", true);
                       // return;
                    }
                }
            }
            catch
            {

            }
        }
    }
}