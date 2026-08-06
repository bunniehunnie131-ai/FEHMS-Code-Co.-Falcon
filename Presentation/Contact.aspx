<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Presentation/Site1.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="FEHMS_Code_Co_Falcon.Presentation.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
    <style>
        :root {
            --ccf-navy: #0F2438;
            --ccf-blue: #2563EB;
            --ccf-bright-blue: #3B82F6;
            --ccf-white: #FFFFFF;
            --ccf-page-bg: #F7F9FC;
            --ccf-border: #E5E9F0;
            --ccf-dark-grey: #374151;
            --ccf-medium-grey: #6B7280;
            --ccf-icon-bg: #EFF6FF;
            --ccf-success: #10b981;
            --ccf-warning: #f59e0b;
        }

        .contact-page-wrapper {
            background-color: var(--ccf-page-bg);
            padding: 30px 0;
        }

        .contact-header {
            margin-bottom: 30px;
        }

        .contact-header .eyebrow {
            color: var(--ccf-blue);
            font-weight: 700;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .contact-header h1 {
            font-size: 2.2rem;
            font-weight: 800;
            color: var(--ccf-navy);
            margin-bottom: 12px;
            line-height: 1.2;
        }

        .contact-header p {
            font-size: 1rem;
            color: var(--ccf-medium-grey);
            max-width: 520px;
            line-height: 1.6;
        }

        .contact-content {
            display: grid;
            grid-template-columns: 380px 1fr;
            gap: 24px;
            align-items: start;
        }

        @media (max-width: 1024px) {
            .contact-content {
                grid-template-columns: 1fr;
            }
        }

        .contact-info-section {
            background-color: var(--ccf-white);
            border: 1px solid var(--ccf-border);
            border-radius: 10px;
            padding: 8px 24px;
        }

        .contact-info-item {
            display: flex;
            align-items: flex-start;
            gap: 15px;
            padding: 20px 0;
            border-bottom: 1px solid var(--ccf-border);
        }

        .contact-info-item:last-of-type {
            border-bottom: none;
        }

        .contact-info-item-icon {
            width: 42px;
            height: 42px;
            border-radius: 10px;
            background-color: var(--ccf-icon-bg);
            color: var(--ccf-blue);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.05rem;
            flex-shrink: 0;
        }

        .contact-info-item-content {
            flex: 1;
        }

        .contact-info-item-label {
            font-weight: 700;
            color: var(--ccf-navy);
            font-size: 0.95rem;
            margin-bottom: 6px;
        }

        .contact-info-item-value {
            color: var(--ccf-dark-grey);
            line-height: 1.6;
            font-size: 0.92rem;
        }

        .contact-info-item a {
            color: var(--ccf-dark-grey);
            text-decoration: none;
            display: block;
        }

        .contact-info-item a:hover {
            color: var(--ccf-blue);
        }

        .emergency-box {
            background-color: var(--ccf-icon-bg);
            border-radius: 8px;
            padding: 16px;
            margin: 20px 0;
            display: flex;
            gap: 14px;
            align-items: flex-start;
        }

        .emergency-box-icon {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background-color: var(--ccf-navy);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .emergency-box h4 {
            color: var(--ccf-navy);
            font-weight: 700;
            font-size: 0.95rem;
            margin: 0 0 4px 0;
        }

        .emergency-box p {
            color: var(--ccf-medium-grey);
            font-size: 0.85rem;
            margin: 0 0 10px 0;
            line-height: 1.5;
        }

        .btn-call-now {
            display: inline-block;
            background: var(--ccf-white);
            color: var(--ccf-blue);
            border: 1.5px solid var(--ccf-blue);
            padding: 6px 16px;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 700;
            text-decoration: none;
        }

        .btn-call-now:hover {
            background-color: var(--ccf-blue);
            color: white;
        }

        .connect-heading {
            font-weight: 700;
            color: var(--ccf-navy);
            font-size: 0.95rem;
            margin: 20px 0 14px 0;
        }

        .social-icons-row {
            display: flex;
            gap: 12px;
            padding-bottom: 20px;
        }

        .social-icon-circle {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1rem;
            text-decoration: none;
        }

        .social-icon-circle.facebook { background-color: #1877F2; }
        .social-icon-circle.instagram { background: linear-gradient(45deg, #f09433, #e6683c, #dc2743, #cc2366, #bc1888); }
        .social-icon-circle.whatsapp { background-color: #25D366; }

        .contact-form-container {
            background-color: var(--ccf-white);
            border: 1px solid var(--ccf-border);
            border-radius: 10px;
            padding: 32px;
        }

        .contact-form-container h2 {
            color: var(--ccf-navy);
            font-weight: 700;
            font-size: 1.4rem;
            margin-bottom: 6px;
        }

        .contact-form-container .form-subtitle {
            color: var(--ccf-medium-grey);
            font-size: 0.92rem;
            margin-bottom: 26px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        @media (max-width: 640px) {
            .form-row {
                grid-template-columns: 1fr;
            }
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--ccf-navy);
            font-size: 0.88rem;
        }

        .form-group label .required {
            color: #dc2626;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 12px 14px;
            border: 1.5px solid var(--ccf-border);
            border-radius: 8px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 0.95rem;
            color: var(--ccf-dark-grey);
            background-color: #FAFBFC;
            transition: all 0.2s ease;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 140px;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: var(--ccf-blue);
            background-color: var(--ccf-white);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .input-icon-wrap {
            position: relative;
        }

        .input-icon-wrap i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--ccf-medium-grey);
            font-size: 0.95rem;
            pointer-events: none;
        }

        .input-icon-wrap input {
            padding-left: 42px;
        }

        .input-icon-wrap.textarea-icon i {
            top: 22px;
            transform: none;
        }

        .input-icon-wrap textarea {
            padding-left: 42px;
        }

        .btn-submit {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            background-color: var(--ccf-blue);
            color: white !important;
            padding: 14px 40px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
            width: 100%;
            text-decoration: none;
        }

        .btn-submit:hover {
            background-color: #1D4ED8;
        }

        .form-security-note {
            text-align: center;
            color: var(--ccf-medium-grey);
            font-size: 0.85rem;
            margin-top: 14px;
        }

        .success-message {
            background-color: #e8f9f5;
            color: #0F2438;
            padding: 20px;
            border-radius: 8px;
            border-left: 4px solid var(--ccf-blue);
        }

        .success-message h4 {
            color: var(--ccf-blue);
            font-weight: 700;
            margin-bottom: 10px;
            margin-top: 0;
        }

        .success-message p {
            color: var(--ccf-navy);
            margin: 0;
            line-height: 1.6;
        }

        .department-contacts,
        .social-media-section,
        .map-section,
        .additional-info-section {
            background-color: var(--ccf-white);
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(15, 36, 56, 0.06);
            border-top: 4px solid var(--ccf-bright-blue);
            margin-top: 30px;
        }

        .department-contacts h3,
        .social-media-section h3,
        .map-section h3,
        .additional-info-section h3 {
            color: var(--ccf-navy);
            font-weight: 700;
            margin-bottom: 25px;
            font-size: 1.3rem;
        }

        .departments-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .department-card {
            background-color: var(--ccf-page-bg);
            padding: 20px;
            border-radius: 6px;
            border-left: 4px solid var(--ccf-bright-blue);
            transition: all 0.3s ease;
        }

        .department-card h4 {
            color: var(--ccf-navy);
            margin-bottom: 10px;
            font-weight: 700;
        }

        .department-card a {
            color: var(--ccf-blue);
            text-decoration: none;
            font-weight: 600;
            word-break: break-all;
        }

        .social-links {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .social-link {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 12px 20px;
            background-color: var(--ccf-page-bg);
            border-radius: 6px;
            text-decoration: none;
            color: var(--ccf-navy);
            font-weight: 600;
        }

        .social-link:hover {
            background-color: var(--ccf-bright-blue);
            color: white;
        }

        .map-container {
            position: relative;
            width: 100%;
            padding-bottom: 56.25%;
            height: 0;
            overflow: hidden;
            border-radius: 6px;
        }

        .map-container iframe {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            border: none;
            border-radius: 6px;
        }

        .info-box {
            background-color: var(--ccf-page-bg);
            padding: 20px;
            border-radius: 6px;
            border-left: 4px solid var(--ccf-bright-blue);
            margin-bottom: 20px;
        }

        .info-box h4 {
            color: var(--ccf-navy);
            margin-bottom: 10px;
            font-weight: 700;
        }

        .info-box p {
            color: var(--ccf-dark-grey);
            margin: 0;
            line-height: 1.6;
        }

        .info-box a {
            color: var(--ccf-blue);
            text-decoration: none;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="contact-page-wrapper">
        <div class="container">

            <div class="contact-header">
                <div class="eyebrow">Get in Touch</div>
                <h1>We'd love to hear<br />from you!</h1>
                <p>Have a question, need a quote, or want to discuss your next event? Our team is here to help you every step of the way.</p>
            </div>

            <div class="contact-content">

                <div class="contact-info-section">

                    <div class="contact-info-item">
                        <div class="contact-info-item-icon"><i class="fas fa-phone"></i></div>
                        <div class="contact-info-item-content">
                            <div class="contact-info-item-label">Phone</div>
                            <div class="contact-info-item-value">
                                <a href="tel:+27685773269">+27 (68) 577-3269</a>
                            </div>
                        </div>
                    </div>

                    <div class="contact-info-item">
                        <div class="contact-info-item-icon"><i class="fas fa-envelope"></i></div>
                        <div class="contact-info-item-content">
                            <div class="contact-info-item-label">Email</div>
                            <div class="contact-info-item-value">
                                <a href="mailto:forteevents@gmail.com">forteevents@gmail.com</a>
                                <a href="mailto:bookings@forteevents.co.za">bookings@forteevents.co.za</a>
                            </div>
                        </div>
                    </div>

                    <div class="contact-info-item">
                        <div class="contact-info-item-icon"><i class="fas fa-map-marker-alt"></i></div>
                        <div class="contact-info-item-content">
                            <div class="contact-info-item-label">Address</div>
                            <div class="contact-info-item-value">
                                East London, Eastern Cape<br />South Africa
                            </div>
                        </div>
                    </div>

                    <div class="contact-info-item">
                        <div class="contact-info-item-icon"><i class="fas fa-clock"></i></div>
                        <div class="contact-info-item-content">
                            <div class="contact-info-item-label">Business Hours</div>
                            <div class="contact-info-item-value">
                                Monday - Friday: 8:30 AM - 4:30 PM<br />
                                Saturday - Sunday: Closed<br />
                                Public Holidays: Closed
                            </div>
                        </div>
                    </div>

                    <div class="emergency-box">
                        <div class="emergency-box-icon"><i class="fas fa-headset"></i></div>
                        <div>
                            <h4>Need Immediate Assistance?</h4>
                            <p>For urgent bookings or support, give us a call during business hours.</p>
                            <a href="tel:+27685773269" class="btn-call-now">Call Now</a>
                        </div>
                    </div>

                    <div class="connect-heading">Connect With Us</div>
                    <div class="social-icons-row">
                        <a href="https://www.facebook.com/ForteEvents" target="_blank" class="social-icon-circle facebook"><i class="fab fa-facebook-f"></i></a>
                        <a href="https://www.instagram.com/ForteEvents" target="_blank" class="social-icon-circle instagram"><i class="fab fa-instagram"></i></a>
                        <a href="https://wa.me/27685773269" target="_blank" class="social-icon-circle whatsapp"><i class="fab fa-whatsapp"></i></a>
                    </div>
                </div>

                <div class="contact-form-container">
                    <h2>Send Us a Message</h2>
                    <div class="form-subtitle">Fill in the form below and we will get back to you as soon as possible.</div>

                    <asp:Panel ID="contactForm" runat="server">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="txtFullName">Full Name <span class="required">*</span></label>
                                <div class="input-icon-wrap">
                                    <i class="fas fa-user"></i>
                                    <asp:TextBox ID="txtFullName" runat="server" placeholder="Your Name"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtEmail">Email <span class="required">*</span></label>
                                <div class="input-icon-wrap">
                                    <i class="fas fa-envelope"></i>
                                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="Email Address"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label for="txtPhone">Phone <span class="required">*</span></label>
                                <div class="input-icon-wrap">
                                    <i class="fas fa-phone"></i>
                                    <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" placeholder="Phone Number"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtSubject">Subject <span class="required">*</span></label>
                                <div class="input-icon-wrap">
                                    <i class="fas fa-tag"></i>
                                    <asp:TextBox ID="txtSubject" runat="server" placeholder="Subject"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="txtMessage">Message <span class="required">*</span></label>
                            <div class="input-icon-wrap textarea-icon">
                                <i class="fas fa-pen"></i>
                                <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" placeholder="Your Message"></asp:TextBox>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="ddlPreferredContact">Preferred Contact Method <span class="required">*</span></label>
                                <asp:DropDownList ID="ddlPreferredContact" runat="server">
                                    <asp:ListItem Value="">-- Select preferred method --</asp:ListItem>
                                    <asp:ListItem Value="Email">Email</asp:ListItem>
                                    <asp:ListItem Value="Phone">Phone</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="form-group">
                                <label for="txtBestTime">Best Time to Contact (Optional)</label>
                                <asp:TextBox ID="txtBestTime" runat="server" placeholder="e.g., Weekday mornings or weekends"></asp:TextBox>
                            </div>
                        </div>

                        <asp:LinkButton ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" CssClass="btn-submit">
                            <i class="fas fa-paper-plane"></i> Send Message
                        </asp:LinkButton>
                        <div class="form-security-note"><i class="fas fa-lock"></i> Your information is safe and will never be shared.</div>
                    </asp:Panel>

                    <asp:Panel ID="successMessage" runat="server" Visible="false">
                        <div class="success-message">
                            <h4><i class="fas fa-check-circle"></i> Message Sent Successfully!</h4>
                            <p>Thank you for reaching out! We've received your message and will get back to you within 2 business days. If your matter is urgent, please call us at <a href="tel:+27685773269" style="color: inherit; text-decoration: none; font-weight: 700;">+27 (68) 577-3269</a></p>
                        </div>
                    </asp:Panel>
                </div>
            </div>

            <div class="department-contacts">
                <h3><i class="fas fa-sitemap"></i> Department Contacts</h3>
                <p style="color: var(--ccf-medium-grey); margin-bottom: 25px;">For specific enquiries, you can reach the relevant department directly:</p>
                <div class="departments-grid">
                    <div class="department-card">
                        <h4><i class="fas fa-calendar"></i> Bookings Enquiry</h4>
                        <a href="mailto:bookings@forteevents.co.za">bookings@forteevents.co.za</a>
                    </div>
                    <div class="department-card">
                        <h4><i class="fas fa-truck"></i> Delivery/Collection</h4>
                        <a href="mailto:delivery@forteevents.co.za">delivery@forteevents.co.za</a>
                    </div>
                    <div class="department-card">
                        <h4><i class="fas fa-credit-card"></i> Payment Questions</h4>
                        <a href="mailto:payments@forteevents.co.za">payments@forteevents.co.za</a>
                    </div>
                    <div class="department-card">
                        <h4><i class="fas fa-tools"></i> Damage Claims</h4>
                        <a href="mailto:claims@forteevents.co.za">claims@forteevents.co.za</a>
                    </div>
                    <div class="department-card">
                        <h4><i class="fas fa-headset"></i> Technical Support</h4>
                        <a href="mailto:support@forteevents.co.za">support@forteevents.co.za</a>
                    </div>
                </div>
            </div>

            
            </div>


            <div class="additional-info-section">
                <h3><i class="fas fa-circle-info"></i> Additional Information</h3>

                <div class="info-box">
                    <h4><i class="fas fa-question-circle"></i> Have a Quick Question?</h4>
                    <p>Check our <a href="~/Presentation/FAQ.aspx" runat="server">Frequently Asked Questions</a> page first - you might find the answer you're looking for!</p>
                </div>

                <div class="info-box">
                    <h4><i class="fas fa-universal-access"></i> Accessibility</h4>
                    <p>We're committed to serving all customers. If you have any accessibility needs or require alternative contact methods, please <strong>don't hesitate to reach out</strong>. We're here to help and will make special arrangements if needed.</p>
                </div>

                <div class="info-box">
                    <h4><i class="fas fa-lock"></i> Privacy & Security</h4>
                    <p>Your information is safe with us. We take data privacy seriously and will never share your details without your consent. For more information, please see our <a href="~/Presentation/Privacy.aspx" runat="server">Privacy Policy</a>.</p>
                </div>
            </div>

        
    </div>
</asp:Content>
