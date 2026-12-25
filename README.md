# Uusaastaviktoriin

Estonian New Year quiz for a big screen, with phone answering by QR code, Eurovision rounds and a midnight countdown.
It is separate from the Christmas quiz and gets its own address.

## Put it online (GitHub Pages)

- Windows: open PowerShell in this folder and run `pwsh -ExecutionPolicy Bypass -File .\deploy.ps1`
- macOS / Linux: `./deploy.sh`

The script creates a public repository called `uusaastaviktoriin`, pushes these files and turns on GitHub Pages.
The address will be `https://YOURNAME.github.io/uusaastaviktoriin/`. Run the script again to publish an updated version.

## On the night

1. Open the address on the computer connected to the big screen and choose "Telefoniga (QR)".
2. Everyone scans the code. For your own remote control, tap "Mängujuhi pult telefonis" and scan that code with your phone only.
3. The game opens with the rules, one practice question and a short questionnaire.
4. Half-way through, the tapping race starts by itself after the scoreboard.
5. At the end the results are revealed from last place to first.

## Midnight

The header shows the time left until midnight. In the last 60 seconds a full-screen countdown takes over, and at 00:00 the fireworks start.
"Näita kesköö loendurit" on the start screen opens the countdown at any time.

To rehearse the countdown, add `?mid=90` to the address: it then pretends midnight is 90 seconds away.

The clock is the big-screen computer's own clock, so check it is set correctly.
