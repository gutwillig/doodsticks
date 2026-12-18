// Store config. This is the only file you need to edit to change products or checkout links.
//
// stripeLink: paste the Stripe Payment Link for each product (Stripe Dashboard → Payment Links → New).
//   Use a test-mode link (https://buy.stripe.com/test_...) while trying it out, then swap in the live one.
//   While a link is empty, the button shows "Coming soon" and can't be clicked.
// photo: path to a background-removed PNG in images/products/. Leave empty to hide the photo box.
window.DOOD_CONFIG = {
  products: [
    {
      id: "matchbox",
      name: "Dood Sticks Matchbox",
      blurb: "One pack of 3-inch post-poop matches.",
      price: "$5.99",
      photo: "images/products/matchbox.png",
      stripeLink: "https://buy.stripe.com/test_bJedR835w0tEfvX0KH5c402"
    },
    {
      id: "match-stash",
      name: "Dood Sticks + Match Stash",
      blurb: "A pack plus our ceramic match stash, so the bathroom always has backup.",
      price: "$14.99",
      photo: "images/products/match-stash.png",
      stripeLink: "https://buy.stripe.com/test_aFa4gyaxY7W66Zrdxt5c401"
    },
    {
      id: "fam-pack",
      name: "Fam Pack",
      blurb: "One for the bathroom, one for the car, one for your buddy's place.",
      price: "$19.99",
      photo: "images/products/fam-pack.png",
      stripeLink: "https://buy.stripe.com/test_eVq14m7lMccmcjLdxt5c400"
    }
  ]
};
