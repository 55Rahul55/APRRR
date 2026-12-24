
$(function () {

    //var resultobj = {};
    GetAPRRDistricts('ddlProject');


    //$("#ddlDistrict").change(function () {
    //    var ddlDistrict = $("#ddlDistrict");
    //    //$("#ddlProject").empty();
    //    //$("<option value='0' selected>--ALL--</option>").appendTo("#ddlProject");
    //    //$("#ddlDistrict").empty();
    //    //$("<option value='0' selected>--ALL--</option>").appendTo("#ddlDistrict");
    //    //$('#ddlProject option[value="-1"]').attr('selected', 'selected');
    //    GetProjectsWise('ddlProject', ddlDistrict.val());

    //});




});



function GetAPRRDistricts(Dept_ctrl) {//fun start
    var Result = Ajaxfunctioncall_WithOutParams("CRRDashboard2.aspx", "Get_Projects");


    var yourValue = '0'; // 'Default';
    $("#" + Dept_ctrl).empty();
    //$("<option value='-1' selected>Choose</option>").appendTo("#" + Dept_ctrl);
    $("<option value='0'>--ALL--</option>").appendTo("#" + Dept_ctrl);
    if (Result != '[]') {
        //alert("length=" + Result.d.length + Result.d.ItemType_Name);

        var roomdata = JSON.parse(Result.d);

        $.each(roomdata, function (key, value) {
            // debugger;
            $("#" + Dept_ctrl).append($("<option></option>").val(value.ProjectID).html(value.Project_Name));
            //DistID	DistName
        });
        $('#' + Dept_ctrl + ' option[value="' + yourValue + '"]').attr('selected', 'selected');
        //        $("<option value='999' selected>Others</option>").appendTo("#ddlcurttype");
        //   $("#" + Dept_ctrl).select2("val", yourValue);
    }
    else {
        $('#' + Dept_ctrl + ' option[value="' + yourValue + '"]').attr('selected', 'selected');


    }

} //fun end


