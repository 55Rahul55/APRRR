using APRR.Utillities;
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
    public partial class FormE1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                
                if (!IsPostBack)
                {
                    BindReports();
                    //if (Request.QueryString["t"] != "")
                    //{
                    //    string ProjectId = Request.QueryString["t"];

                       
                    //}
                }
            }

            catch (Exception)
            {

                throw;

            }
        }

        //       public void BindReports(string ProjectId)
        public void BindReports()
        {
            try
            {
                DataTable ds = new DataTable();
                UsersBAL ubal = new UsersBAL();
                // ds = ubal.GetDetailsFormE1(ProjectId);
                ds = ubal.GetDetailsFormE1();
                if (ds.Rows.Count > 0)
                {
                     lblName.Text = ds.Rows[0]["Name"].ToString();
                    lblRelation.Text = ds.Rows[0]["Father_Name"].ToString();
                    lblExtent.Text = ds.Rows[0]["Survey_no"].ToString();
                    lblVillage.Text = ds.Rows[0]["Village"].ToString();
                    lblMandal.Text = ds.Rows[0]["Mandal"].ToString();
                    lblDistrict.Text = ds.Rows[0]["District"].ToString();
                    lblProject.Text = ds.Rows[0]["Project_Name"].ToString();
                    lblAmount.Text = ds.Rows[0]["Authorized_person"].ToString();
                }
            }
            catch (Exception)
            {
                throw;
            }
        }
    }
}