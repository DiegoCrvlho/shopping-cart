class ShoppingcartController < ApplicationController
  def index
    @categories = get_response("https://fakestoreapi.com/products/categories")
                    .prepend("All Categories")

    @products = get_response("https://fakestoreapi.com/products")
  end

  # Método genérico para fazer requisições HTTP e retornar JSON já parseado
  def get_response(url)
    response = HTTParty.get(url)
    response.success? ? response.parsed_response : []
  end

  def product_list
    category_name = params[:category]

    url =
      if category_name == "All Categories"
        "https://fakestoreapi.com/products"
      else
        encoded = category_name.gsub("'", "%27").gsub(" ", "%20")
        "https://fakestoreapi.com/products/category/#{encoded}"
      end

    @products = get_response(url)

    respond_to do |format|
      format.js   # ⚠️ importante para funcionar com AJAX
    end
  end

  def add_cart
  @product = get_response("https://fakestoreapi.com/products/#{params[:product_id]}")

  respond_to do |format|
    format.js   # responde ao AJAX
    format.html { head :no_content }  # evita UnknownFormat
    format.js { Rails.logger.info "=== CHAMOU O JS ===" }
  end
end


end
