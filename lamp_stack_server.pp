# lamp_stack_server.pp
# Puppet manifest to configure a LAMP stack: Apache, PHP, and MariaDB

# 1. Install Apache
package { 'apache2':
  ensure => installed,
}

# 2. Install PHP and modules
package { 'php':
  ensure  => installed,
  require => Package['apache2'],
}

package { 'libapache2-mod-php':
  ensure  => installed,
  require => Package['apache2'],
}

package { 'php-cli':
  ensure  => installed,
  require => Package['apache2'],
}

package { 'php-mysql':
  ensure  => installed,
  require => Package['apache2'],
}

# 3. Start and enable Apache service
service { 'apache2':
  ensure => running,
  enable => true,
  require => [
    Package['apache2'],
    Package['php'],
    Package['libapache2-mod-php'],
    Package['php-cli'],
    Package['php-mysql'],
  ],
}

# 4. Add phpinfo.php file
file { '/var/www/html/phpinfo.php':
  source  => '/home/tristan15432/tt_inet4031_puppet_lab9/phpinfo.php',
  notify  => Service['apache2'],
  require => Package['apache2'],
}

# 5. Install MariaDB server
package { 'mariadb-server':
  ensure => installed,
}

service { 'mariadb':
  ensure  => running,
  enable  => true,
  require => Package['mariadb-server'],
}
