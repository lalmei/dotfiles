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
	do shell script "if test -d " & quoted form of userApp & "; then /usr/bin/open -a " & quoted form of userApp & "; elif test -d " & quoted form of systemApp & "; then /usr/bin/open -a " & quoted form of systemApp & "; else /usr/bin/open -b com.terreaux.bearings; fi"
end openBearings
