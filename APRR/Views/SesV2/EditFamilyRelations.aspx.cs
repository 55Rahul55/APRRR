using BAL;
using DAL;
using APRR.Utillities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace APRR.Views.SesV2
{
    public partial class EditFamilyRelations : System.Web.UI.Page
    {
        string HHSID = string.Empty;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["HouseID"] != null && Session["HouseID"].ToString() != "")
                {
                    HHSID = Session["HouseID"].ToString();
                    Getfamilyrelationsdata(HHSID);
                }
                else
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
            }
        }

        protected void btnback_Click(object sender, EventArgs e)
        {
            Response.Redirect("HHSfamilyConformation.aspx?" + QStringEncDecrypt.Encrypt("HHSID=" + HHSID));
        }

        private void Getfamilyrelationsdata(string HouseHoldID)
        {
            sesDropdownBal obj = new sesDropdownBal();
            DataTable dt = obj.GetFamilyDetailsforEdit(HouseHoldID);
            if (dt.Rows.Count > 0)
            {
                grdfamilyrelations.DataSource = dt;
                grdfamilyrelations.DataBind();
            }
            else
            {
                grdfamilyrelations.DataSource = null;
                grdfamilyrelations.DataBind();
            }


        }




        //  FamilymemberID FamilymemberName

        private DataTable familymembersdatatable()
        {
            string memberid = string.Empty;
            string membername = string.Empty;
            DataTable dtfamilymembers = new DataTable();
            dtfamilymembers.Columns.Add("FamilymemberID", typeof(string));
            dtfamilymembers.Columns.Add("FamilymemberName", typeof(string));

            sesDropdownBal obj = new sesDropdownBal();
            DataTable dt = obj.GetFamilyDetailsforEdit(HHSID);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    memberid = dt.Rows[i]["FamilymemberID"].ToString();
                    membername = dt.Rows[i]["FamilymemberName"].ToString();
                    dtfamilymembers.Rows.Add(memberid, membername);
                }
            }

            return dtfamilymembers;
        }

        protected void grdfamilyrelations_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DropDownList ddlrelatedto = e.Row.FindControl("ddlrelatedto") as DropDownList;
                
                ddlrelatedto.DataSource = familymembersdatatable();
                ddlrelatedto.DataValueField = "FamilymemberID";
                ddlrelatedto.DataTextField = "FamilymemberName";
                ddlrelatedto.DataBind();
                ddlrelatedto.Items.Insert(0,new ListItem("Select","0"));


                string familymemberid = (e.Row.FindControl("lblrelatedto") as Label).Text;
                ddlrelatedto.Items.FindByValue(familymemberid).Selected = true;

           
                sesDropdownBal obj = new sesDropdownBal();
                DataTable dtrelations = obj.GetRelations();
                DropDownList ddlrelations = e.Row.FindControl("ddlrelations") as DropDownList;

                if (dtrelations.Rows.Count > 0)
                {
                    ddlrelations.DataSource = dtrelations;
                    ddlrelations.DataTextField = "RelationDesc"; // DistID	DistName
                    ddlrelations.DataValueField = "RelationID";
                    ddlrelations.DataBind();
                }

                ddlrelations.Items.Insert(0, new ListItem("select", "0"));

                string relationid = (e.Row.FindControl("lblrelation") as Label).Text;
                ddlrelations.Items.FindByValue(relationid).Selected = true;

            }
        }
    }
}