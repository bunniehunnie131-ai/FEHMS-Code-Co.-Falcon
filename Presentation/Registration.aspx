<%@ Page Title="" Language="C#" MasterPageFile="~/Presentation/Site1.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="FEHMS_Code_Co_Falcon.Presentation.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

        <h1>Create Your Account</h1>

        <h3>Join Forte Events</h3>

        <!-- Identity Number-->
        <asp:Label ID="lblIDNumber" runat="server" AssociatedControlID="txtIDNumber" Text="Identity Number"></asp:Label><br />
        <asp:TextBox ID="txtIDNumber" runat="server" Placeholder="Identity Number"></asp:TextBox><br /><br />
        <asp:RequiredFieldValidator ID="rfvIDNumber" runat="server" ControlToValidate="txtIDNumber"
             ForeColor="Red" Text="*" ValidationGroup="RegistrationGroup"/>
        <asp:RegularExpressionValidator ID="rev" runat="server" ControlToValidate="txtIDNumber"
             ForeColor="Red" ErrorMessage="Enter a Valid South African ID Number" ValidationExpression="\d{13}" ValidationGroup="RegistrationGroup" /><br /><br />

         
        <asp:Label ID="lblFirstName" runat="server" AssociatedControlID="txtFirstName" Text="First Name"></asp:Label><br />
        <asp:TextBox ID="txtFirstName" runat="server" Placeholder="First Name"></asp:TextBox><br /><br />
        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName"
             ForeColor="Red" Text="*" ValidationGroup="RegistrationGroup"/><br /><br />

        
        <asp:Label ID="lblLastName" runat="server" AssociatedControlID="txtLastName" Text="Last Name"></asp:Label><br />
        <asp:TextBox ID="txtLastName" runat="server" Placeholder="Last Name"></asp:TextBox><br /><br />
        <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName"
             ForeColor="Red" Text="*" ValidationGroup="RegistrationGroup"/><br /><br />

    <asp:TextBox ID="txtUsername" runat="server" placeholder="Username"></asp:TextBox><br /><br />
    <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername"
         ForeColor="Red" Text="*" ValidationGroup="RegistrationGroup"/><br /><br />

        <!-- Email Address -->
        <asp:Label ID="lblEmailAddress" runat="server" AssociatedControlID="txtEmailAddress" Text="Email Address"></asp:Label><br />
        <asp:TextBox ID="txtEmailAddress" runat="server" Placeholder="Email Address"></asp:TextBox><br /><br />
        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmailAddress"
             ForeColor="Red" Text="*" ValidationGroup="RegistrationGroup"/>
        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmailAddress"
             ForeColor="Red" ErrorMessage="Enter Valid Email Address" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ValidationGroup="RegistrationGroup" /><br /><br />

        <!-- Contact Number -->
        <asp:Label ID="lblContactNumber" runat="server" AssociatedControlID="txtContactNumber" Text="Contact Number"></asp:Label><br />
        <asp:TextBox ID="txtContactNumber" runat="server" Placeholder="Contact Number"></asp:TextBox><br /><br />
        <asp:RequiredFieldValidator ID="rfvContactNumber" runat="server" ControlToValidate="txtContactNumber"
             ForeColor="Red" Text="*" ValidationGroup="RegistrationGroup"/>
        <asp:RegularExpressionValidator ID="revContactNumber" runat="server" ControlToValidate="txtContactNumber"
             ForeColor="Red" ErrorMessage="Must Contain exactly 10 digits" ValidationExpression="\d{10}" ValidationGroup="RegistrationGroup" /><br /><br />

        <!-- Password -->
        <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword" Text="Password"></asp:Label><br />
        <asp:TextBox ID="txtPassword" runat="server" Placeholder="Password" TextMode="Password"></asp:TextBox><br /><br />
        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
             ForeColor="Red" Text="*" ValidationGroup="RegistrationGroup"/><br /><br />

        <!-- Confirm Password-->
        <asp:Label ID="lblConfirmPassword" runat="server" AssociatedControlID="txtConfirmPassword" Text="Confirm Password"></asp:Label><br />
        <asp:TextBox ID="txtConfirmPassword" runat="server" Placeholder="Confirm Password" TextMode="Password"></asp:TextBox><br /><br />
        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword"
             ForeColor="Red" Text="*" ValidationGroup="RegistrationGroup"/>
        <asp:CompareValidator ID="cvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword"
             ForeColor="Red" ControlToCompare="txtPassword" Operator="Equal" ErrorMessage="Passwords Must Match" ValidationGroup="RegistrationGroup" /><br /><br />

        <!-- Terms and Conditions -->
        <asp:CheckBox ID="cbUserAgreement" runat="server" />
        <label>I agree to the</label>
        <asp:HyperLink ID="hlTermsAndConditions" runat="server">Terms and Conditions</asp:HyperLink>
        <label> and</label>
        <asp:HyperLink ID="hlPrivacyPolicy" runat="server">Privacy Policy</asp:HyperLink><br /><br />

        <!-- Register Button -->
        <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" ValidationGroup="RegistrationGroup"/><br /><br />
        <label>Already have an account?</label>

        <!-- Login Here Link-->
        <asp:LinkButton ID="lnkLoginHere" runat="server" Text="Login Here" OnClick="lnkLoginHere_Click" CausesValidation="false" /> <br /><br />

        <asp:Label ID="lblErrorMessage" runat="server" Text="" />

</asp:Content>

