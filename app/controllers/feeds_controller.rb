class FeedsController < ApplicationController
  def index
    @feeds = Feed.includes(:feed_items).order(:category, :name)
    @categories = @feeds.map(&:category).uniq
    @unread_count = FeedItem.unread.count
  end

  def show
    @feed_items = @feeds.feed_itens.recenr.page(params[:page]).per(20)
  end

  def def(new)
    @feed = Feed.new
  end

  def created
    @feed = Feed.new(feed_params)

    if @feed.save
      @feed.fetch_and_update
      redirect_to feeds_path, notice: "feed adicionado com sucesso!"
    else
      render :new, status: :unprocessable_endity
    end
  end
end
