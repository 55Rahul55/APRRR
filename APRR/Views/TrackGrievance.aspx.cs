using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using BAL;
using APRR.Utillities;

namespace APRR.Views
{
    public partial class TrackGrievance : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnsearch_Click(object sender, EventArgs e)
        {
            // DivDetails.Visible = true;

            DataTable BindDt = new DataTable();
            //string AadhaarNo = ;
            BindDt = objbal.Get_TrackGrievance(hdnaadhaar.Value);
            if (BindDt.Rows.Count > 0)
            {
                grdTrackGrievent.DataSource = BindDt;
                grdTrackGrievent.DataBind();
                txtAadharNum.Text = "";
                hdnaadhaar.Value = string.Empty;
            }
            else
            {
                grdTrackGrievent.Visible = false;
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','No Data Found !','error');", true);
                //txtAadharNum.Text = "";
                //hdnaadhaar.Value = string.Empty;
                //Response.Redirect("TrackGrievance.aspx");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Error!',
                            text: 'No Data Found !',
                            icon: 'error'

                        }).then((value) => {
                            window.location ='/APRR/Views/TrackGrievance.aspx';
                        });", true);
                return;

            }


        }

        protected void BtnGetDetails_Click(object sender, EventArgs e)
        {
            //lblMessg.Text = "Hit a button";
        }

        protected void grdTrackGrievent_RowDataBound(object sender, GridViewRowEventArgs e)
        {

        }

        protected void grdTrackGrievent_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "btnview")
            {
                string Photodata = e.CommandArgument.ToString();
                string url = "/APRR/Views/TrackGrievanceDocument.aspx?" + QStringEncDecrypt.Encrypt(Photodata.ToString().Trim());
                if (Photodata != "")
                {
                    System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "openModal", "window.open('" + url + "' ,'_blank');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error !','No File Found!','error');", true);
                    return;
                }
            }

        }

        //protected void grdhabitationgrid_PreRender(object sender, EventArgs e)
        //{
        //    if (grdhabitationgrid.Rows.Count > 0)
        //    {
        //        grdhabitationgrid.UseAccessibleHeader = true;
        //        grdhabitationgrid.HeaderRow.TableSection = TableRowSection.TableHeader;
        //        grdhabitationgrid.FooterRow.TableSection = TableRowSection.TableFooter;
        //    }
        //}

    }
}