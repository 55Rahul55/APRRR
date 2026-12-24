<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ChatBotAddQuestions.aspx.cs"
     Inherits="APRR.Views.ChatBotAddQuestions" EnableEventValidation="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <%-- <link href="https://gitcdn.github.io/bootstrap-toggle/2.2.2/css/bootstrap-toggle.min.css" rel="stylesheet"/>--%>
     <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
<%--<script src="https://gitcdn.github.io/bootstrap-toggle/2.2.2/js/bootstrap-toggle.min.js"></script>--%>

   
  
    <script src="https://cdn.ckeditor.com/4.17.2/standard-all/ckeditor.js"></script>

    <style>
        .outerCon {
            overflow: hidden;
        }

            .outerCon iframe {
                width: inherit;
                height: inherit;
                overflow-x: hidden;
                overflow-y: scroll;
            }

                .outerCon iframe::-webkit-scrollbar {
                    display: none;
                }

        .icon {
            display: none;
        }
        /*.aspNetDisabled {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
        }*/

        /*#ContentPlaceHolder1_hlDocumentView {
            color: blue !important;
        }*/

        .aspNetDisabled {
            background: #829bb1 !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #829bb1 !important;
        }

        #ContentPlaceHolder1_txtremarks {
            height: 45px;
            box-shadow: 0px 0px 10px #918c8c;
        }

        #ContentPlaceHolder1_pnlform {
            width: 100% !important;
        }

        .registrationform {
            margin-top: 10px !important;
            padding: 20px;
        }

        #ContentPlaceHolder1_grd1 thead th {
            padding: 15px !important;
        }

        .hl {
            color: #fff !important;
            font-weight: bold !important;
            background: #ff7600;
            border-color: #ff7600;
            background-color: #ff7600 !important;
        }

        .justify-content-between.boxes a {
            width: 250px !important;
        }

        .normaltable {
            background-color: #2c587e !important;
            color: white !important;
            text-align: center !important;
        }

        #ContentPlaceHolder1_grdstatus tbody tr:first-child,
        #ContentPlaceHolder1_grdstatus tbody tr:first-child:hover th {
            background: #2c587e !important;
            color: #fff;
        }
        /*#ContentPlaceHolder1_grdstatus tbody tr:nth-child(even),
        #ContentPlaceHolder1_grdstatus tbody tr:nth-child(even):hover th {
            background: #f9f9f9 !important;
        }*/
        tbody tr:nth-child(even) {
            background: #f1f1f1 !important;
        }

        #ContentPlaceHolder1_ddlforwardto {
            float: left;
            width: 70%;
        }

        .btn-primary {
            background: #245076 !important;
            border-color: #245076 !important;
        }

        .btn-success {
            background: #309330 !important;
            border-color: #309330 !important;
        }

        #ContentPlaceHolder1_grdstatus a {
            color: blue !important;
            font-size: 20px;
        }

        .outerCon textarea {
            background: #cbffe7;
        }

            .outerCon textarea:focus {
                background: #cbffe7 !important;
            }

        #ContentPlaceHolder1_grdallquestions thead tr th {
            background: #2c587e !important;
            color: #fff;
        }

        #ContentPlaceHolder1_grdallquestions tbody tr th {
            background: #2c587e !important;
            color: #fff;
        }
    </style>
   
    <script>
        $(document).ready(function () {

            CKEDITOR.replace('ContentPlaceHolder1_txtAnswer', {
                uiColor: '#87cefa',
                allowedContent: true,
                extraPlugins: 'colorbutton,colordialog',
                removeButtons: 'Anchor,Image,Source,Link,Paste,PasteText,PasteFromWord'

            });

        });
    </script>
    <script>
        function val(e) {
            var txtQuestion = document.getElementById('<%= txtQuestion.ClientID %>').value;
            if (txtQuestion == "" || txtQuestion == null) {
                Message('Error', 'Please Enter Questions  ', 'error');
                document.getElementById('<%= txtQuestion.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var editor = CKEDITOR.instances['ContentPlaceHolder1_txtAnswer'];
            var editorcontent = editor.getData();
            // alert(editorcontent);
            if (editorcontent == '') {
                Message('Error', 'Please Enter Answer', 'error');
                return false;
            }
           <%-- var txtAnswer = document.getElementById('<%= txtAnswer.ClientID %>').value;
            if (txtAnswer == "" || txtAnswer == null) {
                Message('Error', 'Please Enter Answer', 'error');
                document.getElementById('<%= txtAnswer.ClientID %>').focus();
                e.preventDefault();
                return false;
            }--%>
        }
    </script>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 19px;
            padding: 0;
        }

        .close-button {
            background-color: transparent;
            float: right;
            color: #f1f1f1;
        }

        .chat-card {
            display: none;
            position: fixed;
            bottom: 71px;
            right: 20px;
            background-color: #e1e1e1;
            /*border: 1px solid #ddd;*/
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 420px;
            height: 357px;
            overflow-y: auto;
       box-shadow: rgba(0, 0, 0, 0.3) 0 19px 38px,
                    rgba(0, 0, 0, 0.22) 0 15px 12px;
       z-index:9999;
        }

        .card-header {
            background-color: #003f6f;
            color: white;
            font-weight: bold;
            font-size: 17.5px;
            /*margin-bottom: 10px;*/
            padding: 10px; /* Add padding for better appearance */
            border-top-left-radius: 8px;
            border-top-right-radius: 8px;
            min-height:42px !important;
        }

        .message-container {
            padding: 10px;
            overflow-x: auto;
            max-height: 273px;
        }

        .message.sender {
            display: flex;
            align-items: flex-end;
            justify-content: flex-end;
        }

            .message.sender .user-icon {
                width: 27px;
                height: 27px;
                background-color: #fff;
                color: white;
                border-radius: 50%;
                margin-right: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                border: 1px solid #003f6f;
            }

                .message.sender .user-icon img {
                    padding: 2px;
                }

        .message.receiver {
            display: flex;
            align-items: flex-start;
            justify-content: flex-start;
        }

            .message.receiver .bot-icon {
                width: 27px;
                height: 27px;
                background-color: #fff;
                color: white;
                border-radius: 50%;
                margin-right: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                border: 1px solid #245076;
            }

                .message.receiver .bot-icon img {
                    padding: 2px;
                }

        .message-content {
            background-color: #dcf8c6;
            background-color: #fff;
            color: #075e54;
            color: #000;
            border-radius: 8px;
            padding: 8px;
            margin-bottom: 8px;
            max-width: 70%;
            word-wrap: break-word;
        }
  .message-content.question{
            background:#003f6f;
             background:#43aaf9;
            color:#fff;
        }

        .input-field {
            width: calc(100% - 20px);
            padding: 8px;
            /*margin-bottom: 10px;*/
            box-sizing: border-box;
           
        }

        input {
            max-width: 376px;
        }

        .send-btn {
            background-color: #128c7e;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 4px;
            cursor: pointer;
            width: calc(100% - 20px);
            
        }

        .btn-icon {
            border-radius: 100%;
            background-color: DodgerBlue;
            border: none;
            color: white;
            padding: 12px 16px;
            font-size: 16px;
            cursor: pointer;
            position: fixed;
            bottom: 82px;
            right: 15px;
        }

            /*Darker background on mouse-over*/
            .btn-icon:hover {
                background-color: RoyalBlue;
            }

        div#spinner {
            display: none;
            width: 100px;
            height: 100px;
            position: fixed;
            top: 50%;
            left: 50%;
            background: url(spinner.gif) no-repeat center #fff;
            text-align: center;
            padding: 10px;
            font: normal 16px Tahoma, Geneva, sans-serif;
            border: 1px solid #666;
            margin-left: -50px;
            margin-top: -50px;
            z-index: 2;
            overflow: auto;
        }

        .question {
            cursor: pointer !important;
        }


        .date-container {
            margin-left: 64px;
        }

        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .card-header{
            position:relative;
        }
        .card-header i{
            position:absolute;
           left:10px;
           top:9px;
           font-size:25px;
           color:limegreen;
        }
        .card-header button{
            border:1px solid;
            border-radius:4px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section class="contact-box">
        <div class="container-fluid">
            <div class="card-style1">         
                <asp:HiddenField runat="server" ID="hdnidk" />
                <asp:HiddenField runat="server" ID="hdnact" />
                <div class="row">
                    <h5 class="formmainheading" style="text-align: center; font-size: large">ChatBOT Questions</h5>

                    <div class="col-sm-3">
                        <%-- <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                                </div>--%>
                    </div>
                </div>

                <asp:HiddenField ID="hdnUserID" runat="server" />


                <div class="row">

                    <div class="col-sm-6">
                        <label>Question<span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txtQuestion" runat="server" CssClass="form-control" TextMode="MultiLine" AutoComplete="off" placeholder="Enter Question"></asp:TextBox>
                        <label>Answer<span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txtAnswer" runat="server" CssClass="form-control" ValidateRequestMode="Disabled" MaxLength="5000" oninput="CountCharacters()" Rows="4" TextMode="MultiLine" AutoComplete="off" placeholder="Enter Answer"></asp:TextBox>
                        <span id="charCount"></span>
                    </div>
                    
                    <div class="col-sm-6">
                        <asp:GridView ID="grdallquestions" runat="server" ShowHeaderWhenEmpty="true" Width="100%"
                            AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable" OnRowDataBound="grdallquestions_RowDataBound"
                            HorizontalAlign="Center" Font-Bold="True" OnRowCommand="grdallquestions_RowCommand" OnPreRender="grdallquestions_PreRender">
                            <Columns>
                                <asp:TemplateField HeaderText="IDK" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Right">
                                    <ItemTemplate>
                                        <asp:Label ID="lblidk" runat="server" Text='<%# Eval("IDK") %>' />

                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Questions" HeaderStyle-Width="200px">
                                    <ItemTemplate>
                                        <asp:Label ID="lblbotque" runat="server" Text='<%# Eval("Chatbot_Question") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Created Date" HeaderStyle-Width="200px">
                                    <ItemTemplate>
                                        <asp:Label ID="lbldate" runat="server" Text='<%# Eval("CreatedDate","{0:dd/MM/yyyy}") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Is Active" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <asp:Label ID="lblactive" runat="server" Text='<%# Eval("IS_Active") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Action" HeaderStyle-Width="200px">
                                    <ItemTemplate>
                                          <asp:Button ID="btntoggle" runat="server"  CommandArgument='<%# Eval("IDK") %>' CommandName="Submit" Text="Disabled" CssClass="btn btn-danger"/>
                                         <%--<input type="checkbox" runat="server" id="toggleSwitch" data-toggle="toggle" data-onstyle="success" data-offstyle="danger" />--%>
                                      <%--  <asp:Label runat="server" ID="lblidkval" CommandArgument='<%# Eval("IDK") %>' CommandName="Submit" >
                                            
                                        </asp:Label>  CssClass="button-toggle"  --%> 
                                       <%--<asp:Button runat="server" CssClass="btn btn-lg btn-toggle" data-toggle="toggle" />CssClass="button-toggle"--%>
                                       <%-- <div class="material-switch">
                                            <asp:CheckBox ID="toggleSwitch" runat="server"  />
                                            <label for='<%#"toggleSwitch_"+Container.DataItemIndex %>' onclick="toggleswitchclick(this)"></label>
                                        </div>--%>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
           
                <div class="row">
                    <div class="col-sm-5"></div>
                    <div class="col-sm-1">
                        <br />
                        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-success"
                            OnClientClick="return val(event)" OnClick="btnSave_Click" />
                    </div>
                </div>
                <br />
                <br />
        
            </div>

        </div>
    </section>


 <%--   <button class="btn-icon" onclick="showChatCard(event)"><span class="material-symbols-outlined">chat</span></button>--%>

    <%--<div class="chat-card" id="chatCard">
        <div>
            <div class="card-header " style="text-align:center;">
                <i class="fa fa-comments" aria-hidden="true"></i>
                <button class="close-button" onclick="closeCard()">X</button>
             
                R&R Chat BOT
              
            </div>
        </div>
        <div class="message-container" id="messageContainer">
            <div class="message receiver">
                <div class="bot-icon">
                    <img src="../assets/images/favicon.png" height="30" width="30" />
                </div>
                <div class="message-content">Welcome to AP R&R.</div>
            </div>
            <div class="message receiver" id="defaultMessage">
                <div class="bot-icon">
                    <img src="../assets/images/favicon.png" height="30" width="30" />
                </div>
                <div class="message-content">May i help you? May i help you?</div>
            </div>
            <div id="Questions">
                <asp:Repeater ID="btnrepeater" runat="server">
                    <ItemTemplate>
                        <div class="message receiver" style="justify-content:right !important">
                            <div class="message-content question" data-question="<%# Eval("Chatbot_Question") %>" onclick="sendMessage(event,'<%# Eval("Chatbot_Question") %>')"><%# Eval("Chatbot_Question") %></div>
                        </div>
                       
                    </ItemTemplate>
                </asp:Repeater>
                
                <div id="loading-message" style="display: none;">
                    Loading...
                </div>

            </div>
        </div>

        <div class="d-flex">
        
            <input type="text" onkeyup="inputKeyUp(event)" class="input-field" autocomplete="off" placeholder="Type your message..." id="messageInput" />

            <asp:Button ID="Button1" class="send-btn material-symbols-outlined" Text="SEND" Style="width: 80px;" runat="server" OnClientClick="sendMessage(event,'')"></asp:Button>
        </div>

    </div>--%>
    


   <%-- <script>
        function inputKeyUp(e) {
            e.which = e.which || e.keyCode;
            if (e.which == 13) {
                sendMessage('');
            }
        }
        var maxlength = 5000;
        function CountCharacters() {
            var txtAnswer = document.getElementById('<%= txtAnswer.ClientID %>').value;
            var charcount = document.getElementById('charCount');
            var textlen = maxlength - txtAnswer.length;
            if (txtAnswer.length > 4999) {
                Message('Error', 'Maximum length exceeded', 'error');
                return false;
            }
            charcount.style.color = 'red';
            $('#charCount').text(textlen + ' Characters Remaining');
        }
        function showChatCard(event) {
            event.preventDefault();
            var dateAndTimeNow = formatDate(new Date());
            console.log(dateAndTimeNow);
            var userMessageElement = document.createElement('div');
            userMessageElement.className = 'date-container';
            userMessageElement.innerHTML = '<div class="date-container">' + dateAndTimeNow + '</div>';
            messageContainer.appendChild(userMessageElement);

            var chatCard = document.getElementById('chatCard');
            chatCard.style.display = 'block';

        }
        function closeCard() {
            var chatCard = document.getElementById('chatCard');
            chatCard.style.display = 'none';
        }

        function formatDate(date) {
            var options = {
                month: 'short',
                day: 'numeric',
                hour: 'numeric',
                minute: 'numeric',
                hour12: true
            };

            return date.toLocaleString('en-US', options);
        }

        const days = {
            Startingtext: 0,
            userInformation: 1,
            convertion: 2,
            End: 3
        };

        console.log(days);

        function SendQuestion(event, text) {
            debugger;
            event.preventDefault();
            alert(text);
        }
        var questionArray = [];
        function sendMessage(event, quetext) {
            debugger;
            event.preventDefault();
            var inputField = document.getElementById('messageInput');
            var inputMessage;
            if (quetext == '') {
                inputMessage = inputField.value.trim();
            }
            else {
                inputMessage = quetext;
            }
            var userMessageElement = document.createElement('div');
            userMessageElement.className = 'message sender';
            userMessageElement.innerHTML = '<div class="message-content">' + inputMessage + '</div>'
                + '<div class="user-icon"> <img src="../assets/images/favicon.png" height="30" width="30" /></div>';
            messageContainer.appendChild(userMessageElement);


            var messageElement = document.createElement('div');
            messageElement.className = 'message receiver';
            messageElement.innerHTML = '<div class="bot-icon"> <img src="../assets/images/favicon.png" height="30" width="30"/></div>' +
                '<div class="message-content">' + "Typing...." + '</div>';
            messageContainer.appendChild(messageElement);

            setTimeout(
                function () {

                    // Clear the input field
                    inputField.value = '';

                    // Scroll to the bottom of the chat
                    messageContainer.scrollTop = messageContainer.scrollHeight;
                    let replayMessage = returnMessage(inputMessage, function (botResponse) {
                        var messageElement1 = document.createElement('div');
                        console.log("messageElement", messageElement)
                        messageElement1.className = 'message receiver';
                        messageElement1.innerHTML = '<div class="bot-icon"> <img src="../assets/images/favicon.png" height="30" width="30"/></div>' +
                            '<div class="message-content">' + botResponse + '</div>';
                        messageContainer.replaceChild(messageElement1, messageElement);
                        var buttonelement = document.createElement('div');
                        buttonelement.className = 'message sender';
                        buttonelement.innerHTML = '<div class="message-content question" onclick="backtoMenu()">' + "Back to Menu" + '</div>';
                        messageContainer.appendChild(buttonelement);

                    });

                    return false;
                }, 2000);
            return false;
        };

        function backtoMenu() {
            debugger;
            var questionContent = $('#Questions')[0].innerHTML;
            var messageElement1 = document.createElement('div');
            console.log("messageElement", messageElement1)
            messageElement1.innerHTML = questionContent;
            messageContainer.appendChild(messageElement1);

        }


        setTimeout(function () {
            // Simulated response from the bot
            //var botResponse = 'Bot: Thanks for your message!';

            // Hide loading message
            $('#loading-message').hide();

            // Display bot response
            $('#chatCard').append('<div>' + "" + '</div>');

            // Clear user input
            $('#messageInput').val('');
        }, 2000);

        function returnMessage(message, callback) {
            var result = message;
            $.ajax({
                type: "POST",
                url: "ChatBotAddQuestions.aspx/Get_Chatbot_Question_Request",
                data: JSON.stringify({ message: message }),
                contentType: "application/json;charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var responseParse = JSON.parse(response.d);
                    var botResponse = responseParse.ItemArray[0];
                    callback(botResponse);
                },
                error: function (error) {
                    console.log(error);
                }
            });
            return false;

        }
    </script>--%>
</asp:Content>
