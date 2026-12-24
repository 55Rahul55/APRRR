<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="testform.aspx.cs" Inherits="APRR.Views.testform" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <%--<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/css/bootstrap.min.css"
        rel="stylesheet" type="text/css" />--%>
   
    <script src="../assets/bootstrap/jquery.min.js"></script>
   <%-- <script src="../assets/bootstrap/jquery.min.js"></script>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/css/bootstrap.min.css"
        rel="stylesheet" type="text/css" />
     <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/js/bootstrap.min.js"></script>
    

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-multiselect/0.9.13/css/bootstrap-multiselect.css" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-multiselect/0.9.13/js/bootstrap-multiselect.js"></script>--%>
   <%-- <script type="text/javascript">
        $(function () {
            $('[id*=lstFruits]').multiselect({
                includeSelectAllOption: true
            });
        });
    </script>--%>
     <script src="http://ajax.googleapis.com/ajax/libs/jquery/1.9.0/jquery.min.js"></script>
    <%--<script src="../assets/multiselect/jquery.sumoselect.min.js"></script>
    <link href="../assets/multiselect/sumoselect.css" rel="stylesheet" />--%>
    <script src="../assets/multiselect/jquery.sumoselect.js"></script>
    <link href="../assets/multiselect/sumoselect.min.css" rel="stylesheet" />
    <script type="text/javascript">
        //$(document).ready(function () {
           
        //    $('.Slect').SumoSelect();
        //});
    </script>

    <script type="text/javascript">
            function showCardValue() {
                document.getElementById("cardNo").value = document.getElementById("cardNoSafe").value;
            }

            function hideCardValue(val) {
                document.getElementById("cardNoSafe").value = val;
                var len = val.length;
                if (len > 1) {
                    const regex = /\d(?=\d{6})/g;
                    const substr = "x";
                    document.getElementById("cardNo").value = val.replace(regex, substr);
                    var cardNo = document.getElementById('cardNo').value;
                    var cardNoSafe = document.getElementById('cardNoSafe').value;
                    $('#dvCCN').html(cardNo);
                    $('#dvRe').html(cardNoSafe);

                    console.log(cardNo);
                    console.log(cardNoSafe);
                }
            }

            function AadhaarMask(textvalue)
            {
                debugger;
                var AadharNo = document.getElementById("txtAadhaarNo").value;

                var lblNo = document.getElementById("lblOriginalNo");
                var IntNo = "";
                if (AadharNo != "" && AadharNo.length<=12)
                {
                    var Nolength = document.getElementById("txtAadhaarNo").length;

                    //if (parseInt(Nolength)<=12)
                    //{
                        var str = AadharNo;
                        
                        for (i = 0; i < str.length;i++)
                        {
                            if(str.charAt(i)!='X')
                            {
                                IntNo = str.charAt(i);
                            }
                        }

                    //}

                        var strlbl = lblNo.innerHTML;
                        if (strlbl.length <= 11)
                        {
                            lblNo.innerHTML = lblNo.innerHTML + IntNo;
                        }
                        

                        if (str.length <= 8)
                        {
                            document.getElementById("txtAadhaarNo").value = AadharNo.replace('0', 'X').replace('1', 'X').replace('2', 'X').replace('3', 'X').replace('4', 'X').replace('5', 'X').replace('6', 'X').replace('7', 'X').replace('8', 'X').replace('9', 'X')
                        }

                    
                }
            }



        </script>


   
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div>
    Aadhar Number : <input name="AccountNo" id="cardNo" placeholder="Card Number" title="Card Number" class="form-control"
        onfocus="showCardValue()" onblur="hideCardValue(this.value)" maxlength="12" autocomplete="off"
        type="text" />
    <input name="cardNoSafe" id="cardNoSafe" value="" style="display:none;"><br /><br />
    With Mask :  <div id="dvCCN"></div><br />
    Without Mask : <div id="dvRe"></div>
