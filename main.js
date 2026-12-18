// Renders the shop rows from config.js and points each button at its Stripe Payment Link.
(function () {
  var list = document.getElementById("products");
  var products = (window.DOOD_CONFIG && window.DOOD_CONFIG.products) || [];

  function el(tag, cls, text) {
    var node = document.createElement(tag);
    if (cls) node.className = cls;
    if (text) node.textContent = text;
    return node;
  }

  products.forEach(function (p) {
    var row = el("div", "product");
    row.id = "product-" + p.id;

    // Every row gets a photo slot so names line up; an empty one is just a spacer.
    var anyPhoto = products.some(function (q) { return q.photo; });
    if (anyPhoto) {
      var photo = el("div", "product-photo" + (p.photo ? "" : " product-photo--empty"));
      if (p.photo) {
        var img = el("img");
        img.src = p.photo;
        img.alt = p.name;
        img.loading = "lazy";
        photo.appendChild(img);
      }
      row.appendChild(photo);
    }

    var info = el("div", "product-info");
    info.appendChild(el("h3", null, p.name));
    info.appendChild(el("p", null, p.blurb));
    row.appendChild(info);

    var buy = el("div", "product-buy");
    buy.appendChild(el("div", "product-price", p.price));

    var btn = el("a", "btn");
    if (p.stripeLink) {
      btn.href = p.stripeLink;
      btn.textContent = "Buy now";
    } else {
      btn.textContent = "Coming soon";
      btn.setAttribute("aria-disabled", "true");
      btn.setAttribute("role", "link");
    }
    buy.appendChild(btn);
    row.appendChild(buy);

    list.appendChild(row);
  });
})();
