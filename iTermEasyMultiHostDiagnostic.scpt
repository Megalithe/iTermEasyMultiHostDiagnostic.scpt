set hostnames to {"Host1", "Host2", "Host3", "Host4", "Host5", "Host6"}
launch "iTerm"
tell application "iTerm"
    activate
     
    -- ssh in split panes to my queue processor hosts
    set myterm to (make new terminal)
    tell myterm
        launch session "Default Session"
         
        -- make the display
        set number of columns to 244
        set number of rows to 73
         
        #Inform operator
        display dialog "iTerm will now ssh to all consumer webservers, please standby ........(do NOT press or click anything) If you see an Error - Check page for help"
         
        -- split horizontally
        tell i term application "System Events" to keystroke "D" using command down
        -- move to upper split
        tell i term application "System Events" to keystroke "[" using command down
         
        set num_hosts to count of hostnames
         
        repeat with n from 1 to num_hosts
            if n - 1 is num_hosts / 2 then
                -- move to lower split
                tell i term application "System Events" to keystroke "]" using command down
            else if n > 1 then
                -- split vertically
                tell i term application "System Events" to keystroke "d" using command down
            end if
            delay 1
            tell the current session to write text "ssh " & (item n of hostnames)
        end repeat
        delay 1
        tell myterm
            tell i term application "System Events" to keystroke "I" using command down
            tell i term application "System Events" to keystroke return
            delay 1
            display dialog "Key presses will be bound for 30 seconds if you are prompted for your LDAP Password - To turn off shared input press ⌘ + I NOTE SHARED KEYBOARD INPUT WILL WORK ON TABS USE" buttons {"Tail -f Tomcat Logs", "View Tomcat Logs", "Continue and unbind shared key"}
            set answer to button returned of result
            if answer is equal to "Tail -f Tomcat Logs" then
                tell the last session to write text "sudo tail -f /var/log/tomcat6/catalina.out"
                delay 30
                tell i term application "System Events" to keystroke "I" using command down
            else if answer is equal to "View Tomcat Logs" then
                tell the last session to write text "sudo view /var/log/tomcat6/catalina.out"
                delay 30
                tell i term application "System Events" to keystroke "I" using command down
            else if answer is equal to "Continue and unbind shared key" then
                tell i term application "System Events" to keystroke "I" using command down
            end if
        end tell
    end tell
end tell
