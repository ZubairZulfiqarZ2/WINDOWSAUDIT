<?php
/**
 * This function is called on installation and is used to create database schema for the plugin
 */
function extension_install_windowsaudit()
{
    $commonObject = new ExtensionCommon;

    $commonObject->sqlQuery("CREATE TABLE IF NOT EXISTS `windowsaudit` (
        `ID` INT(11) NOT NULL AUTO_INCREMENT,
        `HARDWARE_ID` INT(11) NOT NULL,
        `OFFICE` VARCHAR(255) DEFAULT NULL,
        `OFFICEVERS` VARCHAR(50) DEFAULT NULL,
        `WINDOWS` VARCHAR(255) DEFAULT NULL,
        `STATUS` VARCHAR(255) DEFAULT NULL,
        PRIMARY KEY (`ID`, `HARDWARE_ID`)
      ) ENGINE=INNODB;");
}

/**
 * This function is called on removal and is used to destroy database schema for the plugin
 */
function extension_delete_windowsaudit()
{
    $commonObject = new ExtensionCommon;
    $commonObject->sqlQuery("DROP TABLE `windowsaudit`;");
}

/**
 * This function is called on plugin upgrade
 */
function extension_upgrade_windowsaudit()
{
    // Placeholder for future upgrades
}
?>