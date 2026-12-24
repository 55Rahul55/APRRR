using APRR.Utillities;
using BAL;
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
    public partial class SubmitGrievances : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind_Category();
            }
        }

        public void Bind_Category()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtcategory = new DataTable();
            ddlcategory.Items.Clear();
            try
            {

                dtcategory = objbal.Get_Grievance_Category();
                if (dtcategory.Rows.Count > 0)
                {
                    ddlcategory.DataSource = dtcategory;
                    ddlcategory.DataTextField = "CategoryName"; //CategoryID	CategoryName
                    ddlcategory.DataValueField = "CategoryID";
                    ddlcategory.DataBind();
                }
                ddlcategory.Items.Insert(0, new ListItem("--Select--", "0"));

            }
            catch (Exception ex)
            {
                throw ex;

            }

        }


        [WebMethod]
        public static List<ListItem> Bind_SubCategory(string CategoryID)
        {
            List<ListItem> lstDept = new List<ListItem>();
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable ddtrev = objbal.Get_Grievance_Sub_Category(CategoryID);

                try
                {

                    if (ddtrev.Rows.Count > 0)
                    {
                        foreach (DataRow dr in ddtrev.Rows)
                        {

                            lstDept.Add(new ListItem { Value = dr["SubCategoryID"].ToString(), Text = dr["SubCategoryName"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {


                }


            }
            catch (Exception ex)
            {
                throw;

            }

            return (lstDept);
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);

        }
    }
}