# Dheebav Fashions Frontend

A static storefront and admin interface. Deploy `frontend/` as the document root. The storefront uses Tailwind utility classes and shared JavaScript for its header and footer. The storefront loads Tailwind from its browser CDN; serving these pages requires an internet connection for that stylesheet runtime.

## Structure

- `index.html` is the storefront home page.
- `pages/` contains public storefront pages, including `shop.html`.
- `assets/js/header.js` and `assets/js/footer.js` render shared storefront shell elements on the home, shop, and not-found pages.
- `assets/js/shop.js` renders the jewellery collection and handles search, category and price filters, wishlist, compare, cart, and quick view.
- `admin/` contains the separate admin interface. Backend authorization remains mandatory; hiding UI is not access control.
- `assets/css/tailwind-input.css` and `build-css.ps1` remain for the existing local Tailwind build workflow. The storefront pages added in this update use Tailwind utility classes directly. The shop colors were sampled from the supplied design PDF.

Serve this directory through a local static HTTP server. Do not open pages with `file://`; ES modules and API requests require HTTP.

## API and deployment

Set `apiBaseUrl` in `assets/js/api/config.js` to the public HTTPS API origin. This config is visible to every visitor and must contain no credentials. Catalog, cart, checkout, authentication, and admin data remain unavailable until documented API endpoints are supplied. Deploy the HTML pages as a multi-page site and configure the host to serve `404.html` with a 404 status.
