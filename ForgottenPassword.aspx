<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgottenPassword.aspx.cs" Inherits="Forgotten_Password.ForgottenPassword" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Forgotten Password</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div class="container">
                      <h5>Forgot Password?</h5>
                         <label>Please provide all the needed details</label>  <br />
                         
                              <asp:TextBox ID="txtEmail" runat="server" PlaceHolder="Enter email"></asp:TextBox> <br /> <br />
                              <asp:TextBox ID="txtNewPassword" runat="server" PlaceHolder="Enter New Password"></asp:TextBox> <br /> <br />
                              <asp:TextBox ID="txtConfirmPassword" runat="server" PlaceHolder="Enter Confirm Password"></asp:TextBox> <br /> <br />
                 

                              <asp:Button ID="btnCancel" runat="server" Text="Cancel" /> <br /><br />
                              <asp:Button ID="btnSendLink" runat="server" Text="Reset Passoword" OnClick="btnSendLink_Click" /> <br /><hr />
                                     
  
                            <label>Remember your password?</label><br />
                                  
                          <asp:LinkButton ID="lbLogin" runat="server" Text="Login" />
              </div>

        </div>
    </form>
</body>
</html>
