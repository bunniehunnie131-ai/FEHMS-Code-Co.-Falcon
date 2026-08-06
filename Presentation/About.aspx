<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Presentation/Site1.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="FEHMS_Code_Co_Falcon.Presentation.About" %>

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
        }

        .about-page-wrapper {
            background-color: var(--ccf-page-bg);
            padding: 30px 0;
        }

        .about-hero {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            align-items: center;
            margin-bottom: 40px;
        }

        @media (max-width: 1024px) {
            .about-hero {
                grid-template-columns: 1fr;
            }
        }

        .about-hero .eyebrow {
            color: var(--ccf-blue);
            font-weight: 700;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .about-hero h1 {
            font-size: 2.2rem;
            font-weight: 800;
            color: var(--ccf-navy);
            margin-bottom: 20px;
            line-height: 1.2;
        }

        .about-hero p {
            font-size: 1rem;
            color: var(--ccf-medium-grey);
            line-height: 1.7;
            margin-bottom: 18px;
            max-width: 520px;
        }

        .btn-our-team {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background-color: var(--ccf-blue);
            color: white;
            padding: 13px 26px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 0.95rem;
            text-decoration: none;
            border: none;
            cursor: pointer;
            margin-top: 8px;
        }

        .btn-our-team:hover {
            background-color: #1D4ED8;
        }

        .about-hero-image {
            border-radius: 10px;
            overflow: hidden;
            width: 100%;
        }

        .about-hero-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            border-radius: 10px;
        }

        /* OUR COMMITMENT */
        .commitment-section {
            text-align: center;
            padding: 20px 0 40px 0;
        }

        .commitment-section .eyebrow {
            color: var(--ccf-blue);
            font-weight: 700;
            font-size: 0.85rem;
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .commitment-section h2 {
            font-size: 1.9rem;
            font-weight: 800;
            color: var(--ccf-navy);
            margin-bottom: 40px;
        }

        .commitment-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 30px;
        }

        @media (max-width: 900px) {
            .commitment-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 560px) {
            .commitment-grid {
                grid-template-columns: 1fr;
            }
        }

        .commitment-item-icon {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            background-color: var(--ccf-icon-bg);
            color: var(--ccf-blue);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin: 0 auto 16px auto;
        }

        .commitment-item h4 {
            color: var(--ccf-navy);
            font-weight: 700;
            font-size: 1.05rem;
            margin-bottom: 10px;
        }

        .commitment-item p {
            color: var(--ccf-medium-grey);
            font-size: 0.9rem;
            line-height: 1.6;
            margin: 0;
        }

        .about-cards-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 24px;
        }

        @media (max-width: 900px) {
            .about-cards-grid {
                grid-template-columns: 1fr;
            }
        }

        .about-card {
            background-color: var(--ccf-white);
            border: 1px solid var(--ccf-border);
            border-radius: 10px;
            padding: 26px;
        }

        .about-card-icon {
            width: 46px;
            height: 46px;
            border-radius: 50%;
            background-color: var(--ccf-icon-bg);
            color: var(--ccf-blue);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            margin-bottom: 16px;
        }

        .about-card h3 {
            color: var(--ccf-navy);
            font-weight: 700;
            font-size: 1.1rem;
            margin-bottom: 12px;
        }

        .about-card p {
            color: var(--ccf-medium-grey);
            font-size: 0.92rem;
            line-height: 1.6;
            margin: 0;
        }

        .values-list {
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .values-list li {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            color: var(--ccf-dark-grey);
            font-size: 0.92rem;
            margin-bottom: 10px;
            line-height: 1.5;
        }

        .values-list li:last-child {
            margin-bottom: 0;
        }

        .values-list i {
            color: var(--ccf-blue);
            margin-top: 3px;
            flex-shrink: 0;
        }

        .about-banner {
            background-color: var(--ccf-icon-bg);
            border-radius: 10px;
            padding: 24px 30px;
            display: flex;
            align-items: flex-start;
            gap: 18px;
        }

        .about-banner-icon {
            width: 46px;
            height: 46px;
            border-radius: 50%;
            background-color: var(--ccf-white);
            color: var(--ccf-blue);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            flex-shrink: 0;
        }

        .about-banner h3 {
            color: var(--ccf-navy);
            font-weight: 700;
            font-size: 1.1rem;
            margin: 0 0 8px 0;
        }

        .about-banner p {
            color: var(--ccf-dark-grey);
            font-size: 0.92rem;
            line-height: 1.6;
            margin: 0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="about-page-wrapper">
        <div class="container">

            <!-- HERO -->
            <div class="about-hero">
                <div>
                    <div class="eyebrow">Who we are</div>
                    <h1>FORTE EVENTS HIRE & DECOR<br /><em>Your Vision. Our Craft. Unforgettable Events.</em></h1>
                    <p>Forte Events Hire & Decor brings your celebrations to life with premium equipment, elegant decor, and a team that genuinely cares about getting every detail right. From weddings to corporate functions, we handle the setup so you can focus on the moments that matter.</p>
                    <p>We believe every event tells a story, and we are here to help you tell yours,<em> elegantly.</em></p>
                    <a href="~/Presentation/OurTeam.aspx" runat="server" class="btn-our-team">
                        <i class="fas fa-people-group"></i> Our Team
                    </a>
                </div>
                <div class="about-hero-image">
                    <asp:Image ID="imgTeam" runat="server" ImageUrl="~/Images/OurTeam.jpg" AlternateText="Forte Events team" />
                </div>
            </div>

            <!-- OUR COMMITMENT -->
            <div class="commitment-section">
                <div class="eyebrow">&mdash; Our Commitment &mdash;</div>
                <h2>Quality. Reliability. Excellence.</h2>

                <div class="commitment-grid">
                    <div class="commitment-item">
                        <div class="commitment-item-icon"><i class="fas fa-award"></i></div>
                        <h4>Quality Equipment</h4>
                        <p>We offer well-maintained, modern equipment and d&eacute;cor to make your event exceptional.</p>
                    </div>

                    <div class="commitment-item">
                        <div class="commitment-item-icon"><i class="fas fa-shield-halved"></i></div>
                        <h4>Reliable Service</h4>
                        <p>Our team ensures on-time delivery, setup and collection so you can enjoy a stress-free event.</p>
                    </div>

                    <div class="commitment-item">
                        <div class="commitment-item-icon"><i class="fas fa-users"></i></div>
                        <h4>Customer Focused</h4>
                        <p>Your satisfaction is our priority. We work closely with you to bring your vision to life.</p>
                    </div>

                    <div class="commitment-item">
                        <div class="commitment-item-icon"><i class="fas fa-thumbs-up"></i></div>
                        <h4>Affordable Pricing</h4>
                        <p>High-quality event solutions at competitive prices to suit every budget.</p>
                    </div>
                </div>
            </div>

            <!-- MISSION / VISION / VALUES -->
            <div class="about-cards-grid">
                <div class="about-card">
                    <div class="about-card-icon"><i class="fas fa-bullseye"></i></div>
                    <h3>Our Mission</h3>
                    <p>To provide reliable, affordable and high-quality event hire solutions that exceed expectations and create memorable experiences.</p>
                </div>

                <div class="about-card">
                    <div class="about-card-icon"><i class="fas fa-eye"></i></div>
                    <h3>Our Vision</h3>
                    <p>To be the leading event hire company in South Africa, known for innovation, quality and outstanding customer service.</p>
                </div>

                <div class="about-card">
                    <div class="about-card-icon"><i class="fas fa-gem"></i></div>
                    <h3>Our Values</h3>
                    <ul class="values-list">
                        <li><i class="fas fa-circle-check"></i> Integrity in everything we do</li>
                        <li><i class="fas fa-circle-check"></i> Excellence in service delivery</li>
                        <li><i class="fas fa-circle-check"></i> Passion for our clients and their events</li>
                        <li><i class="fas fa-circle-check"></i> Teamwork and respect</li>
                    </ul>
                </div>
            </div>

            <!-- BANNER -->
            <div class="about-banner">
                <div class="about-banner-icon"><i class="fas fa-heart"></i></div>
                <div>
                    <h3>More Than Just Equipment</h3>
                    <p>We don't just hire out equipment &ndash; we partner with you to bring your vision to life. Our team is committed to delivering quality, on time, every time.</p>
                </div>
            </div>

        </div>
    </div>
</asp:Content>