<?php

/* Template Name: Home */

get_header();
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title>Family Dental Care</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="Free HTML Templates" name="keywords">
    <meta content="Free HTML Templates" name="description">

    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Jost:wght@500;600;700&family=Open+Sans:wght@400;600&display=swap" rel="stylesheet"> 

    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
  <!--   <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="lib/animate/animate.min.css" rel="stylesheet">
    <link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />
    <link href="lib/twentytwenty/twentytwenty.css" rel="stylesheet" /> -->

    <!-- Customized Bootstrap Stylesheet -->
    <!-- <link href="css/bootstrap.min.css" rel="stylesheet"> -->

    <!-- Template Stylesheet -->
    <!-- <link href="css/style.css" rel="stylesheet"> -->
</head>

<body>
    <!-- Spinner Start -->
   
    <!-- Topbar End -->


    <!-- Navbar Start -->
   
    <!-- Navbar End -->


    <!-- Full Screen Search Start -->
    <div class="modal fade" id="searchModal" tabindex="-1">
        <div class="modal-dialog modal-fullscreen">
            <div class="modal-content" style="background: rgba(9, 30, 62, .7);">
                <div class="modal-header border-0">
                    <button type="button" class="btn bg-white btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body d-flex align-items-center justify-content-center">
                    <div class="input-group" style="max-width: 600px;">
                        <input type="text" class="form-control bg-transparent border-primary p-3" placeholder="Type search keyword">
                        <button class="btn btn-primary px-4"><i class="bi bi-search"></i></button>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Full Screen Search End -->


    <!-- Carousel Start -->
    <?php if (is_page(10)) : ?>
            <?php echo do_shortcode('[home_slider]'); ?>
            <?php else : ?>
                <?php endif; ?>

   <!--  <div class="container-fluid p-0">
        <div id="header-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <img class="w-100" src="http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/carousel-1.jpg" alt="Image">
                    <div class="carousel-caption d-flex flex-column align-items-center justify-content-center">
                        <div class="p-3" style="max-width: 900px;">
                            <h5 class="text-white text-uppercase mb-3 animated slideInDown">Keep Your Teeth Healthy</h5>
                            <h1 class="display-1 text-white mb-md-4 animated zoomIn">Take The Best Quality Dental Treatment</h1>
                            <a href="appointment.html" class="btn btn-primary py-md-3 px-md-5 me-3 animated slideInLeft">Appointment</a>
                            <a href="" class="btn btn-secondary py-md-3 px-md-5 animated slideInRight">Contact Us</a>
                        </div>
                    </div>
                </div>
                <div class="carousel-item">
                    <img class="w-100" src="http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/carousel-2.jpg" alt="Image">
                    <div class="carousel-caption d-flex flex-column align-items-center justify-content-center">
                        <div class="p-3" style="max-width: 900px;">
                            <h5 class="text-white text-uppercase mb-3 animated slideInDown">Keep Your Teeth Healthy</h5>
                            <h1 class="display-1 text-white mb-md-4 animated zoomIn">Take The Best Quality Dental Treatment</h1>
                            <a href="appointment.html" class="btn btn-primary py-md-3 px-md-5 me-3 animated slideInLeft">Appointment</a>
                            <a href="" class="btn btn-secondary py-md-3 px-md-5 animated slideInRight">Contact Us</a>
                        </div>
                    </div>
                </div>
            </div>
            <button class="carousel-control-prev" type="button" data-bs-target="#header-carousel"
                data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#header-carousel"
                data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div> -->
    <!-- Carousel End -->


    <!-- About Start -->
    <div class="container-fluid py-5 wow fadeInUp" data-wow-delay="0.1s">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-5" style="min-height: 500px;">
                    <div class="position-relative h-100">
                        <img class="position-absolute w-100 h-100 rounded wow zoomIn" data-wow-delay="0.9s" src="http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/banner4.png" style="object-fit: cover;">
                    </div>
                </div>
                <div class="col-lg-7">
                    <div class="section-title mb-4">
                        <h5 class="position-relative d-inline-block text-primary text-uppercase">Who We are</h5>
                        <h1 class="display-5 mb-0">Why Choose CEC as Your Dental Billing Partner?</h1>
                    </div>
                    <p class="mb-4">Our effective dental medical billing services can adjust to your needs, whether you run a major hospital or a solo dentistry office. We treat every client uniquely and understand the latest standards and invoicing codes. With us, you get:</p>
                    <ul class="features">
                        <li>A quicker turnaround time and a 99% clean claim submission rate.</li>
                        <li>Team of dedicated US-based billing professionals with over eight years of experience.</li>
                        <li>Seamless integration with all major dental practice management systems,
                            including Eaglesoft, OpenDental, and Dentrix.</li>
                        <li>Analytics and real-time reporting for complete billing transparency.</li>
                        <li>24/7 assistance and a dedicated account manager for each client.</li>
                    </ul>

                     <p class="mb-4">As a reliable dental RCM company, we blend human expertise with smart RCM technology, giving you the accuracy and automation your dental practice deserves.</p>

                 <!--    <div class="row g-3">
                        <div class="col-sm-6 wow zoomIn" data-wow-delay="0.3s">
                            <h5 class="mb-3"><i class="fa fa-check-circle text-primary me-3"></i>Award Winning</h5>
                            <h5 class="mb-3"><i class="fa fa-check-circle text-primary me-3"></i>Professional Staff</h5>
                        </div>
                        <div class="col-sm-6 wow zoomIn" data-wow-delay="0.6s">
                            <h5 class="mb-3"><i class="fa fa-check-circle text-primary me-3"></i>24/7 Opened</h5>
                            <h5 class="mb-3"><i class="fa fa-check-circle text-primary me-3"></i>Fair Prices</h5>
                        </div>
                    </div> -->
                    <a href="appointment.html" class="btn btn-primary py-3 px-5 mt-4 wow zoomIn" data-wow-delay="0.6s">Discover More</a>
                </div>
                
            </div>
        </div>
    </div>
    <!-- About End -->


    <section class="services-section">
        <div class="service-card">
            <div class="icon-circle" aria-hidden="true">
