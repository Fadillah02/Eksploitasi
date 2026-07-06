#Requires -Version 5.1
<#
.SYNOPSIS
    Log Viewer GUI - Tanpa Install
.DESCRIPTION
    Lihat dan filter Windows Event Logs
.EXAMPLE
    .\log-viewer.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Create form
$form = New-Object System.Windows.Forms.Form
$form.Text = "Log Viewer - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(900, 650)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

# Title
$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "LOG VIEWER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(860, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

# Filter section
$filterGroupBox = New-Object System.Windows.Forms.GroupBox
$filterGroupBox.Text = "FILTER"
$filterGroupBox.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$filterGroupBox.ForeColor = [System.Drawing.Color]::White
$filterGroupBox.Size = New-Object System.Drawing.Size(860, 80)
$filterGroupBox.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($filterGroupBox)

$logLabel = New-Object System.Windows.Forms.Label
$logLabel.Text = "Log Name:"
$logLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$logLabel.ForeColor = [System.Drawing.Color]::White
$logLabel.Size = New-Object System.Drawing.Size(80, 25)
$logLabel.Location = New-Object System.Drawing.Point(10, 30)
$filterGroupBox.Controls.Add($logLabel)

$logComboBox = New-Object System.Windows.Forms.ComboBox
$logComboBox.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$logComboBox.Size = New-Object System.Drawing.Size(200, 25)
$logComboBox.Location = New-Object System.Drawing.Point(90, 30)
$logComboBox.DropDownStyle = "DropDownList"
$logComboBox.Items.AddRange(@("System", "Application", "Security", "Setup"))
$logComboBox.SelectedIndex = 0
$filterGroupBox.Controls.Add($logComboBox)

$levelLabel = New-Object System.Windows.Forms.Label
$levelLabel.Text = "Level:"
$levelLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$levelLabel.ForeColor = [System.Drawing.Color]::White
$levelLabel.Size = New-Object System.Drawing.Size(50, 25)
$levelLabel.Location = New-Object System.Drawing.Point(310, 30)
$filterGroupBox.Controls.Add($levelLabel)

$levelComboBox = New-Object System.Windows.Forms.ComboBox
$levelComboBox.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$levelComboBox.Size = New-Object System.Drawing.Size(120, 25)
$levelComboBox.Location = New-Object System.Drawing.Point(360, 30)
$levelComboBox.DropDownStyle = "DropDownList"
$levelComboBox.Items.AddRange(@("All", "Error", "Warning", "Information"))
$levelComboBox.SelectedIndex = 0
$filterGroupBox.Controls.Add($levelComboBox)

$countLabel = New-Object System.Windows.Forms.Label
$countLabel.Text = "Count:"
$countLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$countLabel.ForeColor = [System.Drawing.Color]::White
$countLabel.Size = New-Object System.Drawing.Size(50, 25)
$countLabel.Location = New-Object System.Drawing.Point(500, 30)
$filterGroupBox.Controls.Add($countLabel)

$countTextBox = New-Object System.Windows.Forms.TextBox
$countTextBox.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$countTextBox.Size = New-Object System.Drawing.Size(80, 25)
$countTextBox.Location = New-Object System.Drawing.Point(550, 30)
$countTextBox.Text = "100"
$filterGroupBox.Controls.Add($countTextBox)

$searchLabel = New-Object System.Windows.Forms.Label
$searchLabel.Text = "Search:"
$searchLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$searchLabel.ForeColor = [System.Drawing.Color]::White
$searchLabel.Size = New-Object System.Drawing.Size(60, 25)
$searchLabel.Location = New-Object System.Drawing.Point(650, 30)
$filterGroupBox.Controls.Add($searchLabel)

$searchTextBox = New-Object System.Windows.Forms.TextBox
$searchTextBox.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$searchTextBox.Size = New-Object System.Drawing.Size(190, 25)
$searchTextBox.Location = New-Object System.Drawing.Point(710, 30)
$filterGroupBox.Controls.Add($searchTextBox)

# Load button
$loadBtn = New-Object System.Windows.Forms.Button
$loadBtn.Text = "LOAD LOGS"
$loadBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$loadBtn.Size = New-Object System.Drawing.Size(200, 35)
$loadBtn.Location = New-Object System.Drawing.Point(20, 150)
$loadBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$loadBtn.ForeColor = [System.Drawing.Color]::White
$loadBtn.FlatStyle = "Flat"
$form.Controls.Add($loadBtn)

