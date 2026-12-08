-- MeetingBar's Join hook. Deliberately ignore all Calendar data.
on meetingStart(eventId, eventTitle, allDay, startsAt, endsAt, eventLocation, recurring, attendeeCount, meetingURL, meetingService, meetingNotes, calendarName, calendarSource, attendees)
	my openBearings()
end meetingStart

on run
	my openBearings()
end run

on openBearings()
	set homePath to POSIX path of (path to home folder)
	set userApp to homePath & "Applications/Bearings.app"
	set systemApp to "/Applications/Bearings.app"
	set launchMatchingApp to "for app do; id=$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' \"$app/Contents/Info.plist\" 2>/dev/null) || continue; if [ \"$id\" = com.terreaux.bearings ] && /usr/bin/open -a \"$app\"; then exit 0; fi; done; /usr/bin/open -b com.terreaux.bearings"
	do shell script "/bin/sh -c " & quoted form of launchMatchingApp & " bearings-join " & quoted form of userApp & " " & quoted form of systemApp
end openBearings