<!-- Inline SVG icon (guaranteed to render) -->
<svg width="34" height="34" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
<rect x="3" y="4" width="18" height="14" rx="2" stroke="#1E6ED7" stroke-width="1.5" fill="none"/>
<path d="M7 9h10" stroke="#1E6ED7" stroke-width="1.5" stroke-linecap="round"/>
<circle cx="8.5" cy="6.5" r="0.9" fill="#1E6ED7"/>
</svg>
</div>
            <h3>Dental Insurance Verification</h3>
            <p>
              Our dental RCM company solution syncs with your practice management
              software to provide real-time and accurate details about patient plans.
              This means faster approvals, reduced denials, and complete coverage before
              every appointment.
          </p>
          <a href="#" class="learn-more">Learn More →</a>
      </div>
      <div class="service-card">
        <div class="icon-circle" aria-hidden="true">
<!-- Inline SVG icon 2 -->
<svg width="34" height="34" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
<rect x="3.5" y="4" width="17" height="14" rx="1.5" stroke="#1E6ED7" stroke-width="1.5" fill="none"/>
<path d="M7 8h4" stroke="#1E6ED7" stroke-width="1.5" stroke-linecap="round"/>
<path d="M7 12h6" stroke="#1E6ED7" stroke-width="1.5" stroke-linecap="round"/>
</svg>
</div>
         <h3>Dental Claim Submission & Follow-up</h3>
        <p>
          Get your claims submitted correctly for on-time and faster payouts. Our
          team checks on claims every week. If any claims are denied or not fully
          paid, we appeal them right away.
        </p>
    <a href="#" class="learn-more">Learn More →</a>
  </div>
  <div class="service-card">
    <div class="icon-circle" aria-hidden="true">
<!-- Inline SVG icon 3 -->
<svg width="34" height="34" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
<path d="M12 3v4" stroke="#1E6ED7" stroke-width="1.5" stroke-linecap="round"/>
<path d="M6 8v10a2 2 0 0 0 2 2h8a2 2 0 0 0 2-2V8" stroke="#1E6ED7" stroke-width="1.5" stroke-linecap="round"/>
<path d="M8 12h8" stroke="#1E6ED7" stroke-width="1.5" stroke-linecap="round"/>
</svg>
</div>
    <h3>Payment Posting and Reconciliation</h3>
    <p>
      We post payments within a day to keep things accurate. Our clear records
      make it easy to keep track of your finances and be sure every payment is
      noted and maintained in ledgers for correct tracking.
    </p>
    <a href="#" class="learn-more">Learn More →</a>
</div>
</section>

    

    <!--   -->
    <section class="rcm-section">
    <div class="rcm-container">
        
        <!-- LEFT IMAGE -->
        <div class="rcm-left">
            <img src="http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/carousel-2.jpg" alt="Team Image">
        </div>

        <!-- RIGHT CONTENT -->
        <div class="rcm-right">
            <h2>Advanced Dental RCM Software<br>And Technology</h2>

            <p>
                As a leading revenue cycle management company in the USA, we rely on our
                intelligent dental RCM software that cuts down on wasted time, boosts 
                revenue, and lessens stress for you and your team. Our AI-powered billing 
                assistant offers dental RCM services that streamline claims, reduce 
                rejections, and speed up cash flows:
            </p>

            <ul>
                <li>CEC’s proprietary Dental RCM platform can easily automate claims, payments, and reporting.</li>
                <li>It provides AI-powered analytics to forecast collections and identify inefficiencies.</li>
                <li>The system integrates seamlessly with over 50+ dental PMS and EHR systems.</li>
                <li>Our solution ensures secure and HIPAA-compliant data handling.</li>
            </ul>

            <p>
                Whether you’re a single-practice clinic or a multi-location dental group, 
                CEC’s dental RCM software streamlines your entire revenue cycle from 
                verification to reimbursement.
            </p>
        </div>

    </div>
