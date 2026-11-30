defmodule Rumbl.Multimedia.Video do
  use Ecto.Schema

  schema "videos" do
    field :title, :string
    field :url, :string
  end
end