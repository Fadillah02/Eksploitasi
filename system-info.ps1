#Requires -Version 5.1
<#
.SYNOPSIS
    System Info Gathering GUI
.DESCRIPTION
    Gather comprehensive system information
.EXAMPLE
    .\system-info.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "System Info Gathering - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "SYSTEM INFO GATHERING"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$gatherBtn = New-Object System.Windows.Forms.Button
$gatherBtn.Text = "GATHER INFO"
$gatherBtn.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$gatherBtn.Size = New-Object System.Drawing.Size(200, 40)
$gatherBtn.Location = New-Object System.Drawing.Point(280, 60)
$gatherBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 153, 51)
$gatherBtn.ForeColor = [System.Drawing.Color]::White
$gatherBtn.FlatStyle = "Flat"
$form.Controls.Add($gatherBtn)

$outputTextBox = New-Object System.Windows.Forms.TextBox
$outputTextBox.Font = New-Object System.Drawing.Font("Consolas", 9)
$outputTextBox.Size = New-Object System.Drawing.Size(760, 430)
$outputTextBox.Location = New-Object System.Drawing.Point(20, 110)
$outputTextBox.Multiline = $true
$outputTextBox.ScrollBars = "Both"
$outputTextBox.ReadOnly = $true
$outputTextBox.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$outputTextBox.ForeColor = [System.Drawing.Color]::Lime
$form.Controls.Add($outputTextBox)

$gatherBtn.Add_Click({
    $outputTextBox.Clear()
    $outputTextBox.AppendText("=== SYSTEM INFORMATION ===`r`n`r`n")
    
    $outputTextBox.AppendText("Computer Name: $env:COMPUTERNAME`r`n")
    $outputTextBox.AppendText("Username: $env:USERNAME`r`n")
    $outputTextBox.AppendText("Domain: $env:USERDOMAIN`r`n")
    $outputTextBox.AppendText("OS: $([System.Environment]::OSVersion.VersionString)`r`n")
    $outputTextBox.AppendText("PS Version: $($PSVersionTable.PSVersion)`r`n")
    $outputTextBox.AppendText("Date: $(Get-Date)`r`n`r`n")
    
    $outputTextBox.AppendText("=== NETWORK ===`r`n")
    Get-NetIPAddress | ForEach-Object { $outputTextBox.AppendText("  $($_.InterfaceAlias): $($_.IPAddress)/$($_.PrefixLength)`r`n") }
    
    $outputTextBox.AppendText("`r`n=== HOTFIXES ===`r`n")
    Get-HotFix | Select-Object -First 5 | ForEach-Object { $outputTextBox.AppendText("  $($_.HotFixID) - $($_.InstalledOn)`r`n") }
})

$form.ShowDialog() | Out-Null