</section>


<!-- -->


<!--Benefits of Partnering with CEC section Start -->
<section class="benefits-section">
    <div class="benefits-container">

        <h2 class="benefits-title">
            Benefits of Partnering with <span>CEC</span>
        </h2>

        <p class="benefits-subtitle">
            Thinking if outsourcing Dental RCM could be your game-changer? CEC is a widely trusted dental billing 
            company across the USA that offers outsource billing and Dental RCM services. By taking care of the 
            intricate billing duties that frequently result in employee stress and attrition, we free up your 
            front desk staff to focus on the crucial job that keeps your patients returning.
        </p>

        <div class="benefit-grid">

            <div class="benefit-box">
                <h3>Real-time visibility</h3>
                <p>Transparent tracking and reporting</p>
            </div>

            <div class="benefit-box">
                <h3>Lower claim denials</h3>
                <p>Verified, accurate submissions</p>
            </div>

            <div class="benefit-box">
                <h3>Reduce administrative burden</h3>
                <p>Focus on patient care</p>
            </div>

            <div class="benefit-box">
                <h3>Enhanced patient satisfaction</h3>
                <p>Clear billing and communication</p>
            </div>

        </div>

    </div>
</section>

<!--Benefits of Partnering with CEC section END -->

<!-- CTA Section Start-->

<section class="cta-section">
    <div class="cta-container">

          <div class="cta-left">
            <h2 class="cta-title">
                Outsource your dental billing to dental care, the 
                trusted dental billing and RCM company in the USA.
            </h2>

            <p class="cta-text">
                Talk to one of our experts today to get a free consultation on how to streamline
                your billing processes, optimize revenue cycles, and unlock financial efficiency
                with our tailored solutions
            </p>

            <div class="cta-buttons">
                <a href="#" class="cta-btn primary">
                    Get Started Today 
                    <span class="arrow">→</span>
                </a>

                <a href="#" class="cta-btn secondary">
                    Talk to a Billing Expert 
                    <span class="arrow">→</span>
                </a>

                <div class="cta-call">
                    <div class="cta-call-icon">
                        <i class="phone-icon">📞</i>
                    </div>
                    <div class="cta-call-info">
                        <span>Call Us Now</span>
                        <strong>+1-206-444-4097</strong>
                    </div>
                </div>
            </div>
        </div>

        <div class="cta-right">
            <img src="http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/persontrasnparent.png" alt="Support Icon" class="cta-img">
        </div>

    </div>
</section>
<!-- CTA Section END-->

   

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<footer class="cec-footer">
    <div class="footer-container">

        <!-- Section 1: About -->
        <div class="footer-col">
            <!-- <h2 class="footer-logo">CE ComputechComputech</h2> -->
            <div class="footer-logo">
    <a href="<?php echo home_url('/'); ?>" class="navbar-brand p-0">
    <img src="http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/footerlogo.png" 
         alt="Family Dental Care Logo">
     </a>
 </div>
            <h3>About</h3>
            <p>
                Detal care is a trusted dental billing and RCM company in the USA, 
                helping dental practices streamline billing and improve revenue cycles.
            </p>
        </div>

        <!-- Section 2: Menu -->
        <div class="footer-col">
            <h3>Menu</h3>
            <ul class="footer-menu">
                <li><a href="#">Home</a></li>
                <li><a href="#">About</a></li>
                <li><a href="#">Services</a></li>
                <li><a href="#">Contact</a></li>
            </ul>
        </div>

        <!-- Section 3: Contact -->
        <div class="footer-col">
            <h3>Contact</h3>
            <ul class="footer-contact">
                <li><i class="fa-solid fa-phone"></i> +1-208-333-3356</li>
                <li><i class="fa-solid fa-envelope"></i> info@dentalcare.com</li>
                <li><i class="fa-solid fa-location-dot"></i> 456 Main St, Seattle, WA 89101</li>
            </ul>
        </div>

    </div>
</footer>

    <div class="container-fluid text-light py-4" style="background: #051225;">
        <div class="container">
            <div class="row g-0">
                <div class="col-md-6 text-center text-md-start">
                    <p class="mb-md-0">&copy;.Copyright © 2025. Designed by FDC.</p>
                </div>
               <!--  <div class="col-md-6 text-center text-md-end">
                    <p class="mb-0">Designed by <a class="text-white border-bottom" href="https://htmlcodex.com">HTML Codex</a></p>
                </div> -->
            </div>
        </div>
    </div>
    <!-- Footer End -->


    <!-- Back to Top -->
    <a href="#" class="btn btn-lg btn-primary btn-lg-square rounded back-to-top"><i class="bi bi-arrow-up"></i></a>

    <!-- JavaScript Libraries -->
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
<?php 
get_footer();
?>