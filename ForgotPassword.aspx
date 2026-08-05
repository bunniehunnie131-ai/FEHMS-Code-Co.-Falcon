<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="FEMHS_Code_Co_Falcon.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
     

   

  
                <asp:TextBox ID="txtEmail" runat="server" PlaceHolder="Enter email"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rvEmail" runat="server" ErrorMessage="Email is requred to reset your password" ControlToValidate="txtEmail" EnableTheming="False" Font-Size="X-Large" ForeColor="#CC0000">*</asp:RequiredFieldValidator>
   
            <br />
            <br />
                <asp:Button ID="btnSendLink" runat="server" Text="Send reset link" />
            <br />
    
        <label>Remember your password?</label>
        <br />
        <asp:HyperLink ID="hlLogin" runat="server">Log in</asp:HyperLink>
    
</asp:Content>
