class AuthorsController < ApplicationController
  before_action :set_author, only: %i[ show update destroy ]

  # GET /authors
  def index
    @authors = Author.includes(:articles).all
    render json: @authors.as_json(include: :articles)
  end

  # GET /authors/:id
  def show
    render json: @author.as_json(include: :articles)
  end

  # POST /authors
  def create
    @author = Author.new(author_params)

    if @author.save
      render json: @author, status: :created
    else
      render json: { errors: @author.errors }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /authors/:id
  def update
    if @author.update(author_params)
      render json: @author
    else
      render json: { errors: @author.errors }, status: :unprocessable_entity
    end
  end

  # DELETE /authors/:id
  def destroy
    @author.destroy!
    head :no_content
  end

  private

  def set_author
    @author = Author.find(params[:id])
  end

  def author_params
    params.require(:author).permit(:name, :email, :bio)
  end
end
