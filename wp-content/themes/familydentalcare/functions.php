<?php
/**
 * familydentalcare functions and definitions
 *
 * @link https://developer.wordpress.org/themes/basics/theme-functions/
 *
 * @package familydentalcare
 */

if ( ! defined( '_S_VERSION' ) ) {
	// Replace the version number of the theme on each release.
	define( '_S_VERSION', '1.0.0' );
}

/**
 * Sets up theme defaults and registers support for various WordPress features.
 *
 * Note that this function is hooked into the after_setup_theme hook, which
 * runs before the init hook. The init hook is too late for some features, such
 * as indicating support for post thumbnails.
 */
function familydentalcare_setup() {
	/*
		* Make theme available for translation.
		* Translations can be filed in the /languages/ directory.
		* If you're building a theme based on familydentalcare, use a find and replace
		* to change 'familydentalcare' to the name of your theme in all the template files.
		*/
	load_theme_textdomain( 'familydentalcare', get_template_directory() . '/languages' );

	// Add default posts and comments RSS feed links to head.
	add_theme_support( 'automatic-feed-links' );

	/*
		* Let WordPress manage the document title.
		* By adding theme support, we declare that this theme does not use a
		* hard-coded <title> tag in the document head, and expect WordPress to
		* provide it for us.
		*/
	add_theme_support( 'title-tag' );

	/*
		* Enable support for Post Thumbnails on posts and pages.
		*
		* @link https://developer.wordpress.org/themes/functionality/featured-images-post-thumbnails/
		*/
	add_theme_support( 'post-thumbnails' );

	// This theme uses wp_nav_menu() in one location.
	register_nav_menus(
		array(
			'menu-1' => esc_html__( 'Primary', 'familydentalcare' ),
		)
	);

	/*
		* Switch default core markup for search form, comment form, and comments
		* to output valid HTML5.
		*/
	add_theme_support(
		'html5',
		array(
			'search-form',
			'comment-form',
			'comment-list',
			'gallery',
			'caption',
			'style',
			'script',
		)
	);

	// Set up the WordPress core custom background feature.
	add_theme_support(
		'custom-background',
		apply_filters(
			'familydentalcare_custom_background_args',
			array(
				'default-color' => 'ffffff',
				'default-image' => '',
			)
		)
	);

	// Add theme support for selective refresh for widgets.
	add_theme_support( 'customize-selective-refresh-widgets' );

	/**
	 * Add support for core custom logo.
	 *
	 * @link https://codex.wordpress.org/Theme_Logo
	 */
	add_theme_support(
		'custom-logo',
		array(
			'height'      => 250,
			'width'       => 250,
			'flex-width'  => true,
			'flex-height' => true,
		)
	);
}
add_action( 'after_setup_theme', 'familydentalcare_setup' );

/**
 * Set the content width in pixels, based on the theme's design and stylesheet.
 *
 * Priority 0 to make it available to lower priority callbacks.
 *
 * @global int $content_width
 */
function familydentalcare_content_width() {
	$GLOBALS['content_width'] = apply_filters( 'familydentalcare_content_width', 640 );
}
add_action( 'after_setup_theme', 'familydentalcare_content_width', 0 );

/**
 * Register widget area.
 *
 * @link https://developer.wordpress.org/themes/functionality/sidebars/#registering-a-sidebar
 */
function familydentalcare_widgets_init() {
	register_sidebar(
		array(
			'name'          => esc_html__( 'Sidebar', 'familydentalcare' ),
			'id'            => 'sidebar-1',
			'description'   => esc_html__( 'Add widgets here.', 'familydentalcare' ),
			'before_widget' => '<section id="%1$s" class="widget %2$s">',
			'after_widget'  => '</section>',
			'before_title'  => '<h2 class="widget-title">',
			'after_title'   => '</h2>',
		)
	);
}
add_action( 'widgets_init', 'familydentalcare_widgets_init' );


function familydentalcare_register_menus() {
    register_nav_menus(
        array(
            'header_menu' => __( 'Header Menu', 'familydentalcare' ),
        )
    );
}
add_action( 'init', 'familydentalcare_register_menus' );


/**
 * WP Bootstrap Navwalker
 * A custom WordPress nav walker class for Bootstrap 5
 */

class WP_Bootstrap_Navwalker extends Walker_Nav_Menu {

    function start_lvl(&$output, $depth = 0, $args = null) {
        $indent = str_repeat("\t", $depth);
        $submenu = ($depth > 0) ? ' sub-menu' : '';
        $output .= "\n$indent<ul class=\"dropdown-menu$submenu depth_$depth\">\n";
    }

