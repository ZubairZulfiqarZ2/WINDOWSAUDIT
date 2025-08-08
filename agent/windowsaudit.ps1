# Windows Audit Registry Plugin for OCS Inventory NG
# Copyright (C) 2025 Zubair Zulfiqar
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License along
# with this program; if not, write to the Free Software Foundation, Inc.,
# 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.
#
# Script: Retrieve Windows registry audit information
# Version: 1.0
# Date: 07/28/2025
# Author: Zubair Zulfiqar

$registryPath = "HKLM:\SYSTEM\AUDIT"

# Initialize output XML
$outputXml = "<WINDOWSAUDIT>`n"

try {
    # Check if registry path exists
    if (Test-Path -Path $registryPath) {
        $auditKey = Get-ItemProperty -Path $registryPath -ErrorAction Stop

        # Validate registry values and provide defaults if null or empty
        $office = if ($null -eq $auditKey.OFFICE -or $auditKey.OFFICE -eq "") { "Not Found" } else { $auditKey.OFFICE }
        $officevers = if ($null -eq $auditKey.OFFICEVERS -or $auditKey.OFFICEVERS -eq "") { "Not Found" } else { $auditKey.OFFICEVERS }
        $windows = if ($null -eq $auditKey.WINDOWS -or $auditKey.WINDOWS -eq "") { "Not Found" } else { $auditKey.WINDOWS }

        # Sanitize output to prevent XML injection
        $office = $office -replace '[<>&]', ''
        $officevers = $officevers -replace '[<>&]', ''
        $windows = $windows -replace '[<>&]', ''

        $outputXml += "  <OFFICE>$office</OFFICE>`n"
        $outputXml += "  <OFFICEVERS>$officevers</OFFICEVERS>`n"
        $outputXml += "  <WINDOWS>$windows</WINDOWS>`n"
    } else {
        $outputXml += "  <STATUS>Registry path $registryPath does not exist</STATUS>`n"
    }
}
catch {
    $errorMessage = $_.Exception.Message -replace '[<>&]', ''
    $outputXml += "  <STATUS>Could not read registry key: $errorMessage</STATUS>`n"
}

$outputXml += "</WINDOWSAUDIT>"

Write-Output $outputXml