<?php
/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the website, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * ABSPATH
 *
 * @link https://developer.wordpress.org/advanced-administration/wordpress/wp-config/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', 'familydentalcare' );

/** Database username */
define( 'DB_USER', 'root' );

/** Database password */
define( 'DB_PASSWORD', '' );

/** Database hostname */
define( 'DB_HOST', 'localhost' );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8mb4' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',         'C_j{.F=|MKbMP/DFB`<):[^<,2Rgfi4WE2iv`2M4pE~-Uku+GzBo0E=D0af0A!*l' );
define( 'SECURE_AUTH_KEY',  '!AY1)=ID),CNC[5Sop19&JO g30N3>Lk<d9Q4#NZ`##L-Ttny&Uz!|$Ne U?{;*l' );
define( 'LOGGED_IN_KEY',    'O_>Vm18D;IgpL AW/E(WBGd%Bn`I+g}>/|t<8n7AC9uicE])eZkDvk+:.n;WU`<3' );
define( 'NONCE_KEY',        '3&NBCpFeJP/%1&ge1V}zt(g:#@Z4GK@1h>w>9J=d@5!XXJJQ>lCBJ&bFhc+A*NkM' );
define( 'AUTH_SALT',        '<7Fmyj,M$u@_Z;m}WF}*egSL1Z6(b%gtyA0[c7TT6)|USnC5BHHc)=AI)rbLR/7Q' );
define( 'SECURE_AUTH_SALT', 'OKP`(3r9:3}Q}jyu>mm^c5$)x ~#Ge4phpi.17$%DOsUsI<! o+R6Y$O]bTdj.19' );
define( 'LOGGED_IN_SALT',   '5oyj-Big?Ksc}4[71i[7i.>BI[}uFL2X$w!j^,onfb?1 *:@yDx/o=JfTR4x(:M&' );
define( 'NONCE_SALT',       '!/oHvE<f8.N8k(MQrW0qmpUdM`LY_$hicTk}7tK!lPGk^&;@jx;e&87l;Uu15gXH' );

/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 *
 * At the installation time, database tables are created with the specified prefix.
 * Changing this value after WordPress is installed will make your site think
 * it has not been installed.
 *
 * @link https://developer.wordpress.org/advanced-administration/wordpress/wp-config/#table-prefix
 */
$table_prefix = 'wp_';

/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://developer.wordpress.org/advanced-administration/debug/debug-wordpress/
 */
define( 'WP_DEBUG', false );
define('FS_METHOD', 'direct');


/* Add any custom values between this line and the "stop editing" line. */


	
/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
