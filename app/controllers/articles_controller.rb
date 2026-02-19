class ArticlesController < ApplicationController
  before_action :set_article, only: %i[ show update destroy ]

  # GET /articles
  def index
    @articles = Article.includes(:author).all
    render json: @articles.as_json(include: :author)
  end

  # GET /articles/:id
  def show
    render json: @article.as_json(include: :author)
  end

  # POST /articles
  def create
    @article = Article.new(article_params)

    if @article.save
      render json: @article.as_json(include: :author), status: :created
    else
      render json: { errors: @article.errors }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /articles/:id
  def update
    if @article.update(article_params)
      render json: @article.as_json(include: :author)
    else
      render json: { errors: @article.errors }, status: :unprocessable_entity
    end
  end

  # DELETE /articles/:id
  def destroy
    @article.destroy!
    head :no_content
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :content, :published_at, :author_id)
  end
end
