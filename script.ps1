#Wait for 20 seconds before running script
Start-Sleep -Seconds 20

#Get the current date and time
$currentDate = Get-Date

$ServiceStatus = Get-Service -Name "Cisco Secure Client - AnyConnect VPN Agent” | Where-Object { $_.Status -ne "Running"}

#Output is as below
if($ServiceStatus)
{
Start-Service "Cisco Secure Client - AnyConnect VPN Agent” 
}
Restart-Service "Cisco Secure Client - AnyConnect VPN Agent” 

$result = "The service was restarted/started on error event at $currentDate and is" | Out-File -FilePath C:\Output.txt
$displayOutput = Get-Service -Name "Cisco Secure Client - AnyConnect VPN Agent" | Out-File -FilePath C:\Output.txt -Append

#Sends Output file to our email
$sendMailMessageSplat = @{
From = 'Name <mailid@gmail.com>'
To = 'Name <mailid@gmail.com>'
Subject = 'Cisco Service Status'
Body = 'Cisco VPN Service status is as attached in the output file. Kindly check.'
Attachments = 'C:\Output.txt' 
SmtpServer = 'mail.domainname.com.sa' 
}
Send-MailMessage @sendMailMessageSplat
