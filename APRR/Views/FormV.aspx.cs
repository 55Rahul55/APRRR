using BAL;
using DAL;
using DAL.VModels;
using System;
using System.Collections;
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
    public partial class FormV : System.Web.UI.Page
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
                            GetDistrict();
                            //DataTable dt = new DataTable();
                            //GridTempOtherfamilymembers.DataSource = dt;
                            //GridTempOtherfamilymembers.DataBind();
                            //GridAgricultureLand.DataSource = dt;
                            //GridAgricultureLand.DataBind();
                            //GridNonAgricultureLand.DataSource = dt;
                            //GridNonAgricultureLand.DataBind();
                            SetIntialRowforFamilyDetails();
                            SetIntialRowforAgriculture();
                            SetIntialRowforNonAgriculture();
                        }

                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindGender(DropDownList ddlgender)
        {
            ArrayList genderlist = new ArrayList();
            genderlist.Add(new ListItem("Male", "Male"));
            genderlist.Add(new ListItem("Female", "Female"));
            ddlgender.DataSource = genderlist;
            ddlgender.DataBind();
        }
        public void BindRelation(DropDownList ddlrelations)
        {
            ArrayList relationlist = new ArrayList();
            relationlist.Add(new ListItem("Son", "Son"));
            relationlist.Add(new ListItem("Daughter", "Daughter"));
            ddlrelations.DataSource = relationlist;
            ddlrelations.DataBind();
        }
        public void GetDistrict()
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("-Select-", "00"));

            }
            catch (Exception ex)
            {

            }
        }
        public void BindMandal()
        {
            UsersBAL objbal = new UsersBAL();
            //District = ddlDistrict.SelectedItem.Value;
            DataTable dtMandal = new DataTable();
            try
            {
                dtMandal = objbal.Get_Mandal(ddlDistrict.SelectedValue.Trim());
                ddlMandal.Items.Clear();
                if (dtMandal.Rows.Count > 0)
                {
                    ddlMandal.DataSource = dtMandal;
                    ddlMandal.DataTextField = "MandalName"; //DistID	MandalID	MandalName
                    ddlMandal.DataValueField = "MandalID";
                    ddlMandal.DataBind();
                }
                ddlMandal.Items.Insert(0, new ListItem("Select", "00"));
                // ddlmandal.Items.Insert(0, new ListItem("ALL", "00"));
            }
            catch (Exception ex)
            {


            }

        }
        public void GetVillge()
        {

        }
        private void SetIntialRowforFamilyDetails()
        {
            try
            {
                DataTable fdt = new DataTable();
                DataRow dr = null;
                fdt.Columns.AddRange(new DataColumn[5] { new DataColumn("Id",typeof(string)),new DataColumn("Name",typeof(string)), new DataColumn("Gender",typeof(string)),
                    new DataColumn("Relation",typeof(string)),new DataColumn("DateOfBirth",typeof(string)),
                    /*new DataColumn("Age",typeof(string))*/}); //
                dr = fdt.NewRow();
                dr["Id"] = 1;
                dr["Name"] = string.Empty;
                dr["Gender"] = string.Empty;
                dr["Relation"] = string.Empty;
                dr["DateOfBirth"] = string.Empty;
                //dr["Age"] = string.Empty;
                fdt.Rows.Add(dr);
                ViewState["tempFamilyTable"] = fdt;
                GridTempOtherfamilymembers.DataSource = fdt;
                GridTempOtherfamilymembers.DataBind();
                //DropDownList ddlGender = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[2].FindControl("ddlGender");
                //DropDownList ddlRelation = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[3].FindControl("ddlRelation");
                //BindGender(ddlGender);
                //BindRelation(ddlRelation);
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            AddNewRowToGrid();
        }
        public void AddNewRowToGrid()
        {
            if (ViewState["tempFamilyTable"] != null)
            {
                DataTable dtCurrentbl = (DataTable)ViewState["tempFamilyTable"];
                DataRow drCurrentRow = null;
                if (dtCurrentbl.Rows.Count > 0)
                {
                    drCurrentRow = dtCurrentbl.NewRow();
                    drCurrentRow["Id"] = dtCurrentbl.Rows.Count + 1;
                    dtCurrentbl.Rows.Add(drCurrentRow);
                    ViewState["tempFamilyTable"] = dtCurrentbl;

                    for (int i = 0; i < dtCurrentbl.Rows.Count - 1; i++)
                    {
                        TextBox txtName = (TextBox)GridTempOtherfamilymembers.Rows[i].Cells[2].FindControl("txtName");
                        DropDownList ddlGenders = (DropDownList)GridTempOtherfamilymembers.Rows[i].Cells[3].FindControl("ddlGender");
                        DropDownList ddlRelations = (DropDownList)GridTempOtherfamilymembers.Rows[i].Cells[4].FindControl("ddlRelation");
                        TextBox txtDoB = (TextBox)GridTempOtherfamilymembers.Rows[i].Cells[5].FindControl("txtDateofBirth");
                        //TextBox txtAge = (TextBox)GridTempOtherfamilymembers.Rows[i].Cells[6].FindControl("txtAge");
                        dtCurrentbl.Rows[i]["Name"] = txtName.Text;
                        dtCurrentbl.Rows[i]["Gender"] = ddlGenders.SelectedItem.Text;
                        dtCurrentbl.Rows[i]["Relation"] = ddlRelations.SelectedItem.Text;
                        dtCurrentbl.Rows[i]["DateOfBirth"] = txtDoB.Text;
                        //dtCurrentbl.Rows[i]["Age"] = txtAge.Text;
                        //BindGender(ddlGenders);
                        //BindRelation(ddlRelations);
                    }
                    GridTempOtherfamilymembers.DataSource = dtCurrentbl;
                    GridTempOtherfamilymembers.DataBind();
                    //DropDownList ddlGender = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[2].FindControl("ddlGender");
                    //DropDownList ddlRelation = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[3].FindControl("ddlRelation");
                    //BindGender(ddlGender);
                    //BindRelation(ddlRelation);
                }
            }
            else
            {

            }
            setPreviousdata();
        }

        private void setPreviousdata()
        {
            int rowIndex = 0;
            if (ViewState["tempFamilyTable"] != null)
            {
                DataTable dt = (DataTable)ViewState["tempFamilyTable"];
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count - 1; i++)
                    {
                        TextBox txtName = (TextBox)GridTempOtherfamilymembers.Rows[i].Cells[2].FindControl("txtName");
                        DropDownList ddlGender = (DropDownList)GridTempOtherfamilymembers.Rows[i].Cells[3].FindControl("ddlGender");
                        DropDownList ddlRelation = (DropDownList)GridTempOtherfamilymembers.Rows[i].Cells[4].FindControl("ddlRelation");
                        TextBox txtDoB = (TextBox)GridTempOtherfamilymembers.Rows[i].Cells[5].FindControl("txtDateofBirth");
                        //TextBox txtAge = (TextBox)GridTempOtherfamilymembers.Rows[i].Cells[6].FindControl("txtAge");
                        //ddlGender.ClearSelection();
                        //ddlGender.ClearSelection();
                        //BindGender(ddlGender);
                        //BindRelation(ddlRelation);
                        if (i < dt.Rows.Count - 1)
                        {
                            txtName.Text = dt.Rows[i]["Name"].ToString();
                            ddlGender.Items.FindByText(dt.Rows[i]["Gender"].ToString()).Selected = true;
                            ddlRelation.Items.FindByText(dt.Rows[i]["Relation"].ToString()).Selected = true;
                            txtDoB.Text = dt.Rows[i]["DateOfBirth"].ToString();
                            //txtAge.Text = dt.Rows[i]["Age"].ToString();

                        }
                        rowIndex++;
                    }
                }
            }
        }

        private void SetIntialRowforAgriculture()
        {
            try
            {
                DataTable agcdt = new DataTable();
                DataRow dr = null;
                agcdt.Columns.AddRange(new DataColumn[8] { new DataColumn("Id",typeof(string)),new DataColumn("Surveno",typeof(string)),new DataColumn("ExtentoflandownedinAcres",typeof(string)), new DataColumn("ExtentunderAcquisitioninAcres",typeof(string)),
                    new DataColumn("ROR1B-PattaNo",typeof(string)),new DataColumn("Disputedlands",typeof(string)),
                    new DataColumn("DisputedType",typeof(string)),new DataColumn("RemarksforDispute",typeof(string))}); //
                dr = agcdt.NewRow();
                dr["Id"] = 1;
                dr["Surveno"] = string.Empty;
                dr["ExtentoflandownedinAcres"] = string.Empty;
                dr["ExtentunderAcquisitioninAcres"] = string.Empty;
                dr["ROR1B-PattaNo"] = string.Empty;
                dr["Disputedlands"] = string.Empty;
                //dr["DisputedType"] = string.Empty;
                dr["RemarksforDispute"] = string.Empty;
                agcdt.Rows.Add(dr);
                ViewState["tempAgriculture"] = agcdt;
                GridAgricultureLand.DataSource = agcdt;
                GridAgricultureLand.DataBind();
                //DropDownList ddllDisputedType = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[2].FindControl("DisputedType");
                //DropDownList ddlRelation = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[3].FindControl("ddlRelation");
                //BindGender(ddlGender);
                DropDownList ddldisputedType = (DropDownList)GridAgricultureLand.Rows[0].Cells[6].FindControl("ddlDisputedType");
                BindDisputedTypes(ddldisputedType);
                //BindRelation(ddlRelation);
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void AddNewRowToAgricultireGrid()
        {
            if (ViewState["tempAgriculture"] != null)
            {
                DataTable dtCurrentbl = (DataTable)ViewState["tempAgriculture"];
                DataRow drCurrentRow = null;
                if (dtCurrentbl.Rows.Count > 0)
                {
                    drCurrentRow = dtCurrentbl.NewRow();
                    drCurrentRow["Id"] = dtCurrentbl.Rows.Count + 1;
                    int rowcount = dtCurrentbl.Rows.Count + 1;
                    dtCurrentbl.Rows.Add(drCurrentRow);
                    ViewState["tempAgriculture"] = dtCurrentbl;

                    for (int i = 0; i < dtCurrentbl.Rows.Count - 1; i++)
                    {
                        TextBox txtSurNo = (TextBox)GridAgricultureLand.Rows[i].Cells[2].FindControl("txtSurveNumber");
                        TextBox txtExofland = (TextBox)GridAgricultureLand.Rows[i].Cells[3].FindControl("txtExtentoflandowned");
                        TextBox txtExAcq = (TextBox)GridAgricultureLand.Rows[i].Cells[4].FindControl("txtExtentunderAcquisition");
                        TextBox txtRorpatta = (TextBox)GridAgricultureLand.Rows[i].Cells[5].FindControl("txtROR1BPattaNo");
                        RadioButtonList radioDisputLands = (RadioButtonList)GridAgricultureLand.Rows[i].Cells[6].FindControl("radioDisputedlands");
                        DropDownList ddlDisputedType = (DropDownList)GridAgricultureLand.Rows[i].Cells[7].FindControl("ddlDisputedType");
                        TextBox txtremarks = (TextBox)GridAgricultureLand.Rows[i].Cells[8].FindControl("txtRemarksforDispute");

                        dtCurrentbl.Rows[i]["Surveno"] = txtSurNo.Text;
                        dtCurrentbl.Rows[i]["ExtentoflandownedinAcres"] = txtExofland.Text;
                        dtCurrentbl.Rows[i]["ExtentunderAcquisitioninAcres"] = txtExAcq.Text;
                        dtCurrentbl.Rows[i]["ROR1B-PattaNo"] = txtRorpatta.Text;
                        dtCurrentbl.Rows[i]["Disputedlands"] = radioDisputLands.SelectedItem.Text;
                        dtCurrentbl.Rows[i]["DisputedType"] = ddlDisputedType.SelectedItem.Text;
                        dtCurrentbl.Rows[i]["RemarksforDispute"] = txtremarks.Text;
                        //dtCurrentbl.Rows[i]["Age"] = txtAge.Text;
                        //BindGender(ddlGenders);
                        //BindRelation(ddlRelations);
                    }
                    GridAgricultureLand.DataSource = dtCurrentbl;
                    GridAgricultureLand.DataBind();
                    //DropDownList disputedTypes = (DropDownList)GridAgricultureLand.Rows[rowcount].Cells[6].FindControl("ddlDisputedType");
                    //DropDownList ddlRelation = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[3].FindControl("ddlRelation");
                    //BindDisputedTypes(disputedTypes);
                    //BindRelation(ddlRelation);
                }
            }
            else
            {

            }
            setPreviousdataForAgicul();
        }

        protected void btnAgcAddNew_Click(object sender, EventArgs e)
        {
            AddNewRowToAgricultireGrid();
        }
        private void setPreviousdataForAgicul()
        {
            int rowIndex = 0;
            if (ViewState["tempAgriculture"] != null)
            {
                DataTable dt = (DataTable)ViewState["tempAgriculture"];
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        TextBox txtSurveno = (TextBox)GridAgricultureLand.Rows[i].Cells[1].FindControl("txtSurveNumber");
                        TextBox txtExtofland = (TextBox)GridAgricultureLand.Rows[i].Cells[2].FindControl("txtExtentoflandowned");
                        TextBox txtExAcq = (TextBox)GridAgricultureLand.Rows[i].Cells[5].FindControl("txtExtentunderAcquisition");
                        TextBox txtRorpatta = (TextBox)GridAgricultureLand.Rows[i].Cells[6].FindControl("txtROR1BPattaNo");
                        RadioButtonList radioDispulands = (RadioButtonList)GridAgricultureLand.Rows[i].Cells[3].FindControl("radioDisputedlands");
                        TextBox txtremarks = (TextBox)GridAgricultureLand.Rows[i].Cells[5].FindControl("txtRemarksforDispute");
                        DropDownList ddlDispLand = (DropDownList)GridAgricultureLand.Rows[rowIndex].Cells[4].FindControl("ddlDisputedType");

                        //ddlDispLand.ClearSelection();
                        //ddlGender.ClearSelection();
                        BindDisputedTypes(ddlDispLand);
                        //BindRelation(ddlRelation);
                        if (i < dt.Rows.Count - 1)
                        {
                            txtSurveno.Text = dt.Rows[i]["Surveno"].ToString();
                            txtExtofland.Text = dt.Rows[i]["ExtentoflandownedinAcres"].ToString();
                            txtExAcq.Text = dt.Rows[i]["ExtentunderAcquisitioninAcres"].ToString();
                            txtRorpatta.Text = dt.Rows[i]["ROR1B-PattaNo"].ToString();
                            if (dt.Rows[i]["Disputedlands"].ToString() == "Yes")
                            {
                                radioDispulands.SelectedValue = "Y";
                                ddlDispLand.Enabled = true;
                                txtremarks.Enabled = true;
                            }
                            else
                            {
                                radioDispulands.SelectedValue = "N";
                                ddlDispLand.Enabled = false;
                                txtremarks.Enabled = false;
                            }
                            //radioDispulands.Items.FindByText(dt.Rows[i]["Disputedlands"].ToString()).Selected = true;
                            ddlDispLand.ClearSelection();
                            ddlDispLand.Items.FindByText(dt.Rows[i]["DisputedType"].ToString()).Selected = true;
                            txtremarks.Text = dt.Rows[i]["RemarksforDispute"].ToString();
                        }
                        rowIndex++;
                    }
                }
            }
        }

        protected void btnRemove_Click(object sender, EventArgs e)
        {
            if (ViewState["tempFamilyTable"] != null)
            {
                DataTable dt = (DataTable)ViewState["tempFamilyTable"];
                foreach (GridViewRow row in GridTempOtherfamilymembers.Rows)
                {
                    CheckBox ckbox = row.FindControl("chkfamilymem") as CheckBox;
                    if (ckbox.Checked)
                    {
                        int rowIndex = row.RowIndex;
                        if (dt.Rows.Count > 1)
                        {
                            if (row.RowIndex < dt.Rows.Count - 1)
                            {
                                dt.Rows.Remove(dt.Rows[rowIndex]);
                            }
                        }
                    }
                }
                ResetRowIndex(dt);
                ViewState["tempFamilyTable"] = dt;
                GridTempOtherfamilymembers.DataSource = dt;
                GridTempOtherfamilymembers.DataBind();
            }



            //foreach (GridViewRow row in GridTempOtherfamilymembers.Rows)
            //{
            //    CheckBox ckbox = row.FindControl("chkfamilymem") as CheckBox;
            //    if (ckbox.Checked)
            //    {
            //        int rowIndex = row.RowIndex;
            //        if (ViewState["tempFamilyTable"] != null)
            //        {
            //            DataTable dt = (DataTable)ViewState["tempFamilyTable"];
            //            if (dt.Rows.Count > 1)
            //            {
            //                if (row.RowIndex < dt.Rows.Count - 1)
            //                {
            //                    dt.Rows.Remove(dt.Rows[rowIndex]);
            //                    ResetRowIndex(dt);
            //                }
            //            }
            //            ViewState["tempFamilyTable"] = dt;
            //            GridTempOtherfamilymembers.DataSource = dt;
            //            GridTempOtherfamilymembers.DataBind();
            //        }
            //    }
            //}
            setPreviousdata();
        }
        private void ResetRowIndex(DataTable dt)
        {
            int rownum = 1;
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow row in dt.Rows)
                {
                    row[0] = rownum;
                    rownum++;
                }
            }
        }

        protected void btnAgcRemove_Click(object sender, EventArgs e)
        {
            foreach (GridViewRow row in GridAgricultureLand.Rows)
            {
                CheckBox ckbox = row.FindControl("CheckAgriCultureLand") as CheckBox;
                if (ckbox.Checked)
                {
                    int rowIndex = row.RowIndex;
                    if (ViewState["tempAgriculture"] != null)
                    {
                        DataTable dt = (DataTable)ViewState["tempAgriculture"];
                        if (dt.Rows.Count > 1)
                        {
                            if (row.RowIndex < dt.Rows.Count - 1)
                            {
                                dt.Rows.Remove(dt.Rows[rowIndex]);
                                ResetRowIndex(dt);
                            }
                        }
                        ViewState["tempAgriculture"] = dt;
                        GridAgricultureLand.DataSource = dt;
                        GridAgricultureLand.DataBind();
                    }
                }
            }
            setPreviousdataForAgicul();
        }

        private void SetIntialRowforNonAgriculture()
        {
            try
            {
                DataTable agcdt = new DataTable();
                DataRow dr = null;
                agcdt.Columns.AddRange(new DataColumn[8] { new DataColumn("Id",typeof(string)),new DataColumn("Surveno",typeof(string)),new DataColumn("ExtentoflandownedYards",typeof(string)), new DataColumn("ExtentunderAcquisition",typeof(string)),
                    new DataColumn("ROR1B-PattaNo",typeof(string)),new DataColumn("Disputedlands",typeof(string)),
                    new DataColumn("DisputedType",typeof(string)),new DataColumn("RemarksforDispute",typeof(string))}); //
                dr = agcdt.NewRow();
                dr["Id"] = 1;
                dr["Surveno"] = string.Empty;
                dr["ExtentoflandownedYards"] = string.Empty;
                dr["ExtentunderAcquisition"] = string.Empty;
                dr["ROR1B-PattaNo"] = string.Empty;
                dr["Disputedlands"] = string.Empty;
                dr["DisputedType"] = string.Empty;
                dr["RemarksforDispute"] = string.Empty;
                agcdt.Rows.Add(dr);
                ViewState["tempNonAgriculture"] = agcdt;
                GridNonAgricultureLand.DataSource = agcdt;
                GridNonAgricultureLand.DataBind();
                //DropDownList ddllDisputedType = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[2].FindControl("DisputedType");
                //DropDownList ddlRelation = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[3].FindControl("ddlRelation");
                //BindGender(ddlGender);
                //BindRelation(ddlRelation);
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void AddNewRowToNonAgricultireGrid()
        {
            if (ViewState["tempNonAgriculture"] != null)
            {
                DataTable dtCurrentbl = (DataTable)ViewState["tempNonAgriculture"];
                DataRow drCurrentRow = null;
                if (dtCurrentbl.Rows.Count > 0)
                {
                    drCurrentRow = dtCurrentbl.NewRow();
                    drCurrentRow["Id"] = dtCurrentbl.Rows.Count + 1;

                    dtCurrentbl.Rows.Add(drCurrentRow);
                    ViewState["tempNonAgriculture"] = dtCurrentbl;

                    for (int i = 0; i < dtCurrentbl.Rows.Count - 1; i++)
                    {
                        TextBox txtNonSurveno = (TextBox)GridNonAgricultureLand.Rows[i].Cells[2].FindControl("txtNonSurveNumber");
                        TextBox txtNonExofland = (TextBox)GridNonAgricultureLand.Rows[i].Cells[3].FindControl("txtNonAgriExtentoflandowned");
                        TextBox txtNonExAcq = (TextBox)GridNonAgricultureLand.Rows[i].Cells[4].FindControl("txtNonAgriExtentunderAcquisition");
                        TextBox txtNonRorpatta = (TextBox)GridNonAgricultureLand.Rows[i].Cells[5].FindControl("txtNonAgriROR1BPattaNo");
                        RadioButtonList radiononDisputLands = (RadioButtonList)GridNonAgricultureLand.Rows[i].Cells[6].FindControl("radioNonAgriDisputedlands");
                        DropDownList ddlNonDisputedType = (DropDownList)GridNonAgricultureLand.Rows[i].Cells[7].FindControl("ddlNonAgriDisputedType");
                        TextBox txtremarks = (TextBox)GridNonAgricultureLand.Rows[i].Cells[8].FindControl("txtNonAgriRemarksforDispute");
                        dtCurrentbl.Rows[i]["Surveno"] = txtNonSurveno.Text;
                        dtCurrentbl.Rows[i]["ExtentoflandownedYards"] = txtNonExofland.Text;
                        dtCurrentbl.Rows[i]["ExtentunderAcquisition"] = txtNonExAcq.Text;
                        dtCurrentbl.Rows[i]["ROR1B-PattaNo"] = txtNonRorpatta.Text;
                        dtCurrentbl.Rows[i]["Disputedlands"] = radiononDisputLands.SelectedItem.Text;
                        dtCurrentbl.Rows[i]["DisputedType"] = ddlNonDisputedType.SelectedItem.Text;
                        dtCurrentbl.Rows[i]["RemarksforDispute"] = txtremarks.Text;
                        //dtCurrentbl.Rows[i]["Age"] = txtAge.Text;
                        //BindGender(ddlGenders);
                        //BindRelation(ddlRelations);
                    }
                    GridNonAgricultureLand.DataSource = dtCurrentbl;
                    GridNonAgricultureLand.DataBind();
                    //DropDownList ddlGender = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[2].FindControl("ddlGender");
                    //DropDownList ddlRelation = (DropDownList)GridTempOtherfamilymembers.Rows[0].Cells[3].FindControl("ddlRelation");
                    //DropDownList ddlDisputedType = (DropDownList)GridNonAgricultureLand.Rows[0].Cells[6].FindControl("ddlNonAgriDisputedType");
                    //BindDisputedTypes(ddlDisputedType);
                    //BindGender(ddlGender);
                    //BindRelation(ddlRelation);
                }
            }
            else
            {

            }
            setPreviousdataForNonAgicul();
        }

        private void setPreviousdataForNonAgicul()
        {
            int rowIndex = 0;
            if (ViewState["tempNonAgriculture"] != null)
            {
                DataTable dt = (DataTable)ViewState["tempNonAgriculture"];
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        TextBox txtNonSurveno = (TextBox)GridNonAgricultureLand.Rows[i].Cells[1].FindControl("txtNonSurveNumber");
                        TextBox txtNonExtofland = (TextBox)GridNonAgricultureLand.Rows[i].Cells[2].FindControl("txtNonAgriExtentoflandowned");
                        TextBox txtnonExAcq = (TextBox)GridNonAgricultureLand.Rows[i].Cells[3].FindControl("txtNonAgriExtentunderAcquisition");
                        TextBox txtNonRorpatta = (TextBox)GridNonAgricultureLand.Rows[i].Cells[4].FindControl("txtNonAgriROR1BPattaNo");
                        RadioButtonList radiononDispulands = (RadioButtonList)GridNonAgricultureLand.Rows[i].Cells[5].FindControl("radioNonAgriDisputedlands");
                        DropDownList ddlNonDispLand = (DropDownList)GridNonAgricultureLand.Rows[i].Cells[7].FindControl("ddlNonAgriDisputedType");
                        TextBox txtNonremarks = (TextBox)GridNonAgricultureLand.Rows[rowIndex].Cells[7].FindControl("txtNonAgriRemarksforDispute");
                        //ddlNonDispLand.ClearSelection();
                        //ddlGender.ClearSelection();
                        BindDisputedTypes(ddlNonDispLand);
                        //BindRelation(ddlRelation);
                        if (i < dt.Rows.Count - 1)
                        {
                            txtNonSurveno.Text = dt.Rows[i]["Surveno"].ToString();
                            txtNonExtofland.Text = dt.Rows[i]["ExtentoflandownedYards"].ToString();
                            txtnonExAcq.Text = dt.Rows[i]["ExtentunderAcquisition"].ToString();
                            txtNonRorpatta.Text = dt.Rows[i]["ROR1B-PattaNo"].ToString();
                            if (dt.Rows[i]["Disputedlands"].ToString() == "Yes")
                            {
                                radiononDispulands.SelectedValue = "Y";
                                ddlNonDispLand.Enabled = true;
                                txtNonremarks.Enabled = true;
                            }
                            else
                            {
                                radiononDispulands.SelectedValue = "N";
                                ddlNonDispLand.Enabled = false;
                                txtNonremarks.Enabled = false;
                            }
                            //radioDispulands.Items.FindByText(dt.Rows[i]["Disputedlands"].ToString()).Selected = true;
                            ddlNonDispLand.ClearSelection();
                            ddlNonDispLand.Items.FindByText(dt.Rows[i]["DisputedType"].ToString()).Selected = true;
                            txtNonremarks.Text = dt.Rows[i]["RemarksforDispute"].ToString();
                        }
                        rowIndex++;
                    }
                }
            }
        }

        protected void btnNonAgriAddRow_Click(object sender, EventArgs e)
        {
            AddNewRowToNonAgricultireGrid();
        }

        protected void btnNonAgriDeleteRow_Click(object sender, EventArgs e)
        {
            foreach (GridViewRow row in GridNonAgricultureLand.Rows)
            {
                CheckBox ckbox = row.FindControl("CheckNonAgriCultureLand") as CheckBox;
                if (ckbox.Checked)
                {
                    int rowIndex = row.RowIndex;
                    if (ViewState["tempNonAgriculture"] != null)
                    {
                        DataTable dt = (DataTable)ViewState["tempNonAgriculture"];
                        if (dt.Rows.Count > 1)
                        {
                            if (row.RowIndex < dt.Rows.Count - 1)
                            {
                                dt.Rows.Remove(dt.Rows[rowIndex]);
                                ResetRowIndex(dt);
                            }
                        }
                        ViewState["tempNonAgriculture"] = dt;
                        GridNonAgricultureLand.DataSource = dt;
                        GridNonAgricultureLand.DataBind();
                    }
                }
            }
            setPreviousdataForNonAgicul();
        }

        protected void radioDisputedlands_SelectedIndexChanged(object sender, EventArgs e)
        {
            foreach (GridViewRow row in GridAgricultureLand.Rows)
            {
                DropDownList ddlDisputed = row.FindControl("ddlDisputedType") as DropDownList;
                TextBox txtRemarks = row.FindControl("txtRemarksforDispute") as TextBox;
                RadioButtonList radio = row.FindControl("radioDisputedlands") as RadioButtonList;
                if (radio.SelectedItem.Text == "No")
                {
                    ddlDisputed.Enabled = false;
                    txtRemarks.Enabled = false;
                }
                else
                {
                    ddlDisputed.Enabled = true;
                    txtRemarks.Enabled = true;
                }
            }
        }

        protected void radioNonAgriDisputedlands_SelectedIndexChanged(object sender, EventArgs e)
        {
            foreach (GridViewRow row in GridNonAgricultureLand.Rows)
            {
                DropDownList ddlDisputed = row.FindControl("ddlNonAgriDisputedType") as DropDownList;
                TextBox txtRemarks = row.FindControl("txtNonAgriRemarksforDispute") as TextBox;
                RadioButtonList radio = row.FindControl("radioNonAgriDisputedlands") as RadioButtonList;
                if (radio.SelectedItem.Text == "No")
                {
                    ddlDisputed.Enabled = false;
                    txtRemarks.Enabled = false;
                }
                else
                {
                    ddlDisputed.Enabled = true;
                    txtRemarks.Enabled = true;
                }
            }
        }

        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ddlVillage.Items.Clear();
                BindMandal();

            }
            catch (Exception)
            {

                throw;
            }
        }
        private void BindVillages()
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtvill = objbal.Get_Village(ddlDistrict.SelectedValue.ToString().Trim(), ddlMandal.SelectedValue.ToString().Trim());
                ddlVillage.Items.Clear();
                if (dtvill.Rows.Count > 0)
                {
                    ddlVillage.DataSource = dtvill; //DistID	MandalID	VillageID	VillageName
                    ddlVillage.DataTextField = "VillageName";
                    ddlVillage.DataValueField = "VillageID";
                    ddlVillage.DataBind();
                }
                ddlVillage.Items.Insert(0, new ListItem("Select", "00"));
            }
            catch (Exception)
            {

                throw;
            }
        }
        private void BindDisputedTypes(DropDownList ddldisputedtype)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dTypevill = objbal.GetDisputedTypesBAL();
                ddldisputedtype.Items.Clear();
                if (dTypevill.Rows.Count > 0)
                {
                    ddldisputedtype.DataSource = dTypevill; //DistID	MandalID	VillageID	VillageName
                    ddldisputedtype.DataTextField = "Name";
                    ddldisputedtype.DataValueField = "ID";
                    ddldisputedtype.DataBind();
                }
                ddldisputedtype.Items.Insert(0, new ListItem("-Select-", "00"));
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void ddlMandal_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlVillage.Items.Clear();
            BindVillages();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            FormVVM formv = new FormVVM();
            formv.Form_V_FamilyDetails_Type = new DataTable();
            formv.Form_V_AgricultureLandDetails_Type = new DataTable();
            formv.Form_V_Non_AgricultureLandDetails_Type = new DataTable();
            //formv.AgricultureDetails = new List<AgricultureLand>();
            //formv.NonAgricultureDetails = new List<NonAgricultureLand>();
            formv.ProjectID = portalUser.UserID.ToString();
            formv.DateOfConsent = Convert.ToDateTime(txtDateOfConsent.Text);
            formv.NoOfOwners = ddlNoofOwners.SelectedValue.ToString();
            formv.AadhaarNo = txtAadhaarNo.Text;
            formv.LandOwnerName = txtNameofTheLandOwner.Text;
            formv.MobileNO = txtMobileNumber.Text;
            formv.SpouseName = txtNameoftheSpouse.Text;
            formv.NameOfFather_Mother = txtNameofFatherMother.Text;
            formv.District = ddlDistrict.SelectedValue.ToString();
            formv.Mandal = ddlMandal.SelectedValue.ToString();
            formv.Panchayat = ddlGramPanchayat.SelectedValue.ToString();
            formv.Village = ddlVillage.SelectedValue.ToString();
            formv.DoorNo = txtDoorPlotNo.Text;
            formv.PinCode = txtPinCode.Text;
            formv.AgreeOfAcquisition = radioAgree.SelectedValue;
            formv.CreatedBy = portalUser.UserID.ToString();
            formv.SystemIP = "";
            if (FileUploadTermsandconditions.HasFile)
            {
                formv.FilePath = SaveFile(FileUploadTermsandconditions,portalUser.UserID.ToString());
            }
            else
            {
                formv.FilePath = "";
            }
            FamilyDetails family = new FamilyDetails();
            int famcount = 0;
            formv.Form_V_FamilyDetails_Type.Columns.Add("Name", typeof(string));
            formv.Form_V_FamilyDetails_Type.Columns.Add("Gender", typeof(string));
            formv.Form_V_FamilyDetails_Type.Columns.Add("Relation", typeof(string));
            formv.Form_V_FamilyDetails_Type.Columns.Add("DateOfBirth", typeof(DateTime));
            foreach (GridViewRow row in GridTempOtherfamilymembers.Rows)
            {
                if (GridTempOtherfamilymembers.Rows.Count > famcount + 1)
                {
                    DataRow dr = formv.Form_V_FamilyDetails_Type.NewRow();

                    TextBox txtName = row.FindControl("txtName") as TextBox;
                    DropDownList ddlgender = (DropDownList)row.FindControl("ddlGender");
                    DropDownList ddlrelation = (DropDownList)row.FindControl("ddlRelation");
                    TextBox dateofb = row.FindControl("txtDateofBirth") as TextBox;
                    family.Name = txtName.Text;
                    family.Gender = ddlgender.SelectedValue.ToString();
                    family.Relation = ddlrelation.SelectedValue.ToString();
                    family.DateOfBirth = DateTime.ParseExact(dateofb.Text, "dd/MM/yyyy", null);

                    dr["Name"] = txtName.Text;
                    dr["Gender"] = ddlgender.SelectedValue.ToString();
                    dr["Relation"] = ddlrelation.SelectedValue.ToString();
                    dr["DateOfBirth"] = DateTime.ParseExact(dateofb.Text, "dd/MM/yyyy", null);
                    formv.Form_V_FamilyDetails_Type.Rows.Add(dr);
                    //formv.FamilyDetails.Add(family);
                }
                famcount++;
            }
            //AgricultureLand agc = new AgricultureLand();
            int agricount = 0;
            formv.Form_V_AgricultureLandDetails_Type.Columns.Add("SurveyNo", typeof(string));
            formv.Form_V_AgricultureLandDetails_Type.Columns.Add("ExtentLandOwnedINAcres", typeof(decimal));
            formv.Form_V_AgricultureLandDetails_Type.Columns.Add("ExtentUnderAcquisitionINAcres", typeof(decimal));
            formv.Form_V_AgricultureLandDetails_Type.Columns.Add("1B_PattaRegistrationDocumentNo", typeof(string));
            formv.Form_V_AgricultureLandDetails_Type.Columns.Add("DisputedLandsIfAny", typeof(char));
            formv.Form_V_AgricultureLandDetails_Type.Columns.Add("DisputeType", typeof(string));
            formv.Form_V_AgricultureLandDetails_Type.Columns.Add("DisputeRemarks", typeof(string));
            foreach (GridViewRow row in GridAgricultureLand.Rows)
            {
                if (GridAgricultureLand.Rows.Count > agricount + 1)
                {
                    DataRow dr = formv.Form_V_AgricultureLandDetails_Type.NewRow();

                    TextBox txtsurvenum = row.FindControl("txtSurveNumber") as TextBox;
                    TextBox extendofland = row.FindControl("txtExtentoflandowned") as TextBox;
                    TextBox extendunderAcq = row.FindControl("txtExtentunderAcquisition") as TextBox;
                    TextBox pattaNum = row.FindControl("txtROR1BPattaNo") as TextBox;
                    TextBox remarks = row.FindControl("txtRemarksforDispute") as TextBox;
                    DropDownList ddlDisputed = row.FindControl("ddlDisputedType") as DropDownList;
                    RadioButtonList radio = row.FindControl("radioDisputedlands") as RadioButtonList;

                    dr["SurveyNo"] = txtsurvenum.Text;
                    dr["ExtentLandOwnedINAcres"] = Convert.ToDecimal(extendofland.Text);
                    dr["ExtentUnderAcquisitionINAcres"] = Convert.ToDecimal(extendunderAcq.Text);
                    dr["1B_PattaRegistrationDocumentNo"] = pattaNum.Text;
                    dr["DisputedLandsIfAny"] = Convert.ToChar(radio.SelectedValue.ToString());
                    dr["DisputeType"] = ddlDisputed.SelectedValue.ToString();
                    dr["DisputeRemarks"] = remarks.Text;
                    formv.Form_V_AgricultureLandDetails_Type.Rows.Add(dr);
                    //agc.SurveyNo = txtsurvenum.Text;
                    //agc.ExtentLandOwnedINAcres = extendofland.Text;
                    //agc.ExtentUnderAcquisitionINAcres = extendunderAcq.Text;
                    //agc.B_PattaRegistrationDocumentNo = pattaNum.Text;
                    //agc.DisputedLandsIfAny = radio.SelectedValue.ToString();
                    //agc.DisputeType = ddlDisputed.SelectedValue.ToString();
                    //agc.DisputeRemarks = remarks.Text;
                    //formv.AgricultureDetails.Add(agc);
                }
                agricount++;
            }
            NonAgricultureLand nonAgc = new NonAgricultureLand();
            int nonagricount = 0;
            formv.Form_V_Non_AgricultureLandDetails_Type.Columns.Add("SurveyNo", typeof(string));
            formv.Form_V_Non_AgricultureLandDetails_Type.Columns.Add("ExtentLandOwnedINSqYards", typeof(decimal));
            formv.Form_V_Non_AgricultureLandDetails_Type.Columns.Add("ExtentUnderAcquisitionINSqYards", typeof(decimal));
            formv.Form_V_Non_AgricultureLandDetails_Type.Columns.Add("1B_PattaRegistrationDocumentNo", typeof(string));
            formv.Form_V_Non_AgricultureLandDetails_Type.Columns.Add("DisputedLandsIfAny", typeof(char));
            formv.Form_V_Non_AgricultureLandDetails_Type.Columns.Add("DisputeType", typeof(string));
            formv.Form_V_Non_AgricultureLandDetails_Type.Columns.Add("DisputeRemarks", typeof(string));
            foreach (GridViewRow row in GridNonAgricultureLand.Rows)
            {
                if (GridNonAgricultureLand.Rows.Count > nonagricount + 1)
                {
                    DataRow dr = formv.Form_V_Non_AgricultureLandDetails_Type.NewRow();
                    TextBox txtsurvenum = row.FindControl("txtNonSurveNumber") as TextBox;
                    TextBox extendofland = row.FindControl("txtNonAgriExtentoflandowned") as TextBox;
                    TextBox extendunderAcq = row.FindControl("txtNonAgriExtentunderAcquisition") as TextBox;
                    TextBox pattaNum = row.FindControl("txtNonAgriROR1BPattaNo") as TextBox;
                    TextBox remarks = row.FindControl("txtNonAgriRemarksforDispute") as TextBox;
                    DropDownList ddlDisputed = row.FindControl("ddlNonAgriDisputedType") as DropDownList;
                    RadioButtonList radio = row.FindControl("radioNonAgriDisputedlands") as RadioButtonList;

                    dr["SurveyNo"] = txtsurvenum.Text;
                    dr["ExtentLandOwnedINSqYards"] = Convert.ToDecimal(extendofland.Text);
                    dr["ExtentUnderAcquisitionINSqYards"] = Convert.ToDecimal(extendunderAcq.Text);
                    dr["1B_PattaRegistrationDocumentNo"] = pattaNum.Text;
                    dr["DisputedLandsIfAny"] = Convert.ToChar(radio.SelectedValue.ToString());
                    dr["DisputeType"] = ddlDisputed.SelectedValue.ToString();
                    dr["DisputeRemarks"] = remarks.Text;
                    formv.Form_V_Non_AgricultureLandDetails_Type.Rows.Add(dr);

                    //nonAgc.SurveyNo = txtsurvenum.Text;
                    //nonAgc.ExtentLandOwnedINSqYards = extendofland.Text;
                    //nonAgc.ExtentUnderAcquisitionINSqYards = extendunderAcq.Text;
                    //nonAgc.B_PattaRegistrationDocumentNo = pattaNum.Text;
                    //nonAgc.DisputedLandsIfAny = radio.SelectedValue.ToString();
                    //nonAgc.DisputeType = ddlDisputed.SelectedValue.ToString();
                    //nonAgc.DisputeRemarks = remarks.Text;
                    //formv.NonAgricultureDetails.Add(nonAgc);
                }
                nonagricount++;
            }
            FormVBAL fbal = new FormVBAL();
            int res = fbal.InsertFormVBAL(formv);
            if (res == 1)
            {
                ClareControl();
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Details Saved Successfully','success');", true);

            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error','Details Not Saved','error');", true);

            }
        }
        public void ClareControl()
        {
            txtDateOfConsent.Text = "";
            ddlNoofOwners.SelectedValue = "00";
            txtAadhaarNo.Text = "";
            txtNameofTheLandOwner.Text = "";
            txtMobileNumber.Text = "";
            txtNameoftheSpouse.Text = "";
            txtNameofFatherMother.Text = "";
            ddlDistrict.SelectedValue = "00";
            ddlMandal.SelectedValue = "00";
            ddlGramPanchayat.SelectedValue = "00";
            ddlVillage.SelectedValue = "00";
            txtDoorPlotNo.Text = "";
            txtPinCode.Text = "";
            radioAgree.Items.Clear();
            ckFinal.Checked = false;
            CheckBox1.Checked = false;
            ViewState["tempFamilyTable"] = null;
            ViewState["tempAgriculture"] = null;
            ViewState["tempNonAgriculture"] = null;
            DataTable dtfamily = (DataTable)ViewState["tempFamilyTable"];
            DataTable dtagri = (DataTable)ViewState["tempAgriculture"];
            DataTable dtnonagri = (DataTable)ViewState["tempNonAgriculture"];

            GridTempOtherfamilymembers.DataSource = dtfamily;
            GridTempOtherfamilymembers.DataBind();
            GridAgricultureLand.DataSource = dtagri;
            GridAgricultureLand.DataBind();
            GridNonAgricultureLand.DataSource = dtnonagri;
            GridNonAgricultureLand.DataBind();
            SetIntialRowforFamilyDetails();
            SetIntialRowforAgriculture();
            SetIntialRowforNonAgriculture();
        }
        public string SaveFile(FileUpload filetobeUpload, string UserId)
        {
            string fileDbPath = string.Empty;
            string serverpath = Server.MapPath("~/Resources/FormV/" + UserId.Trim() + "");
            HttpPostedFile _files1 = filetobeUpload.PostedFile;
            if (!Directory.Exists(serverpath))
            {
                Directory.CreateDirectory(serverpath);
                fileDbPath = serverpath + "/" + _files1.FileName.ToString();
                filetobeUpload.SaveAs(fileDbPath);
            }
            else
            {
                fileDbPath = serverpath + "/" + _files1.FileName.ToString();
                filetobeUpload.SaveAs(fileDbPath);
            }
            return fileDbPath;
        }
        //public string savefile(string filetype, FileUpload file)
        //{
        //    string pathsave = string.Empty;
        //    string path = ConfigurationManager.AppSettings["Appendix1Docs"] + "" + filetype + "\\";
        //    if (!Directory.Exists(path))
        //    {
        //        Directory.CreateDirectory(path);
        //    }

        //    string fileName = string.Empty;
        //    if (file.FileName != "")
        //    {
        //        fileName = Path.GetFileName(file.FileName);
        //        String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


        //        pathsave = path + "\\" + ret;
        //        file.SaveAs(pathsave);
        //    }

        //    return pathsave;

        //}
    }

}