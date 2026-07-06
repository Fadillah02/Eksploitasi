#Requires -Version 5.1
<#
.SYNOPSIS
    Installed Software GUI
.DESCRIPTION
    Lihat semua software yang terinstall
.EXAMPLE
    .\installed-software.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Installed Software - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "INSTALLED SOFTWARE"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$refreshBtn = New-Object System.Windows.Forms.Button
$refreshBtn.Text = "REFRESH"
$refreshBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$refreshBtn.Size = New-Object System.Drawing.Size(150, 35)
$refreshBtn.Location = New-Object System.Drawing.Point(20, 60)
$refreshBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$refreshBtn.ForeColor = [System.Drawing.Color]::White
$refreshBtn.FlatStyle = "Flat"
$form.Controls.Add($refreshBtn)

$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(760, 470)
$resultsListView.Location = New-Object System.Drawing.Point(20, 110)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

$resultsListView.Columns.Add("Name", 300)
$resultsListView.Columns.Add("Version", 150)
$resultsListView.Columns.Add("Publisher", 300)

$refreshBtn.Add_Click({
    $resultsListView.Items.Clear()
    
    try {
        $software = Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* |
            Select-Object DisplayName, DisplayVersion, Publisher |
            Where-Object { $_.DisplayName } |
            Sort-Object DisplayName
        
        foreach ($app in $software) {
            $item = New-Object System.Windows.Forms.ListViewItem($app.DisplayName)
            $item.SubItems.Add($app.DisplayVersion)
            $item.SubItems.Add($app.Publisher)
            $resultsListView.Items.Add($item)
        }
    } catch {
        $item = New-Object System.Windows.Forms.ListViewItem("Error")
        $item.SubItems.Add($_.Exception.Message)
        $item.ForeColor = [System.Drawing.Color]::Red
        $resultsListView.Items.Add($item)
    }
})

$refreshBtn.PerformClick()
$form.ShowDialog() | Out-Null
