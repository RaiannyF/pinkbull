defmodule RumblWeb.UserController do
  use RumblWeb, :controller

  alias Rumbl.Accounts
  alias Rumbl.Accounts.User

  plug :authorize_user when action in [:edit, :update]

  def index(conn, _params) do
    users = Accounts.list_users()
    render(conn, :index, users: users)
  end

  def show(conn, %{"id" => id}) do
    user = Accounts.get_user(id)
    render(conn, :show, user: user)
  end

  def new(conn, _params) do
    changeset = Accounts.change_registration(%User{})
    render(conn, :new, changeset: changeset)
  end

  def create(conn, %{"user" => user_params}) do
    case Accounts.register_user(user_params) do
      {:ok, user} ->
        conn
        |> put_flash(:info, "User created successfully.")
        |> redirect(to: ~p"/users/#{user.id}")

      {:error, changeset} ->
        render(conn, :new, changeset: changeset, status: :unprocessable_entity)
    end
  end

  def edit(conn, %{"id" => id}) do
    user = Accounts.get_user(id)
    changeset = Accounts.change_registration(user)
    render(conn, :edit, changeset: changeset, user: user)
  end

  def update(conn, %{"id" => id, "user" => user_params}) do
    user = Accounts.get_user(id)

    case Accounts.update_user(user, user_params) do
      {:ok, user} ->
        conn
        |> put_flash(:info, "User updated successfully.")
        |> redirect(to: ~p"/users/#{user.id}")

      {:error, changeset} ->
        render(conn, :edit, changeset: changeset, user: user, status: :unprocessable_entity)
    end
  end

  defp authorize_user(conn, _opts) do
    current_user = conn.assigns[:current_user]
    requested_id = conn.params["id"]

    if current_user && requested_id == to_string(current_user.id) do
      conn
    else
      conn
      |> put_flash(:error, "You cannot edit other users")
      |> redirect(to: ~p"/")
      |> halt()
    end
  end
end
