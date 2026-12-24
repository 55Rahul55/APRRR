using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class TestDate : System.Web.UI.Page
    {
        

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {

                    

                    DataTable dtTrees = new DataTable();
                    //DataTable dt1 = new DataTable();
                    //\\10.100.101.105\E$\APRRDOCS\Appendix1\CRR00005\Agriculture\\Test_PDF02_02_2023_02_44_15_PM.pdf
                    string imgpath = @"\\10.100.101.84\E$\APRRDOCS\TreesStructures\\1.png";
                    dtTrees.Columns.AddRange(new DataColumn[1] { new DataColumn("Imgpath")});
                    
                        dtTrees.Rows.Add(imgpath);
                   
                    //dtTrees = objAppbal.GetPNwiseTreesDetailsLAONew(lblApp1_LAO_AutoID.Text.Trim());
                    gvTreeStructCorpDetails.DataSource = dtTrees;
                    gvTreeStructCorpDetails.DataBind();
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        //protected void lnkbtnView_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','View','error');", true);
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
        
        protected void lnkbtnView_Click(object sender, EventArgs e)
        {

            try
            {
                mp1.Show();
            }
            catch (Exception)
            {

                throw;
            }


            ////lnkbtnView.OnClientClick = "showModal(); return false;";


            //// Handle the click event of the "View" link button here
            //// Get the selected row's index
            //LinkButton lnkbtnView = (LinkButton)sender;
            //GridViewRow row = (GridViewRow)lnkbtnView.NamingContainer;
            //int rowIndex = row.RowIndex;

            //// Assuming you have a method to fetch the image URL based on the row index
            //string imageUrl = GetImageUrlForRow(rowIndex);

            ////Image img = (Image)FindControl("ConteentPlaceHolder1_imgModal");
            ////img.ImageUrl = imageUrl;

            //// Set the image source in the modal
            //imgModal.ImageUrl = imageUrl;

            //// Show the modal popup
            ////ScriptManager.RegisterStartupScript(this, GetType(), "showModal", "$('#exampleModal').modal('show');", true);
            ////ScriptManager.RegisterStartupScript(this, GetType(), "showModal", "", true);
        }

        private string GetImageUrlForRow(int rowIndex)
        {
            // Temporary hardcoded image URL for testing
            string imgpath = @"\\10.100.101.84\E$\APRRDOCS\TreesStructures\\1.png";

            return imgpath;
        }
        
    }
}