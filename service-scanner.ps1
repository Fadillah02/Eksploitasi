#Requires -Version 5.1
<#
.SYNOPSIS
    Service Scanner GUI - Tanpa Install
.DESCRIPTION
    Scan Windows services
.EXAMPLE
    .\service-scanner.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Service Scanner - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "SERVICE SCANNER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$filterLabel = New-Object System.Windows.Forms.Label
$filterLabel.Text = "Filter:"
$filterLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$filterLabel.ForeColor = [System.Drawing.Color]::White
$filterLabel.Size = New-Object System.Drawing.Size(50, 25)
$filterLabel.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($filterLabel)

$filterTextBox = New-Object System.Windows.Forms.TextBox
$filterTextBox.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$filterTextBox.Size = New-Object System.Drawing.Size(300, 25)
$filterTextBox.Location = New-Object System.Drawing.Point(70, 60)
$form.Controls.Add($filterTextBox)

$loadBtn = New-Object System.Windows.Forms.Button
$loadBtn.Text = "LOAD SERVICES"
$loadBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$loadBtn.Size = New-Object System.Drawing.Size(150, 35)
$loadBtn.Location = New-Object System.Drawing.Point(20, 100)
$loadBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$loadBtn.ForeColor = [System.Drawing.Color]::White
$loadBtn.FlatStyle = "Flat"
$form.Controls.Add($loadBtn)

$startBtn = New-Object System.Windows.Forms.Button
$startBtn.Text = "START"
$startBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$startBtn.Size = New-Object System.Drawing.Size(100, 35)
$startBtn.Location = New-Object System.Drawing.Point(180, 100)
$startBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 153, 51)
$startBtn.ForeColor = [System.Drawing.Color]::White
$startBtn.FlatStyle = "Flat"
$form.Controls.Add($startBtn)

$stopBtn = New-Object System.Windows.Forms.Button
$stopBtn.Text = "STOP"
$stopBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$stopBtn.Size = New-Object System.Drawing.Size(100, 35)
$stopBtn.Location = New-Object System.Drawing.Point(290, 100)
$stopBtn.BackColor = [System.Drawing.Color]::FromArgb(200, 50, 50)
$stopBtn.ForeColor = [System.Drawing.Color]::White
$stopBtn.FlatStyle = "Flat"
$form.Controls.Add($stopBtn)

$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(760, 400)
$resultsListView.Location = New-Object System.Drawing.Point(20, 150)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

$resultsListView.Columns.Add("Name", 200)
$resultsListView.Columns.Add("Display Name", 250)
$resultsListView.Columns.Add("Status", 100)
$resultsListView.Columns.Add("Start Type", 100)

$loadBtn.Add_Click({
    $resultsListView.Items.Clear()
    $filter = $filterTextBox.Text
    
    $services = Get-Service | Where-Object { $_.DisplayName -like "*$filter*" -or $_.Name -like "*$filter*" }
    
    foreach ($service in $services) {
        $statusColor = switch ($service.Status) {
            "Running" { [System.Drawing.Color]::Lime }
            "Stopped" { [System.Drawing.Color]::Red }
            default { [System.Drawing.Color]::Yellow }
        }
        
        $item = New-Object System.Windows.Forms.ListViewItem($service.Name)
        $item.SubItems.Add($service.DisplayName)
        $item.SubItems.Add($service.Status.ToString())
        $item.SubItems.Add($service.StartType.ToString())
        $item.ForeColor = $statusColor
        $resultsListView.Items.Add($item)
    }
})

$startBtn.Add_Click({
    if ($resultsListView.SelectedItems.Count -gt 0) {
        $serviceName = $resultsListView.SelectedItems[0].Text
        Start-Service -Name $serviceName
        $loadBtn.PerformClick()
    }
})

$stopBtn.Add_Click({
    if ($resultsListView.SelectedItems.Count -gt 0) {
        $serviceName = $resultsListView.SelectedItems[0].Text
        Stop-Service -Name $serviceName -Force
        $loadBtn.PerformClick()
    }
})

$form.ShowDialog() | Out-Null
