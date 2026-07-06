#Requires -Version 5.1
<#
.SYNOPSIS
    Registry Browser GUI
.DESCRIPTION
    Browse Windows Registry
.EXAMPLE
    .\registry-browser.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Registry Browser - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "REGISTRY BROWSER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$pathLabel = New-Object System.Windows.Forms.Label
$pathLabel.Text = "Registry Path:"
$pathLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$pathLabel.ForeColor = [System.Drawing.Color]::White
$pathLabel.Size = New-Object System.Drawing.Size(100, 25)
$pathLabel.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($pathLabel)

$pathTextBox = New-Object System.Windows.Forms.TextBox
$pathTextBox.Font = New-Object System.Drawing.Font("Consolas", 10)
$pathTextBox.Size = New-Object System.Drawing.Size(500, 25)
$pathTextBox.Location = New-Object System.Drawing.Point(120, 60)
$pathTextBox.Text = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion"
$form.Controls.Add($pathTextBox)

$browseBtn = New-Object System.Windows.Forms.Button
$browseBtn.Text = "BROWSE"
$browseBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$browseBtn.Size = New-Object System.Drawing.Size(120, 30)
$browseBtn.Location = New-Object System.Drawing.Point(630, 58)
$browseBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$browseBtn.ForeColor = [System.Drawing.Color]::White
$browseBtn.FlatStyle = "Flat"
$form.Controls.Add($browseBtn)

$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(760, 430)
$resultsListView.Location = New-Object System.Drawing.Point(20, 100)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

$resultsListView.Columns.Add("Name", 300)
$resultsListView.Columns.Add("Value", 300)
$resultsListView.Columns.Add("Type", 150)

$browseBtn.Add_Click({
    $resultsListView.Items.Clear()
    try {
        $items = Get-ItemProperty -Path $pathTextBox.Text -ErrorAction Stop
        $items.PSObject.Properties | Where-Object { $_.Name -notlike "PS*" } | ForEach-Object {
            $item = New-Object System.Windows.Forms.ListViewItem($_.Name)
            $item.SubItems.Add($_.Value.ToString())
            $item.SubItems.Add($_.MemberType.ToString())
            $resultsListView.Items.Add($item)
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error: $($_.Exception.Message)", "Error")
    }
})

$form.ShowDialog() | Out-Null
