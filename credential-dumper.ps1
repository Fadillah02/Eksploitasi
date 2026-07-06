#Requires -Version 5.1
<#
.SYNOPSIS
    Credential Dumper GUI
.DESCRIPTION
    Dump saved credentials
.EXAMPLE
    .\credential-dumper.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Credential Dumper - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "CREDENTIAL DUMPER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$dumpBtn = New-Object System.Windows.Forms.Button
$dumpBtn.Text = "DUMP CREDENTIALS"
$dumpBtn.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$dumpBtn.Size = New-Object System.Drawing.Size(250, 40)
$dumpBtn.Location = New-Object System.Drawing.Point(255, 60)
$dumpBtn.BackColor = [System.Drawing.Color]::FromArgb(200, 50, 50)
$dumpBtn.ForeColor = [System.Drawing.Color]::White
$dumpBtn.FlatStyle = "Flat"
$form.Controls.Add($dumpBtn)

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

$dumpBtn.Add_Click({
    $outputTextBox.Clear()
    $outputTextBox.AppendText("=== CREDENTIAL DUMPING ===`r`n`r`n")
    $outputTextBox.AppendText("This is a demo. Actual credential dumping requires:`r`n")
    $outputTextBox.AppendText("- Mimikatz`r`n")
    $outputTextBox.AppendText("- LaZagne`r`n")
    $outputTextBox.AppendText("- SharpDPAPI`r`n`r`n")
    $outputTextBox.AppendText("Saved credentials:`r`n")
    $outputTextBox.AppendText("(Use cmdkey /list to view)`r`n")
})

$form.ShowDialog() | Out-Null
