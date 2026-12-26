# Open Bearings from MeetingBar

Dotbot installs the Join script on Macs with MeetingBar. To install just this hook, run `sh config/meetingbar/install.sh` from the dotfiles checkout. It leaves an existing Join script alone.

On a new Mac, open **MeetingBar → Settings → Advanced**, enable the script that runs **when you join**, and use **Edit script** to paste the contents of `joinEventScript.applescript`. Save in the folder MeetingBar proposes, `~/Library/Application Scripts/leits.MeetingBar`. This registers the hook in MeetingBar. The before-event script and its Test button are separate.

Use Join on a calendar event with a meeting link to check it. Bearings opens without starting capture; the meeting link opens as usual. The script sends no event data to Bearings and does not match projects. To disable it, turn off the Join script toggle.