    function start_el(&$output, $item, $depth = 0, $args = null, $id = 0) {
        $indent = ($depth) ? str_repeat("\t", $depth) : '';

        $li_classes = array('nav-item');
        $link_classes = array('nav-link');

        if ($args->walker->has_children) {
            $li_classes[]   = 'dropdown';
            $link_classes[] = 'dropdown-toggle';
        }

        if ($depth > 0) {
            $link_classes = array('dropdown-item');
        }

        $class_names = implode(' ', apply_filters('nav_menu_css_class', array_filter($li_classes), $item, $args));

        $output .= $indent . '<li class="' . $class_names . '">';

        $attributes = !empty($item->url)
            ? ' href="' . esc_attr($item->url) . '"'
            : '';

        if ($args->walker->has_children) {
            $attributes .= ' class="' . implode(' ', $link_classes) . '" data-bs-toggle="dropdown"';
        } else {
            $attributes .= ' class="' . implode(' ', $link_classes) . '"';
        }

        $item_output  = $args->before;
        $item_output .= '<a' . $attributes . '>';
        $item_output .= $args->link_before . esc_html($item->title) . $args->link_after;
        $item_output .= '</a>';
        $item_output .= $args->after;

        $output .= $item_output;
    }

    function end_el(&$output, $item, $depth = 0, $args = null) {
        $output .= "</li>\n";
    }

}

/**
 * Enqueue scripts and styles.
 */
function familydentalcare_scripts() {
	wp_enqueue_style( 'familydentalcare-style', get_stylesheet_uri(), array(), _S_VERSION );
	wp_style_add_data( 'familydentalcare-style', 'rtl', 'replace' );

	wp_enqueue_script( 'familydentalcare-navigation', get_template_directory_uri() . '/js/navigation.js', array(), _S_VERSION, true );

	if ( is_singular() && comments_open() && get_option( 'thread_comments' ) ) {
		wp_enqueue_script( 'comment-reply' );
	}
}
add_action( 'wp_enqueue_scripts', 'familydentalcare_scripts' );


function familydentalcare_new_script() {
	      // Icon Fonts
    wp_enqueue_style(
        'font-awesome',
        'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css',
        array(),
        null
    );

    wp_enqueue_style(
        'bootstrap-icons',
        'https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css',
        array(),
        null
    );

    // Libraries CSS
    wp_enqueue_style(
        'owl-carousel',
        get_template_directory_uri() . '/assets/lib/owlcarousel/assets/owl.carousel.min.css',
        array(),
        null
    );

    wp_enqueue_style(
        'animate-css',
        get_template_directory_uri() . '/assets/lib/animate/animate.min.css',
        array(),
        null
    );

    wp_enqueue_style(
        'tempusdominus-css',
        get_template_directory_uri() . '/assets/lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css',
        array(),
        null
    );

    wp_enqueue_style(
        'twentytwenty-css',
        get_template_directory_uri() . '/assets/lib/twentytwenty/twentytwenty.css',
        array(),
        null
    );

    // Bootstrap
    wp_enqueue_style(
        'bootstrap-css',
        get_template_directory_uri() . '/assets/css/bootstrap.min.css',
        array(),
        null
    );

    // Main Theme Style
    wp_enqueue_style(
        'style-css',
        get_template_directory_uri() . '/assets/css/style.css',
        array('bootstrap-css'),
        null
    );



	wp_enqueue_script('jquery-3-4-1', get_template_directory_uri() . '/assets/js/jquery-3.4.1.min.js', array(), null, true);

    wp_enqueue_script('bootstrap-bundle', get_template_directory_uri() . '/assets/js/bootstrap.bundle.min.js', array('jquery-3-4-1'), null, true);

    // Animation
    wp_enqueue_script('wow-js', get_template_directory_uri() . '/assets/js/wow.min.js', array('jquery-3-4-1'), null, true);
    wp_enqueue_script('easing-js', get_template_directory_uri() . '/assets/js/jquery.easing.min.js', array('jquery-3-4-1'), null, true);

    // Waypoints
    wp_enqueue_script('waypoints-js', get_template_directory_uri() . '/assets/js/waypoints.min.js', array('jquery-3-4-1'), null, true);

    // Carousel
    wp_enqueue_script('owl-carousel-js', get_template_directory_uri() . '/assets/js/owl.carousel.min.js', array('jquery-3-4-1'), null, true);

    // Moment & DateTime
    wp_enqueue_script('moment-js', get_template_directory_uri() . '/assets/js/moment.min.js', array(), null, true);
    wp_enqueue_script('moment-timezone-js', get_template_directory_uri() . '/assets/js/moment-timezone.min.js', array('moment-js'), null, true);
    wp_enqueue_script('tempusdominus-js', get_template_directory_uri() . '/assets/js/tempusdominus-bootstrap-4.min.js', array('jquery-3-4-1', 'moment-js'), null, true);

    // Twentytwenty Comparison Slider
    wp_enqueue_script('jquery-event-move', get_template_directory_uri() . '/assets/js/event.move.min.js', array('jquery-3-4-1'), null, true);

    // Your theme scripts (LAST)
    wp_enqueue_script('main-js', get_template_directory_uri() . '/assets/js/main.js', array('jquery-3-4-1'), _S_VERSION, true);

    wp_enqueue_script('custom-js', get_template_directory_uri() . '/assets/js/custom.js', array('main-js'), _S_VERSION, true);

}
add_action( 'wp_enqueue_scripts', 'familydentalcare_new_script' );



