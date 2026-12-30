-- Migrated terminal bindings
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>r", "client.tab.rename")
rex.bind("ctrl+a>shift+r", "client.config.reload")
rex.bind("ctrl+a>w", "session.switch")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>s", "pane.split", { direction = "down" })
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>shift+h", "client.tab.previous")
rex.bind("ctrl+a>shift+l", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+a>l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+a>j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+a>k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>shift+s", "pane.move", { direction = "down" })
rex.bind("ctrl+a>g", "client.tab.new")
rex.bind("ctrl+a>ctrl+t", "client.tab.new")

for index = 1, 9 do
  rex.bind("ctrl+a>" .. index, "client.tab.goto", { index = index })
end

rex.bind("ctrl+a>left", "pane.focus.left")
rex.bind("ctrl+a>right", "pane.focus.right")
rex.bind("ctrl+a>up", "pane.focus.up")
rex.bind("ctrl+a>down", "pane.focus.down")

rex.bind("ctrl+a>f", "pane.new_floating")
rex.bind("ctrl+a>space", "client.palette.toggle")

rex.action{
  name = "session_goto_index",
  title = "Go to Session by Number",
  args = { index = "integer" },
  run = function(ctx, args)
    local result, err = rex.call("session.list")
    if result == nil then error(err, 0) end

    local session = result.sessions and result.sessions[args.index]
    if session == nil then
      error("No session at position " .. args.index, 0)
    end

    rex.client.queue("session.select", { session_id = session.session_id })
  end,
}

for index = 1, 9 do
  rex.bind("cmd+" .. index, "session_goto_index", { index = index })
end

require("rex-sessionizer").setup{
  work_dirs = {
    "~/Dev/mtsbank",
    "~/Dev/mtsbank/cd-debit-cards",
    "~/Dev/ump/savings-accounts",
    "~/Dev/ump/debit-cards",
  },
}
rex.bind("ctrl+a>o", "sessionizer")
