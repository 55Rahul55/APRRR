<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="PdfTokenValidation.aspx.cs" Inherits="APRR.Views.PdfTokenValidation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="CustomJS/jquery-3.4.1.js"></script>
    <%--  <script src="CustomJS/EsignRR.js"></script>--%>
    <%-- <script src="CustomJS/TokenValidation.js"></script>--%>
    <script src="CustomJS/PdfTokenValidation.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/1.0.272/jspdf.debug.js"></script>
    <style>
        .modal-dialog {
            max-width: 1000px;
            margin: 1.75rem auto;
            padding-top: 4px !important;
        }

        .inner-popup {
            width: 50%;
            margin: 0 auto;
            background-color: #dcdcdc;
            margin-top: 25px;
        }
    </style>
    <script type="text/javascript">
        // Disable right-click
        document.addEventListener('contextmenu', (e) => e.preventDefault());

        function ctrlShiftKey(e, keyCode) {
            return e.ctrlKey && e.shiftKey && e.keyCode === keyCode.charCodeAt(0);
        }
        document.onkeydown = (e) => {
            // Disable F12, Ctrl + Shift + I, Ctrl + Shift + J, Ctrl + U

            if (

              event.keyCode === 123 ||
              ctrlShiftKey(e, 'I') ||
              ctrlShiftKey(e, 'J') ||
              ctrlShiftKey(e, 'C') ||
              (e.ctrlKey && e.keyCode === 'U'.charCodeAt(0))

            )

                return false;
        };
    </script>

    <script>
        function PDFupload() {
            debugger;
            var fileUpload = $("#ContentPlaceHolder1_fileproject").get(0);
            var files = fileUpload.files;
            var test = new FormData();
            for (var i = 0; i < files.length; i++) {
                test.append(files[i].name, files[i]);
            }
            $.ajax({
                url: "HashPdfUpload.ashx",
                type: "POST",
                contentType: false,
                processData: false,
                data: test,
                // dataType: "json",
                success: function (result) {
                    downloadAsPDF();
                    //generatePDF();
                    alert('Pdf Uploaded');
                },
                error: function (err) {
                    alert(err.statusText);
                }

            });
        }

        function downloadAsPDF() {

            var base64String = document.getElementById("ContentPlaceHolder1_hdnsignedData").value;
            if (base64String.startsWith("JVB")) {
                base64String = "data:application/pdf;base64," + base64String;
                downloadFileObject(base64String);
            } else if (base64String.startsWith("data:application/pdf;base64")) {
                downloadFileObject(base64String);
            } else {
                alert("Not a valid Base64 PDF string. Please check");
            }

        }

        function downloadFileObject(base64String) {
            var today = new Date();
            var date = today.getFullYear() + '-' + (today.getMonth() + 1) + '-' + today.getDate();
            var time = today.getHours() + ":" + today.getMinutes() + ":" + today.getSeconds();
            var dateTime = date + ' ' + time;
            var CreatedBy = document.getElementById("ContentPlaceHolder1_hfuserid").value;
            console.log(dateTime)
            const linkSource = base64String;
            const downloadLink = document.createElement("a");

            const fileName = CreatedBy + '' + dateTime + '.pdf';
            downloadLink.href = linkSource;
            downloadLink.download = fileName;
            downloadLink.click();
        }
        function generatePDF() {
            debugger;
            var pdf = new jsPDF({
                orientation: 'p',
                unit: 'mm',
                format: 'a5',
                putOnlyUsedFonts: true
            });
            var data1 = document.getElementById("ContentPlaceHolder1_hdnsignedData").value;
            // var dataDecr = atob(data1);
            var file = "data:application/pdf;base64," + data1;
            // const file = data1.atob(base64)
            var today = new Date();
            var date = today.getFullYear() + '-' + (today.getMonth() + 1) + '-' + today.getDate();
            var time = today.getHours() + ":" + today.getMinutes() + ":" + today.getSeconds();
            var dateTime = date + ' ' + time;
            var CreatedBy = document.getElementById("ContentPlaceHolder1_hfuserid").value;
            console.log(dateTime)
            pdf.text(file, 200, 200);
            pdf.save(CreatedBy + '' + dateTime + '.pdf');
            //Message('Success!', 'pdf Saved Successfully', 'success');
            return false;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div>
        <div class="modal fade" id="TokenLoomPopUp" tabindex="-1" role="dialog" aria-labelledby="memberModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5>Token Validation</h5>
                        <button type="button" class="btn btn-danger" data-bs-dismiss="modal" aria-label="Close" id="popup3">
                            <span aria-hidden="true">X</span>
                        </button>
                    </div>
                    <div class="modal-body  ">
                        <!-- Inner Modal start-->
                        <button type="button" class="btn btn-info btn-lg" data-toggle="modal" data-target="#esignModal" style="display: none" id="btnErrorPopup"></button>
                        <div id="esignModal" class="modal fade modal-error" role="dialog">
                            <div class="modal-dialog">

                                <!-- Modal content-->
                                <div class="modal-content inner-popup">
                                    <div class="modal-header" id="errorHeader">
                                        <h5 class="modal-title" id="errorTitle"><i class="fas fa-exclamation-triangle"></i>Error</h5>
                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close" id="closeError" onclick='return getSetFocus();setGetFocus();'>
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <div class="modal-body">
                                        <div class="row">
                                            <div class="col-sm-1">
                                            </div>
                                            <div class="col-sm-10">
                                                <span id="errorMessage"></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>

                        <!-- Inner Modal End-->
                        <div class="form-group" style="display: none">
                            <label for="ddlTokens">Tokens</label>
                            <div class="input-group mb-3">
                                <select class="form-control" id="ddlTokens">
                                    <option>Select Device</option>
                                </select>
                                <%--<div class="input-group-append">
                    <button class="btn btn-outline-secondary" type="button" runat="server" id="Button2" onclick="callListCHProvider();">Refresh</button>
                </div>--%>
                            </div>
                        </div>
                        <asp:HiddenField ID="hfSignEnable" runat="server" />
                        <asp:HiddenField ID="hdntokentype" runat="server" />
                        <asp:HiddenField ID="hdnKeyID" runat="server" />
                        <asp:HiddenField ID="hdnbtntype" runat="server" />
                        <asp:HiddenField ID="hfuserid" runat="server" />
                        <input type="hidden" id="hdntokenstatus" />
                        <label id="lblTokenID" style="display: none"></label>
                        <asp:HiddenField ID="hdntokenID" runat="server" />
                        <div class="form-group">
                            <label for="tokenPassword">Password</label>
                            <input type="password" class="form-control" id="tokenPassword" placeholder="Password">
                        </div>
                        <div class="form-group">
                            <label class="formlabel">Upload Document<span style="color: red">*</span> :</label>
                            <asp:FileUpload ID="fileproject" CssClass="form-control" runat="server" />
                        </div>
                        <div id="dataSigningContainer" style="display: none;">
                            <div class="form-group">
                                <label for="dataToSign">Remarks of Officer</label>
                                <textarea class="form-control" id="dataToSign" placeholder="Remarks of Officer"></textarea>
                            </div>

                        </div>


                        <div class="form-group">

                            <input id="btnsignmodel" type="button" class="form-control btn btn-primary" style="background: #007bff !important; color: #fff !important;"
                                onclick="callSign();" value="Sign" />
                            <%--<a onclick="closemodel()" class="btn btn-default">Close</a>--%>
                            <%--<asp:Button ID="btnSign" CssClass="btn btn-primary" style=" background:#007bff !important;
         color:#fff !important;" runat="server" OnClientClick="return callSign();" OnClick="btnSign_Click" Text="Sign" />--%>

                            <%--            <input type="button" class="form-control btn btn-primary" style=" background:#007bff !important;
         color:#fff !important;" onclick="callSign();" value="Sign" />--%>
                        </div>
                        <div class="form-group" id="sdContainer" style="display: none;">
                            <label for="signedData">Signed Data</label>
                            <textarea class="form-control" id="signedData"></textarea>
                            <asp:HiddenField ID="hdnUserData" runat="server" />
                            <button class="form-control btn-dark" onclick="copyFunction('#signedData');">Copy Signed Data</button>
                        </div>
                        <div class="form-group" id="sdPdfContainer" style="display: none;">
                            <label for="signedData">Signed Data</label>
                            <asp:HiddenField ID="hdnsignedData" runat="server" />
                        </div>

                    </div>

                </div>
            </div>
        </div>
    </div>

    <br />
    <asp:Button ID="btnSave" CssClass="btn btn-primary ms-5 mt-5 " runat="server" OnClientClick="return openTokenModal();" Text="Save" />
    <br />
    <div class="form-group">
        <label class="formlabel">Upload Document<span style="color: red">*</span> :</label>
        <asp:FileUpload ID="FileUpload2" CssClass="form-control" runat="server" />
    </div>
    <asp:Button ID="Button1" CssClass="btn btn-primary ms-5 mt-5 " runat="server" OnClientClick="return PDFupload();" Text="test Save" />
    <script type='text/javascript'>
        function openTokenModal() {
            $('[id*=TokenLoomPopUp]').modal('show');
            callListCHProvider();
            document.getElementById("ContentPlaceHolder1_hdnsignedData").value = '';
            return false;
        }
        //$(document).ready(function () {
        //    callListCHProvider();

        //});

    </script>
</asp:Content>
