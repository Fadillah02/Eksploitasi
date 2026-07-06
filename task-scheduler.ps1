#Requires -Version 5.1
<#
.SYNOPSIS
    Task Scheduler GUI
.DESCRIPTION
    Manage scheduled tasks
.EXAMPLE
    .\task-scheduler.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Task Scheduler - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "TASK SCHEDULER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$loadBtn = New-Object System.Windows.Forms.Button
$loadBtn.Text = "LOAD TASKS"
$loadBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$loadBtn.Size = New-Object System.Drawing.Size(150, 35)
$loadBtn.Location = New-Object System.Drawing.Point(20, 60)
$loadBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$loadBtn.ForeColor = [System.Drawing.Color]::White
$loadBtn.FlatStyle = "Flat"
$form.Controls.Add($loadBtn)

$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(760, 430)
$resultsListView.Location = New-Object System.Drawing.Point(20, 110)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

$resultsListView.Columns.Add("Task Name", 250)
$resultsListView.Columns.Add("State", 100)
$resultsListView.Columns.Add("Last Run", 150)
$resultsListView.Columns.Add("Next Run", 150)

$loadBtn.Add_Click({
    $resultsListView.Items.Clear()
    Get-ScheduledTask | Where-Object { $_.State -ne "Disabled" } | Select-Object -First 30 | ForEach-Object {
        $info = Get-ScheduledTaskInfo -TaskName $_.TaskName -ErrorAction SilentlyContinue
        $item = New-Object System.Windows.Forms.ListViewItem($_.TaskName)
        $item.SubItems.Add($_.State.ToString())
        $item.SubItems.Add($info.LastRunTime.ToString())
        $item.SubItems.Add($info.NextRunTime.ToString())
        $resultsListView.Items.Add($item)
    }
})

$form.ShowDialog() | Out-Null
