defmodule PhoenixAppWeb.CounterLive do
  use PhoenixAppWeb, :live_view

  def mount(_params, _session, socket) do
    # socket.assigns.current_user |> dbg()
    socket
    |> assign(:number, 0)
    |> ok()
  end

  def handle_event("decrement", _params, socket) when socket.assigns.number == 0 do
    socket
    |> noreply()
  end

  def handle_event("decrement", _params, socket) when socket.assigns.number > 0 do
    socket
    |> assign(:number, socket.assigns.number - 1)
    |> noreply()
  end

  def handle_event("increment", _params, socket) do
    socket
    |> assign(:number, socket.assigns.number + 1)
    |> noreply()
  end

end
