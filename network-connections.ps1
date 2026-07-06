#Requires -Version 5.1
<#
.SYNOPSIS
    Network Connections GUI
.DESCRIPTION
    Lihat semua koneksi jaringan
.EXAMPLE
    .\network-connections.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Network Connections - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "NETWORK CONNECTIONS"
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

$resultsListView.Columns.Add("Protocol", 80)
$resultsListView.Columns.Add("Local Address", 150)
$resultsListView.Columns.Add("Local Port", 100)
$resultsListView.Columns.Add("Remote Address", 150)
$resultsListView.Columns.Add("Remote Port", 100)
$resultsListView.Columns.Add("State", 100)
$resultsListView.Columns.Add("PID", 80)

$refreshBtn.Add_Click({
    $resultsListView.Items.Clear()
    
    try {
        $connections = Get-NetTCPConnection -ErrorAction SilentlyContinue
        
        foreach ($conn in $connections) {
            $item = New-Object System.Windows.Forms.ListViewItem($conn.Protocol)
            $item.SubItems.Add($conn.LocalAddress)
            $item.SubItems.Add($conn.LocalPort.ToString())
            $item.SubItems.Add($conn.RemoteAddress)
            $item.SubItems.Add($conn.RemotePort.ToString())
            $item.SubItems.Add($conn.State.ToString())
            $item.SubItems.Add($conn.OwningProcess.ToString())
            
            switch ($conn.State) {
                "Listen" { $item.ForeColor = [System.Drawing.Color]::Yellow }
                "Established" { $item.ForeColor = [System.Drawing.Color]::Lime }
                "TimeWait" { $item.ForeColor = [System.Drawing.Color]::Gray }
                default { $item.ForeColor = [System.Drawing.Color]::White }
            }
            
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