/**
 * Implement the Custom Header feature.
 */
require get_template_directory() . '/inc/custom-header.php';

/**
 * Custom template tags for this theme.
 */
require get_template_directory() . '/inc/template-tags.php';

/**
 * Functions which enhance the theme by hooking into WordPress.
 */
require get_template_directory() . '/inc/template-functions.php';

/**
 * Customizer additions.
 */
require get_template_directory() . '/inc/customizer.php';

/**
 * Load Jetpack compatibility file.
 */
if ( defined( 'JETPACK__VERSION' ) ) {
	require get_template_directory() . '/inc/jetpack.php';
}



function new_home_slider() {
	?>
    <!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Fullscreen Swiper Slider</title>

  <!-- Swiper CSS -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
  <!-- Fancybox CSS (optional if not used) -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fancyapps/ui@4.0/dist/fancybox.css" />

  <style>
    html, body {
      margin: 0;
      padding: 0;
      height: 100%;
      font-family: Arial, sans-serif;
      /*background-color: #000;*/
    }

    .swiper, .swiper-slide {
      width: 100vw;
      height: 100vh;
    }

    .slide-bg {
      width: 100%;
      height: 100%;
      background-size: cover;
      background-position: center;
      position: relative;
    }

    .slide-content {
      position: absolute;
      bottom: 60px;
      left: 60px;
      color: #000;
      z-index: 2;
      max-width: 600px;
      padding: 60px;
    }

    .slide-number {
      font-size: 30px;
      margin-bottom: 10px;
    }

    .slide-title {
      font-size: 48px;
      margin: 0 0 20px;
    }

    .slide-desc {
      font-size: 18px;
      margin-bottom: 30px;
    }

    .slide-btn {
      display: inline-block;
      padding: 12px 24px;
      background: #fff;
      color: #000;
      border-radius: 30px;
      text-decoration: none;
      font-weight: bold;
      transition: background 0.3s;
    }

    .slide-btn:hover {
      background: #ddd;
    }

    .swiper-button-next,
    .swiper-button-prev {
      color: #000;
      width: 50px;
      height: 50px;
    }

    .swiper-button-next::after,
    .swiper-button-prev::after {
      font-size: 24px;
    }
    .swiper-pagination {
      bottom: 20px !important;
    }

    .swiper-pagination-bullet {
      background: #fff;
      opacity: 0.5;
    }
    .swiper-pagination-bullet-active {
      opacity: 1;
    }

  </style>
</head>
<body>

  <div class="swiper">
    <div class="swiper-wrapper">
      <div class="swiper-slide">
        <div class="slide-bg" style="background-image: url('http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/sliderone.jpg');">
          <div class="slide-content">
            <!-- <div class="slide-number">01</div> -->
            <h2 class="slide-title">Dental Healing</h2>
            <h2 class="slide-desc">
             Let us do the billing so you can focus on the healing</h2>
            <a href="#" class="slide-btn">Watch Now</a>
          </div>
        </div>
      </div>
      <div class="swiper-slide">
        <div class="slide-bg" style="background-image: url('http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/banner4.png');">
          <div class="slide-content">
            <!-- <div class="slide-number">02</div> -->
            <h2 class="slide-title">Revenue Stability</h2>
            <p class="slide-desc">Stabilize Your Practice with <b>Proper Revenue Cycle Management</p>
            <a href="#" class="slide-btn">Watch Now</a>
          </div>
        </div> 
      </div>
    </div>

    <!-- Navigation Arrows -->
    <div class="swiper-button-next"></div>
    <div class="swiper-button-prev"></div>
    <div class="swiper-pagination"></div>

  </div>

  <!-- Swiper JS -->
  <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>

  <script>
    const swiper = new Swiper('.swiper', {
      direction: 'horizontal',
      loop: true,
      speed: 700,
      autoplay: true,
      navigation: {
        nextEl: '.swiper-button-next',
        prevEl: '.swiper-button-prev',
      },
      pagination: {
        el: '.swiper-pagination',
        clickable: true,
      },

    });
  </script>

</body>
</html>
<?php
}
add_shortcode('home_slider', 'new_home_slider');