# Export button
$exportBtn = New-Object System.Windows.Forms.Button
$exportBtn.Text = "EXPORT CSV"
$exportBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$exportBtn.Size = New-Object System.Drawing.Size(150, 35)
$exportBtn.Location = New-Object System.Drawing.Point(230, 150)
$exportBtn.BackColor = [System.Drawing.Color]::FromArgb(100, 100, 100)
$exportBtn.ForeColor = [System.Drawing.Color]::White
$exportBtn.FlatStyle = "Flat"
$exportBtn.Enabled = $false
$form.Controls.Add($exportBtn)

# Status
$statusLabel = New-Object System.Windows.Forms.Label
$statusLabel.Text = "Ready"
$statusLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$statusLabel.ForeColor = [System.Drawing.Color]::Gray
$statusLabel.Size = New-Object System.Drawing.Size(480, 25)
$statusLabel.Location = New-Object System.Drawing.Point(400, 155)
$form.Controls.Add($statusLabel)

# Results ListView
$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(860, 380)
$resultsListView.Location = New-Object System.Drawing.Point(20, 200)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

# Add columns
$resultsListView.Columns.Add("Time", 150)
$resultsListView.Columns.Add("Level", 80)
$resultsListView.Columns.Add("Source", 150)
$resultsListView.Columns.Add("Event ID", 80)
$resultsListView.Columns.Add("Message", 380)

# Script variable for logs
$script:logs = @()

# Load logs
$loadBtn.Add_Click({
    $statusLabel.Text = "Loading logs..."
    $form.Refresh()
    
    $logName = $logComboBox.SelectedItem
    $level = $levelComboBox.SelectedItem
    $count = [int]$countTextBox.Text
    $search = $searchTextBox.Text
    
    $resultsListView.Items.Clear()
    $script:logs = @()
    
    try {
        # Build filter
        $filter = "*"
        if ($level -ne "All") {
            $filter = "*[$level]*"
        }
        
        # Get logs
        $logs = Get-WinEvent -LogName $logName -MaxEvents $count -FilterXPath "*[System[Level='$(
            switch ($level) {
                "Error" { "2" }
                "Warning" { "3" }
                "Information" { "4" }
                default { "1 or 2 or 3 or 4" }
            }
        )']]" -ErrorAction SilentlyContinue
        
        # Apply search filter
        if (-not [string]::IsNullOrEmpty($search)) {
            $logs = $logs | Where-Object { $_.Message -like "*$search*" -or $_.ProviderName -like "*$search*" }
        }
        
        # Add to ListView
        foreach ($log in $logs) {
            $levelText = switch ($log.Level) {
                1 { "Critical" }
                2 { "Error" }
                3 { "Warning" }
                4 { "Information" }
                5 { "Verbose" }
                default { "Unknown" }
            }
            
            $levelColor = switch ($log.Level) {
                1 { [System.Drawing.Color]::Red }
                2 { [System.Drawing.Color]::Orange }
                3 { [System.Drawing.Color]::Yellow }
                4 { [System.Drawing.Color]::Lime }
                default { [System.Drawing.Color]::White }
            }
            
            $item = New-Object System.Windows.Forms.ListViewItem($log.TimeCreated.ToString("yyyy-MM-dd HH:mm:ss"))
            $item.SubItems.Add($levelText)
            $item.SubItems.Add($log.ProviderName)
            $item.SubItems.Add($log.Id.ToString())
            $item.SubItems.Add($log.Message.Substring(0, [Math]::Min(100, $log.Message.Length)))
            $item.ForeColor = $levelColor
            $resultsListView.Items.Add($item)
            
            $script:logs += $log
        }
        
        $statusLabel.Text = "Loaded $($logs.Count) events"
        $exportBtn.Enabled = $true
    } catch {
        $statusLabel.Text = "Error: $($_.Exception.Message)"
    }
})

# Export button
$exportBtn.Add_Click({
    $saveDialog = New-Object System.Windows.Forms.SaveFileDialog
    $saveDialog.Filter = "CSV files (*.csv)|*.csv"
    $saveDialog.FileName = "logs-export.csv"
    
    if ($saveDialog.ShowDialog() -eq "OK") {
        $exportData = $script:logs | Select-Object TimeCreated, Level, ProviderName, Id, Message
        $exportData | Export-Csv -Path $saveDialog.FileName -NoTypeInformation
        [System.Windows.Forms.MessageBox]::Show("Logs exported to: $($saveDialog.FileName)", "Export Complete", "OK", "Information")
    }
})

# Show form
$form.ShowDialog() | Out-Null
