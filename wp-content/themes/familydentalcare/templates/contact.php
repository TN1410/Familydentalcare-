<?php
/* Template Name: contact */
get_header();
$contact_title = get_field('contact_title');
$contact_description = get_field('contact_description');
$left_title = get_field('left_title');
$left_description = get_field('left_description');
$address = get_field('address');
$email = get_field('email');
$phone_number = get_field('phone_number');
$contact_form_shortcode = get_field('contact_form_shortcode');

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Information</title>
</head>
<body>
    <div class="contact-page">
        <div class="container">
         <div class="main-con-title">
            <h1 class="wow animate__animated animate__fadeInLeft" data-wow-delay="0.3s">
                <?php echo $contact_title; ?></h1>
                <h3 class="wow animate__animated animate__fadeInRight" data-wow-delay="0.5s">
                    <?php echo $contact_description; ?></h3>
                </div>

                
                <div class="contact-container">
                    <div class="left-form-content wow animate__fadeInLeft">
                        <div class="left-inner-contact">
                            <div class="contact-title-tl">
                                <h1><?php echo $left_title; ?></h1>
                                <p><?php echo $left_description; ?></p>
                            </div>

                            <div class="contact-info">
                                <p class="address"><span class="frm-icon"><i class="far fa-map-marker-alt"></i></span><a href="#"> <?php echo $address; ?></a></p>
                                <p><span class="frm-icon"><i class="fas fa-envelope"></i></span><a href="http://contactatinfo.com"><?php echo $email; ?></a></p>
                                <p><span class="frm-icon"><i class="fas fa-phone-alt"></i></span><?php echo $phone_number; ?></p>
                            </div>
                        </div>
                    </div>
                    <div class="right-side-contact">
                        <div class="contact-form-inner wow animate__fadeInRight">
                            <?php echo do_shortcode($contact_form_shortcode); ?>
                        </div>
                    </div>
                    
                </div> <!-- Closing contact-container -->
            </div>
        </div>
    </body>
    </html>


    <?php get_footer(); ?>
