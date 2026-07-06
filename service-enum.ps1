#Requires -Version 5.1
<#
.SYNOPSIS
    Service Enumeration GUI
.DESCRIPTION
    Enumerate running services
.EXAMPLE
    .\service-enum.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Service Enumeration - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "SERVICE ENUMERATION"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$enumBtn = New-Object System.Windows.Forms.Button
$enumBtn.Text = "ENUMERATE"
$enumBtn.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$enumBtn.Size = New-Object System.Drawing.Size(200, 40)
$enumBtn.Location = New-Object System.Drawing.Point(280, 60)
$enumBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$enumBtn.ForeColor = [System.Drawing.Color]::White
$enumBtn.FlatStyle = "Flat"
$form.Controls.Add($enumBtn)

$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(760, 430)
$resultsListView.Location = New-Object System.Drawing.Point(20, 110)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

$resultsListView.Columns.Add("Name", 200)
$resultsListView.Columns.Add("Status", 100)
$resultsListView.Columns.Add("Start Type", 100)
$resultsListView.Columns.Add("Path", 350)

$enumBtn.Add_Click({
    $resultsListView.Items.Clear()
    Get-CimInstance Win32_Service | Where-Object { $_.State -eq "Running" } | Select-Object -First 50 | ForEach-Object {
        $item = New-Object System.Windows.Forms.ListViewItem($_.Name)
        $item.SubItems.Add($_.State.ToString())
        $item.SubItems.Add($_.StartMode.ToString())
        $item.SubItems.Add($_.PathName)
        $resultsListView.Items.Add($item)
    }
})

$form.ShowDialog() | Out-Null
