<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="HabitationWiseReport.aspx.cs" Inherits="APRR.Views.SesV2.HabitationWiseReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .formmainheading1 {
            background: #074a86;
            color: #fff;
            padding: 5px;
            text-align: center;
        }
          
      .dt-buttons{
           float:right;
            margin-left:500px;
      }
  
    </style>
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server"><br /><br /><br />
    <section class="hwrreport" style="">
        <div class="container">
            <div class="card-style1" runat="server" id="divMain">
                
                <div class="formmainheading1">                  
                    <h5 style="text-align: center; color: white">17 Habitations SES Survey Status - Received
                        in web portal as on  <br /><asp:Label ID="datelbl" runat="server" Text="Label"></asp:Label>
                    </h5>
                </div>
                <br />
               <%-- <div style="margin-left:1150px;width:50px;">
                 <asp:Button ID="btnexport" runat="server" Text="Excel" OnClick="btnexport_Click" CssClass="btn btn-success"/>
                    </div>--%>
                <br />
                
            <div class="row" runat="server" id="divFamilyDetails" style="overflow: scroll;">               
                    <asp:GridView ID="grdhabitationreport" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                        AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable" 
                        HorizontalAlign="Center" ShowFooter="true" OnPreRender="grdhabitationreport_PreRender" OnRowDataBound="grdhabitationreport_RowDataBound">                        
                        <Columns>
                            <asp:TemplateField HeaderText="HABITATION_NAME" ItemStyle-HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center"
                                ControlStyle-Font-Size="Small" HeaderStyle-Font-Size="Small" ItemStyle-Width="120">
                                <ItemTemplate>
                                    <asp:Label ID="lblhabitname" Text='<%# Eval("HABITATION_NAME")  %>' runat="server"></asp:Label>
                                </ItemTemplate>
                                <FooterTemplate>
                                    <asp:Label runat="server" Text="Total:"></asp:Label>
                                </FooterTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="No.of Families" ItemStyle-HorizontalAlign="left" HeaderStyle-HorizontalAlign="Center"
                                ItemStyle-Width="120">
                                <ItemTemplate>
                                    <asp:Label runat="server" ID="lblfamilycnt" Text='<%# Eval("Total_HHSID") %>' ItemStyle-Width="120"></asp:Label>
                                </ItemTemplate>
                                <FooterTemplate>
                                    <asp:Label runat="server" ID="lblfamilycnttotal"></asp:Label>
                                </FooterTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total No.of Family Members" ItemStyle-HorizontalAlign="left" HeaderStyle-HorizontalAlign="Center"
                                ItemStyle-Width="120">
                                <ItemTemplate>
                                    <asp:Label runat="server" ID="lblfamilymemcnt" Text='<%# Eval("Total_Family_Members") %>' ItemStyle-Width="120"></asp:Label>

                                </ItemTemplate>
                                <FooterTemplate>
                                    <asp:Label runat="server" ID="lblfamilymemcnttotal" ></asp:Label>
                                </FooterTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="No.of Families HHS Completed" ItemStyle-HorizontalAlign="left" HeaderStyle-HorizontalAlign="Center"
                                ItemStyle-Width="120">
                                <ItemTemplate>
                                    <asp:Label runat="server" ID="lblfamilycnthhscomp" Text='<%# Eval("All_Family_Members_Completed_HHSID_Cnt") %>' ItemStyle-Width="120"></asp:Label>

                                </ItemTemplate>
                                <FooterTemplate>

                                    <asp:Label runat="server" ID="lblfamilycnthhscomptotal"></asp:Label>
                                </FooterTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="No.of Family Members HHS Completed " ItemStyle-HorizontalAlign="left" HeaderStyle-HorizontalAlign="Center"
                                ItemStyle-Width="120">
                                <ItemTemplate>
                                    <asp:Label runat="server" ID="lblfamilymemcnthhscomp" Text='<%# Eval("Ses_Survey_Completed_Members") %>' ItemStyle-Width="120"></asp:Label>

                                </ItemTemplate>
                                <FooterTemplate>
                                    <asp:Label runat="server" ID="lblfamilymemcnthhscomptotal"></asp:Label>
                                </FooterTemplate>
                            </asp:TemplateField>


                        </Columns>
                      <%--  <FooterStyle BackColor="White" ForeColor="#000066" HorizontalAlign="right" VerticalAlign="Middle" />--%>
                       
                        
                       <FooterStyle BackColor="#074a86" ForeColor="White" HorizontalAlign="right" VerticalAlign="Middle" />
                        <HeaderStyle BackColor="#074a86" Font-Bold="True" ForeColor="White" />
                        <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                        <RowStyle ForeColor="#000066" />
                        <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                        <SortedAscendingCellStyle BackColor="#F1F1F1" />
                        <SortedAscendingHeaderStyle BackColor="#007DBB" />
                        <SortedDescendingCellStyle BackColor="#CAC9C9" />
                        <SortedDescendingHeaderStyle BackColor="#00547E" />
                    </asp:GridView>
             
                </div>
            </div>
        </div>
               

    </section>
      <br /><br /><br /><br />
   
    <script type="text/javascript" src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>

    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script src="/APRR/Styles/Datatables/dataTables.buttons.min.js"></script>
    <script src="../../Styles/Datatables/jszip.min.js"></script>
    <style>
        .buttons{
            float:inherit;
        }
    </style>
     <script type="text/javascript">
         //$(document).ready(function () {
         //    var table = $('ContentPlaceHolder1_grdhabitationreport').DataTable;
         //    table.destroy();
         //    table= $("[id*=grdhabitationreport]").DataTable(
         //       {
         //           dom: 'Bfrtip',
         //           buttons: ['excel']
                    
         //       });
         //});
         //grdhabitationreport.UseAccessibleHeader = true;
                //grdhabitationreport.HeaderRow.TableSection = TableRowSection.TableHeader;--%>

         $(window).on('load', function () {

             table = $('#ContentPlaceHolder1_grdhabitationreport').DataTable();
             table.destroy();
           
             if (!$.fn.dataTable.isDataTable('#ContentPlaceHolder1_grdhabitationreport')) {
                 //debugger;
                 table = $('#ContentPlaceHolder1_grdhabitationreport').DataTable({
                     pageLength: 100,
                     autowidth:true,
                     dom: 'Blfrtip',
                     responsive: true,
                     buttons: [
                         {
                             extend: 'excel', footer: true},
                             {extend: 'csv', footer: true},
                             {extend: 'copy', footer: true
                         }
                     ]
                     
                     
                 })
             }

         });

    </script>
</asp:Content>

 