LAMP Stack Puppet Manifest
Description
This repository contains a Puppet manifest used to automate the deployment of a LAMP stack (Apache, PHP, and MariaDB) along with basic system configuration tasks.
It is designed for learning purposes and to demonstrate infrastructure automation.
Features
Installs Apache web server
Installs PHP and required modules for web functionality
Installs and enables MariaDB database server
Ensures all services are running and enabled at startup
Deploys a phpinfo.php file to verify PHP is working
Creates system groups:
group01
group02
Creates multiple users with assigned groups and shells
Generates a sample file at /tmp/hello.txt
Files
lamp_stack_server.pp – Main Puppet manifest
phpinfo.php – PHP test file
README.md – Project documentation
Usage
Run the Puppet manifest using root or sudo privileges to apply the configuration to your system.
This will automatically:
Install required packages
Configure services
Create users and groups
Deploy necessary files
Notes
Intended for Debian/Ubuntu-based systems
The file path for phpinfo.php may need to be adjusted depending on your environment
Passwords included are encrypted and intended for lab use only
Purpose
This project demonstrates how Puppet can be used to:
Automate server setup
Enforce consistent system configurations
Enable repeatable infrastructure deployment
