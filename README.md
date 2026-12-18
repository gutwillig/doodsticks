# Dood Sticks

Homepage for Dood Sticks, post-poop matches. It's a plain static site with no build step. The design comes from the "Black & Red" frames of the Dood Sticks Homepage design artifact.

## Files

- `index.html`: the page
- `styles.css`: styles (desktop, plus a mobile layout under 760px)
- `config.js`: **products, prices, photos and Stripe links. Edit this one.**
- `main.js`: builds the shop rows from `config.js`
- `images/products/`: web-size background-removed product photos used on the site
- `photos/originals/`: source photos (JPEGs converted from the camera raws)
- `photos/cutouts/`: full-size transparent PNGs, for sending out
- `scripts/remove-bg.sh` + `scripts/cutout.swift`: background removal (macOS built-in, nothing to install)

## Run it locally

```bash
python3 -m http.server 8000
```

Then open http://localhost:8000.

## Checkout (Stripe Payment Links)

Each product's button opens a Stripe Payment Link. There's no server or cart.

1. In the Stripe Dashboard, create a product for each item: Matchbox $5.99, Match Stash bundle $14.99, Fam Pack $19.99.
2. Create a Payment Link for each one. Under the link's options:
   - Let customers adjust quantity.
   - Collect shipping addresses (US only).
   - Add shipping rates. Payment Links can't make shipping free only above $35 across separate links, so pick a flat rate or free shipping per product.
   - Set the confirmation page to redirect back to the site if you like.
3. Paste each link into `stripeLink` in `config.js`. Use test-mode links (`https://buy.stripe.com/test_...`) first.

A button with no link shows "Coming soon" and can't be clicked.

## Product photos

```bash
scripts/remove-bg.sh
```

This cuts out every image in `photos/originals/` using macOS's built-in subject detection, the same feature as "Copy Subject" in Photos. It writes a full-size PNG to `photos/cutouts/` and a 400px web copy to `images/products/`. Then set `photo: "images/products/<name>.png"` for the product in `config.js`.
