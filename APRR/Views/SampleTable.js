var bindtasble = $('#tbltrack');

$remove = $('#remove');
selections = [];

$(function () {

    //  $(".select2").select2();


    //$("#divtbl").hide();
    var resultobj = {};

    resultobj.ColumnID = $("#ContentPlaceHolder1_hfUserid").val();
    GetTrack();




});
function GetTrack(resultobj) {


    var tablecolumnsarray =
       [
                       {
                           'data': null, 'className': 'text-center'
                       },
                       { 'data': 'UserID', 'className': 'text-center' },
                       { 'data': 'ColumnName', 'className': 'text-left' },
                       { 'data': 'Old_Value', 'className': 'text-left' },
                       { 'data': 'New_Value', 'className': 'text-left' },
                       { 'data': 'UpdatedDate', 'className': 'text-right' },
                       { 'data': 'SES_SurveyID', 'className': 'text-center' }


       ];

    GetupdatesTrack_fromDB(tablecolumnsarray, resultobj);
}

function GetupdatesTrack_fromDB(tablecolumnsarray, resultobj) {


    //var Result = Ajaxcall("SesHHDetailsView.aspx", "GetsesDataUpdatedTrack", "dailyobjjson", resultobj);
    var Result = Ajaxfunctioncall("SampleTable.aspx", "GetMVCurentDetails", "dailyobjjson", resultobj);


    if (Result.d != '' || Result.d != "") {
        var resnew = JSON.parse(Result.d);
        initializetableprivate(tracktable, tablecolumnsarray, resnew);
    }
    else {
        var resnew = "";
        initializetableprivate(tracktable, tablecolumnsarray, resnew);
    }


}

//new table binding operations
function initializetableprivate(tablename, columnsarray, Result) {
    var table;

    table = tablename.DataTable({
        responsive: true,
        autoWidth: true,
        bLengthChange: true,
        lengthMenu: [[10, 25, -1], [10, 25, "All"]],//
        bFilter: true,
        bSort: true,
        bInfo: false,
        data: Result,
        "oLanguage": {
            "sEmptyTable": "No Records Found!"
        },
        bPaginate: true,

        "fnRowCallback": function GenerateSN(nRow, aData, iDisplayIndex) { $("td:first", nRow).html(iDisplayIndex + 1) },

        columns: columnsarray,
        dom: 'lBfrtip',
        // "buttons": [

        // // $.extend(true, {}, {extend : 'excelHtml5'})
        //// {extend : 'excel'}
        //       'copyHtml5', 'csvHtml5', 'excelHtml5'
        // ],
        //        dom: "<'row'<'col-sm-12 col-md-10'f><'col-sm-12 col-md-2'B>>" +
        //"<'row'<'col-sm-12'tr>>" +
        //"<'row'<'col-sm-12 col-md-5'i><'col-sm-12 col-md-7'p>>",
        buttons: [{
            extend: 'collection',
            className: "btn-dark",
            text: 'Export',
            buttons:
            [{
                extend: "excel", className: "btn-dark"
            },
            {
                extend: "pdf", className: "btn-dark"
            },
             {
                 extend: "print", className: "btn-dark"
             },
            ],
        }],
        // order: [[0, 'asc'], [1, 'asc']],
        destroy: true

    });

    // $('#divbuttons').html(table.buttons().container());
}

