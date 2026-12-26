# Dheebav Fashions Frontend

A static, multi-page storefront and admin interface built with semantic HTML, responsive CSS, and modular vanilla JavaScript. Deploy `frontend/` as the document root. No React, Node application, PHP, secrets, or database credentials are included in the browser frontend.

## Structure

- Storefront routes: `index.html`, `shop.html`, `product-detail.html`, `checkout.html`, `login.html`, `register.html`, `verify-otp.html`, and `profile.html`.
- Public information pages are in `pages/`.
- Admin pages are in `admin/`. Backend authorization remains mandatory; hidden UI is not access control.
- `assets/css/tailwind-input.css` is the Tailwind source entry. `assets/css/tailwind.css` is the generated stylesheet path used by pages. `assets/css/app.css` contains project design tokens, components, and responsive site styles.
- `assets/js/api/` holds public API configuration and the shared JSON client. `components/` and `forms/` hold shared browser behavior.

## Setup and CSS build

Serve this directory through a local static HTTP server. Do not open pages with `file://`; the browser needs HTTP for ES modules and fetch requests.

There are no Node project files or runtime requirements. To compile the Tailwind entry, provide the standalone Tailwind CLI executable at `tools/tailwindcss.exe` and run `powershell -ExecutionPolicy Bypass -File .\\build-css.ps1`. Or pass a path with `-TailwindCli`. The standalone executable is not bundled in this repository. `app.css` remains the editable project stylesheet; do not hand-edit `tailwind.css` after compiling.

## API configuration

Set `apiBaseUrl` in `assets/js/api/config.js` to the public HTTPS API origin for local preview and production. The config is visible to every visitor, so it must contain no credentials or secrets. Local development may use `http://localhost`. Requests use `fetch()` with JSON headers and cookie credentials.

No API contract was present in this repository. Catalog, cart, checkout, authentication, profile, admin data, and enquiry actions are therefore unavailable until documented endpoint paths, request formats, responses, and authentication behavior are supplied. No endpoint paths were invented.

## Deployment

Deploy the real HTML pages as a multi-page site and configure the host to serve `404.html` with a 404 status for unknown routes. `.htaccess` provides Apache 404 and cache header guidance. HTML and unversioned assets revalidate; versioned asset filenames can use long-lived immutable caching. Use HTTPS for the frontend and production API.

Privacy, shipping, returns, and terms pages contain confirmation notes. Replace them with approved business and legal content before public launch.
