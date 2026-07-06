#Requires -Version 5.1
<#
.SYNOPSIS
    Payload Generator GUI
.DESCRIPTION
    Generate various payloads
.EXAMPLE
    .\payload-generator.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Payload Generator - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "PAYLOAD GENERATOR"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$outputTextBox = New-Object System.Windows.Forms.TextBox
$outputTextBox.Font = New-Object System.Drawing.Font("Consolas", 9)
$outputTextBox.Size = New-Object System.Drawing.Size(760, 480)
$outputTextBox.Location = New-Object System.Drawing.Point(20, 60)
$outputTextBox.Multiline = $true
$outputTextBox.ScrollBars = "Both"
$outputTextBox.ReadOnly = $true
$outputTextBox.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$outputTextBox.ForeColor = [System.Drawing.Color]::Lime
$form.Controls.Add($outputTextBox)

$outputTextBox.AppendText("=== PAYLOAD TYPES ===`r`n`r`n")
$outputTextBox.AppendText("Windows:`r`n")
$outputTextBox.AppendText("  - windows/meterpreter/reverse_tcp`r`n")
$outputTextBox.AppendText("  - windows/shell/reverse_tcp`r`n`r`n")
$outputTextBox.AppendText("Linux:`r`n")
$outputTextBox.AppendText("  - linux/x86/meterpreter/reverse_tcp`r`n`r`n")
$outputTextBox.AppendText("Android:`r`n")
$outputTextBox.AppendText("  - android/meterpreter/reverse_tcp`r`n")

$form.ShowDialog() | Out-Null
