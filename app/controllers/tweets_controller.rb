class TweetsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]
  
  def index
  end

  def new
    @tweet = Tweet.new
  end

  def create
    tweet = Tweet.new(tweet_params)
    if tweet.save!
      redirect_to :action => "visitor"
    else
      redirect_to :action => "visitor"
    end
  end

  def show
    @tweet = Tweet.find(params[:id])
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    tweet = Tweet.find(params[:id])
    if tweet.update(tweet_params)
      redirect_to :action => "visitor", :id => tweet.id
    else
      redirect_to :action => "visitor"
    end
  end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to action: :visitor
  end

  def create
    tweet = current_user.tweets.build(tweet_params)

    if tweet.save
      redirect_to tweets_visitor_path, status: :see_other  # ← ここだけ変更
    else
      render :new, status: :unprocessable_entity
    end
  end


  def Kahe
  end

  def visitor
      @tweets = Tweet.all
  end

  private
  def tweet_params
    params.require(:tweet).permit(:facility, :place, :genre, :day, :comment, :image)
  end
end
