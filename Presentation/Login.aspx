<%@ Page Title="Sign In" Language="C#" MasterPageFile="~/Presentation/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="FEHMS_Code_Co_Falcon.Presentation.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

        <h1>Welcome Back</h1>
        <h3>Login to access your account</h3>

        <!-- Email Field -->
        <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail" Text="Email Address"></asp:Label><br />
        <asp:TextBox ID="txtEmail" runat="server" Placeholder="Email Address" />
        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
             ForeColor="Red" Text="*" ValidationGroup="LoginGroup"/>
        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
             ForeColor="Red" ErrorMessage="Enter Valid Email Address" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ValidationGroup="LoginGroup" /><br /><br />

        <!-- Password Field-->
        <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword" Text="Password"></asp:Label><br />
        <asp:TextBox ID="txtPassword" runat="server" Placeholder="Password" TextMode="Password" />
        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
              ForeColor="Red" Text="*" ValidationGroup="LoginGroup"/><br /><br />

        <!-- Forgot Password -->
        <asp:LinkButton ID="lnkForgotPassword" runat="server" Text="Forgot Password" CausesValidation="false" /> <br /><br />

        <!-- Login -->
        <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" ValidationGroup="LoginGroup" /><br /><br />

        <label>Or</label><br /><br />

        <!-- Create New Account -->
        <asp:Button ID="btnCreateNewAccount" runat="server" Text="Create New Account" CausesValidation="false" OnClick="btnCreateNewAccount_Click" /><br /><br />
        <label>Don't have an Account?</label> <asp:LinkButton ID="lnkRegister" runat="server" Text="Register Here" CausesValidation="false" OnClick="lnkRegister_Click" /> <br /><br /> <hr />

        <asp:Label ID="lblMessage" runat="server" Text="" />

</asp:Content>
