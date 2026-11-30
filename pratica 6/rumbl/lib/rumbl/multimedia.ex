defmodule Rumbl.Multimedia do
  alias Rumbl.Repo
  alias Rumbl.Multimedia.Video

  def list_videos do
    Repo.all(Video)
  end

  def get_video(id) do
    Repo.get!(Video, id)
  end
end