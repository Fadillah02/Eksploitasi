#Requires -Version 5.1
<#
.SYNOPSIS
    Process Explorer GUI
.DESCRIPTION
    Lihat detail processes
.EXAMPLE
    .\process-explorer.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Process Explorer - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "PROCESS EXPLORER"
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

$resultsListView.Columns.Add("Name", 150)
$resultsListView.Columns.Add("PID", 80)
$resultsListView.Columns.Add("CPU", 80)
$resultsListView.Columns.Add("RAM (MB)", 100)
$resultsListView.Columns.Add("Handles", 80)
$resultsListView.Columns.Add("Threads", 80)
$resultsListView.Columns.Add("Path", 260)

$refreshBtn.Add_Click({
    $resultsListView.Items.Clear()
    $processes = Get-Process | Sort-Object CPU -Descending
    
    foreach ($proc in $processes) {
        $item = New-Object System.Windows.Forms.ListViewItem($proc.Name)
        $item.SubItems.Add($proc.Id.ToString())
        $item.SubItems.Add([math]::Round($proc.CPU, 2).ToString())
        $item.SubItems.Add([math]::Round($proc.WorkingSet64 / 1MB, 2).ToString())
        $item.SubItems.Add($proc.HandleCount.ToString())
        $item.SubItems.Add($proc.Threads.Count.ToString())
        $item.SubItems.Add($(try { $proc.MainModule.FileName } catch { "N/A" }))
        $resultsListView.Items.Add($item)
    }
})

$refreshBtn.PerformClick()
$form.ShowDialog() | Out-Null
