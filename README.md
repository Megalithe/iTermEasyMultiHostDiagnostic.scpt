# iTermEasyMultiHostDiagnostic.scpt
Requires https://iterm2.com/

This is an AppleScript that automates SSH connections to multiple servers using iTerm on macOS. Here's what it does:
Main Purpose: Creates a multi-pane iTerm window to simultaneously SSH into 6 different hosts ("Host1" through "Host6").
Step-by-step breakdown:

Setup: Launches iTerm and creates a new terminal window with specific dimensions (244 columns x 73 rows)
Pane Layout:

Splits the terminal horizontally (Cmd+Shift+D)
Creates vertical splits in each half to accommodate 6 hosts total
Arranges 3 hosts in the top half and 3 in the bottom half


SSH Connections: Loops through the hostname list and executes ssh commands to connect to each host in its respective pane
Shared Input Mode:

Enables iTerm's "Send Input to All Panes" feature (Cmd+Shift+I)
Shows a dialog warning that keystrokes will be sent to all panes for 30 seconds
Useful for entering LDAP passwords across all connections simultaneously


Log Management Options: Presents three choices:

Tail Tomcat Logs: Runs sudo tail -f /var/log/tomcat6/catalina.out to monitor live logs
View Tomcat Logs: Opens the log file in view mode
