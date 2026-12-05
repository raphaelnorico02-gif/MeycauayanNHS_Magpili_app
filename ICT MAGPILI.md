# Meycauayan National High School — Senior High School Portal

A browser-based SHS portal prototype with separate page sections for the home screen, admin, teacher, and student areas.

## Run on Windows

1. Extract the ZIP file.
2. Open the extracted `SHS_Portal_Enhanced` folder.
3. Double-click **`run.bat`**.
4. Wait for the browser to open at the local portal address.
5. Keep the black terminal window open while using the portal. Press **Ctrl + C** in that window to stop it.

If double-clicking `run.bat` does not open the site:
- Right-click the folder and choose **Open in Terminal**.
- Run `powershell -ExecutionPolicy Bypass -File .\\run_server.ps1`.
- Or open the folder in VS Code and use the Live Server extension on `index.html`.

## Project files

- `index.html` — main portal shell and shared modals
- `pages/` — home, admin, teacher, and student page sections
- `assets/css/wireframe.css` — shared responsive visual theme
- `assets/js/app.js` — portal interactions and sample data
- `assets/js/page-loader.js` — loads the separate page sections
- `assets/images/` — school seal, DepEd logo, and campus hero image
- `run.bat` / `run_server.ps1` — Windows local-server launcher

## Important

- The school seal and DepEd logo were added from the images supplied with the project.
- The campus hero photo is an illustrative design image, not a verified photograph of the actual campus.
- The portal currently runs as a **front-end prototype** with sample/demo records. It does not yet have a secure database, real account registration, or production authentication. Do not enter real student information or passwords.
- Tailwind CSS and Google Fonts are loaded from online CDNs, so an internet connection is needed for those external styles and fonts. The local CSS and images remain in the project.
