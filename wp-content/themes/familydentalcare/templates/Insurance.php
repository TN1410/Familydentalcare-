<?php

/* Template Name: Insurance verification EV */

get_header();
?>
<section class="cards-section">
    <div class="cards-wrapper">

        <div class="card">
            <div class="icon">
                <i class="fas fa-file-alt"></i>
            </div>
            <h3>Longform verification</h3>
            <p>Longform verification provides a detailed and comprehensive review of patient information.
            This ensures accuracy, compliance, and complete documentation before claim submission.</p>
            <a href="#" class="more">MORE</a>
        </div>

        <div class="card">
          <div class="icon">
            <i class="fas fa-file-contract"></i>
        </div>
        <h3>Shortform Verification</h3>
        <p>Shortform verification offers a quicker, simplified check of patient and insurance details.
        It is ideal for routine cases where only essential data needs confirmation.</p>
        <a href="#" class="more">MORE</a>
    </div>

    <div class="card">
     <div class="icon">
        <i class="fas fa-bolt"></i>
    </div>
    <h3>Quick Verification</h3>
    <p>Quick verification delivers fast confirmation of patient eligibility with minimal steps.
    This helps reduce waiting time and accelerates the billing and appointment process.</p>
    <a href="#" class="more">MORE</a>
</div>

<div class="card">
    <div class="icon">
        <i class="fas fa-shield-alt"></i>
    </div>
    <h3>Eligibility Check</h3>
    <p>Eligibility checks validate active insurance coverage before treatment begins.
    This prevents claim denials and improves the overall reimbursement success rate.</p>
    <a href="#" class="more">MORE</a>
</div>

</div>
</section>


<style type="text/css">
    /* Section Background */
    .cards-section {
        padding: 60px 0;
        background: #f8f9fa;
    }

    /* Grid Wrapper */
    .cards-wrapper {
        display: grid;
        grid-template-columns: repeat(2, 1fr); /* 2 columns zigzag */
        gap: 35px 40px;
        max-width: 1000px;
        margin: 0 auto;
    }

    /* Stagger / Zigzag Layout */
    .cards-wrapper .card:nth-child(1),
    .cards-wrapper .card:nth-child(3) {
        margin-top: 0px; /* Top row */
    }

    .cards-wrapper .card:nth-child(2),
    .cards-wrapper .card:nth-child(4) {
        margin-top: 40px; /* Lower row */
    }

    /* Card Styling */
    .card {
        background: #fff;
        padding: 30px 25px;
        border-radius: 12px;
        text-align: center;
        border: 1px solid #e5e5e5;
        transition: .3s ease;
        position: relative;
        overflow: hidden;
    }

    /* Card Hover */
    .card:hover {
        border-color: #007bff;
        box-shadow: 0px 10px 25px rgba(0,0,0,0.08);
        transform: translateY(-5px);
    }

    /* Bottom Blue Line Animation */
    .card::after {
        content: "";
        position: absolute;
        left: 0;
        bottom: 0;
        height: 4px;
        width: 0;
        background: #007bff;
        transition: width .3s ease;
    }

    .card:hover::after {
        width: 100%;
    }

    /* Icon Styling */
    .card .icon i {
        font-size: 45px;
        color: #007bff;
        margin-bottom: 15px;
    }

    /* Title */
    .card h3 {
        font-size: 20px;
        margin-bottom: 12px;
        color: #000;
    }

    /* Description */
    .card p {
        color: #555;
        line-height: 1.5;
        font-size: 15px;
        margin-bottom: 20px;
    }

    /* MORE Button */
    .card .more {
        display: inline-block;
        padding: 8px 18px;
        border-radius: 6px;
        border: 1px solid #007bff;
        color: #007bff;
        text-decoration: none;
        font-size: 14px;
        font-weight: 600;
        transition: .3s ease;
    }

    .card .more:hover {
        background: #007bff;
        color: #fff;
    }

    /* Responsive */
    @media (max-width: 992px) {
        .cards-wrapper {
            grid-template-columns: repeat(2, 1fr);
            gap: 30px;
        }
    }

    @media (max-width: 768px) {
        .cards-wrapper {
            grid-template-columns: 1fr;
        }

        /* Remove ZigZag on mobile */
        .cards-wrapper .card {
            margin-top: 0px !important;
        }
    }

</style> 
<?php 
get_footer();
?>