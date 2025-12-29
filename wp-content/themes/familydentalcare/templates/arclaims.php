<?php
/* Template Name: AR Claims Follow ups */
get_header();
?>
<section class="claims-sections">

    <div class="claims-container">

        <!-- ===== Claims Follow Up ===== -->
        <div class="claims-box">
            <h3>Claims Follow Up</h3>
            <ul>
                <li>Patient Information</li>
                <li>Insurance Information</li>
                <li>Claim Details</li>
                <li>Date of Service (DOS)</li>
                <li>CDT Procedure Codes</li>
                <li>Tooth Number / Surface</li>
                <li>Claim Number</li>
                <li>Billed Amount</li>
                <li>Attachments (X-rays, Photos, Perio Chart)</li>
                <li>Claim Status (Pending / Denied / No Claim on File)</li>
                <li>Denial Reasons</li>
                <li>Payment Information</li>
                <li>EOB Details</li>
                <li>Follow-Up Notes</li>
                <li>Resubmission Details</li>
                <li>Appeal Status</li>
            </ul>
        </div>

        <!-- ===== Claims Submission ===== -->
        <div class="claims-box">
            <h3>Initial Claims Submission</h3>
            <ul>
                <li>Patient Demographics</li>
                <li>Insurance Coverage Verification</li>
                <li>Provider Details</li>
                <li>Date of Service (DOS)</li>
                <li>Procedure Codes (CDT Codes)</li>
                <li>Tooth Number / Quadrant</li>
                <li>Diagnosis Codes (ICD Codes)</li>
                <li>Claim Form Preparation (ADA Form)</li>
                <li>Supporting Documents (X-rays, Photos, Narratives)</li>
                <li>Fee Submission / Billed Amount</li>
                <li>Electronic Claim Submission (EDI)</li>
                <li>Paper Claim Submission (If required)</li>
                <li>Submission Confirmation</li>
                <li>Tracking Claim Status</li>
            </ul>
        </div>

    </div>

</section>

<style>
/* Main Section */
.claims-sections {
    padding: 50px 20px;
    background: #f4f8ff;
    font-family: Arial, sans-serif;
}

/* Container */
.claims-container {
    display: flex;
    max-width: 1100px;
    margin: auto;
    gap: 30px;
    flex-wrap: wrap;
}

/* Box Styling */
.claims-box {
    background: #ffffff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 5px 18px rgba(0,0,0,0.08);
    flex: 1;
    min-width: 320px;
    border-top: 4px solid #428BDD;
}

/* Headings */
.claims-box h3 {
    font-size: 22px;
    margin-bottom: 15px;
    color: #428BDD;
    font-weight: 600;
}

/* List */
.claims-box ul {
    padding-left: 18px;
}

.claims-box ul li {
    margin-bottom: 8px;
    font-size: 15px;
    line-height: 1.5;
    color: #333;
}

/* Hover effect */
.claims-box:hover {
    transform: translateY(-5px);
    transition: 0.3s ease;
    box-shadow: 0 8px 22px rgba(0,0,0,0.12);
}
</style>



<?php get_footer(); ?>