</div>
        <asp:UpdatePanel ID="up1" runat="server">
            <ContentTemplate>

           
        <div class="form" style="width: 60%; margin: 0 auto;">
                                <div class="d-flex align-items-center" style="column-gap: 20px;">
                                    <label class="col-md-3 fw-bold">Enter Aadhar Number</label>
                                    <%--<input type="text" placeholder="XXXXXXXXXXX" class="form-control" />
                                    <input type="submit" class="btn btn-primary col-md-2" value="Search" style="height: 45px;" /> onKeyPress="AadhaarMask(this);"--%>

                                    <asp:TextBox ID="txtAadhaarNo" MaxLength="12" runat="server"   onKeyUp="AadhaarMask(this);"  ></asp:TextBox>

                                    <asp:Label ID="lblOriginalNo" runat="server"></asp:Label>

                                    <asp:Button ID="btnSearch" runat="server" Text="Search" />

                                </div>
                            </div>
         </ContentTemplate>
        </asp:UpdatePanel>


        <h4> Personal Details </h4>
        <div class="row">
            
            <div class="col-md-3">
                <span>
                    <b>Name : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPName" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>District : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPDist" runat="server"></asp:Label>
            </div>

            <div class="col-md-3">
                <span>
                    <b>Father Name : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPFatherName" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Mandal : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPMandal" runat="server"></asp:Label>
            </div>

            <div class="col-md-3">
                <span>
                    <b>Habitation : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPHabitation" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Cast : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPCast" runat="server"></asp:Label>
            </div>

            <div class="col-md-3">
                <span>
                    <b>Gender : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPGender" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Phone : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPPhone" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Aadhaar Number : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPAadhaarNo" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Account Number : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPAccountNo" runat="server"></asp:Label>
            </div>

            <div class="col-md-3">
                <span>
                    <b>Name of the Bank : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPBank" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Name of the Branch : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblPBranch" runat="server"></asp:Label>
            </div>



        </div>



        <h4> LA Details </h4>
        <div class="row">
            
            <div class="col-md-4">
                <span>
                    <b>Name of the Project : </b>
                </span>
            </div>

            <div class="col-md-8">
                <asp:Label ID="lblLAProjectName" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>District : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLADist" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Sy.No : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLASyNo" runat="server"></asp:Label>
            </div>

            <div class="col-md-3">
                <span>
                    <b>Mandal : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAMandal" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Extent under LA : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAExtentunderLA" runat="server"></asp:Label>
            </div>

            <div class="col-md-3">
                <span>
                    <b>Village : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAVillage" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Extent under PN : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAExtentunderPN" runat="server"></asp:Label>
            </div>

            <div class="col-md-3">
                <span>
                    <b>Extent under DD : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAExtentunderDD" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Extent under Award : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAExtentunderAward" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Payment Status : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAPaymentStatus" runat="server"></asp:Label>
            </div>
            <div class="col-md-3">
                <span>
                    <b>Amount : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAAmount" runat="server"></asp:Label>
            </div>

            <div class="col-md-3">
                <span>
                    <b>Payment Date : </b>
                </span>
            </div>
            <div class="col-md-3">
                <asp:Label ID="lblLAPaymentDate" runat="server"></asp:Label>
            </div>
            


        </div>



        <h4> R & R Entitlement </h4>
        <div class="row">
            <div class="col-md-4">
                <span>
                    <b>Name of the Project : </b>
                </span>
            </div>

            <div class="col-md-8">
                <asp:Label ID="lblRRProjectName" runat="server"></asp:Label>
            </div>

            <div class="col-md-12">

                <div class="col-md-6">
                    <h5> R & R Package </h5>
                    <div class="col-md-6">
                        <span>
                            <b>One time assistance allowence : </b>
                        </span>
                    </div>
                    <div class="col-md-6">
                        <asp:Label ID="lblRROneTimeassistance" runat="server"></asp:Label>
                    </div>

                    <div class="col-md-6">
                        <span>
                            <b>Transportation allowence : </b>
                        </span>
                    </div>
                    <div class="col-md-6">
                        <asp:Label ID="lblRRTransportation" runat="server"></asp:Label>
                    </div>
                    <div class="col-md-6">
                        <span>
                            <b>Cattle shed & petty shops : </b>
                        </span>
                    </div>
                    <div class="col-md-6">
                        <asp:Label ID="lblRRCattle" runat="server"></asp:Label>
                    </div>
                    <div class="col-md-6">
                        <span>
                            <b>One-Time amount to artisans & small Traders : </b>
                        </span>
                    </div>
                    <div class="col-md-6">
                        <asp:Label ID="lblRROneTimeAmount" runat="server"></asp:Label>
                    </div>
                    <div class="col-md-6">
                        <span>
                            <b>One-Time resettlement allowence : </b>
                        </span>
                    </div>
                    <div class="col-md-6">
                        <asp:Label ID="lblRROnetimeResettlement" runat="server"></asp:Label>
                    </div>
                    <div class="col-md-6">
                        <span>
                            <b>Choice of Anninuty : </b>
                        </span>
                    </div>
                    <div class="col-md-6">
                        <asp:Label ID="lblRRChoice" runat="server"></asp:Label>
                    </div>
                    <div class="col-md-6">
                        <span>
                            <b>Special provisions provided for SCs/STs : </b>
                        </span>
                    </div>
                    <div class="col-md-6">
                        <asp:Label ID="lblRRSpecial" runat="server"></asp:Label>
                    </div>
                    <div class="col-md-6">
                        <span>
                            <b>Total R&R benefits to be sanctioned : </b>
                        </span>
                    </div>
                    <div class="col-md-6">
                        <asp:Label ID="lblRRTotal" runat="server"></asp:Label>
                    </div>

                </div>
                <div class="col-md-6">

                    <h5> House Allocation </h5>
                    <div class="col-md-3">
                        <span>
                            <b>Colony Name : </b>
                        </span>
                    </div>
                    <div class="col-md-3">
                        <asp:Label ID="lblRRColonyName" runat="server"></asp:Label>
                    </div>

                    <div class="col-md-3">
                        <span>
                            <b>Payment Date : </b>
                        </span>
                    </div>
                    <div class="col-md-3">
                        <asp:Label ID="Label2" runat="server"></asp:Label>
                    </div>
                </div>

            </div>

        </div>

    </form>

   
    
</body>



</html>
