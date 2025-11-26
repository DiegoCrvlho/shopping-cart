// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails

import "@hotwired/turbo-rails";
import "controllers";
// import $ from "jquery";

$(document).on("turbo:load", function (e) {
  changeCategory();
});

function changeCategory() {
  $(".category-dropdown").on("change", function (e) {
    var categoryName = $(this).val();

    $.ajax({
      url: "/shoppingcart/product_list",
      method: "get",
      data: {
        category: categoryName,
      },
    });
    e.stopImmediatePropagation();
  });
}
