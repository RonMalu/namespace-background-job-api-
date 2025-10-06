class Api::V1::ProductsController < ApplicationController
  def index
    products = Product.all

    HardWorker.perform_async("Leon",5)
    SuperWorker.perform_async(5)

    render json: products
  end 

  def create
     product = Product.new(
      name: params[:name],
      price: params[:price]
      

    )


    if product.save
      render json: product, status: :created
    else 
      render json: product.errors, status: :unprocessable_entity
    end 

  end 
end
