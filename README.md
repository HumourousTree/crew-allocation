# Crew Allocation

Reads the weekly Tanda roster PDF and fills in the Daily Crew Allocation sheet for every day, with breaks worked out from shift length. Runs in the browser. Staff names and rosters stay on the PC and are never uploaded.

## For the manager: first-time setup (work PC, Windows)
1. Download `Start-Crew-Allocation.bat` from this page (open it, then **Download raw file**) and put it on the Desktop.
2. If Windows warns about it: right-click the file, Properties, tick **Unblock**, OK. (Or "More info", then "Run anyway".)
3. Double-click it. It downloads the newest app, then opens it in the browser.
4. **Always start the app with this same shortcut**, so the saved days stay in the same place.

## Every week
1. Export the roster from Tanda as PDF (the "Rosters Overview" file).
2. Open the app, **1. Roster**, **Choose roster PDF**. The whole week loads.
3. When someone swaps, covers or can't work: **2. Changes** (paste the chat message, or use the quick boxes).
4. **3. Daily sheet**: check the warnings (for example a "Vacant" shift), then **Print this day** or **Print whole week**.
5. Press **Save backup** at the top now and then.

If a roster PDF will not read, open it, press Ctrl+A then Ctrl+C, and paste into the box on the Roster tab.

## Updates
Every time you double-click `Start-Crew-Allocation.bat` it fetches the latest version first. No internet means it opens the last saved copy. The version number shows next to the title in the app. After an update is pushed, GitHub can take up to about 5 minutes to serve it.

## For the person maintaining it
- The whole app is `index.html` (one file, no build step). Change it, bump `APP_VERSION` near the top of the second `<script>`, commit to `main`.
- `Start-Crew-Allocation.bat` has the download address on its `URL=` line. If the repo or owner name changes, change it there.
- Data lives in the browser's local storage (key `gyg_crew_allocation_v1`) and in backup files. Nothing is stored in this repo.
