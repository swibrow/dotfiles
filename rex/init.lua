local shell = "com.superlogical.terminal.shell"

local function cwd()
  local p = rex.block.call("com.superlogical.terminal", "process", {})
  return p and p.foreground and p.foreground.cwd or nil
end

local function claude_split(direction, side)
  return function(ctx)
    rex.session.new_split{
      session_id = ctx.session_id,
      anchor_id = ctx.block_id,
      direction = direction,
      side = side,
      focus = true,
      layout = rex.layout.block{ flavor = shell, options = { command = { "mise", "exec", "--", "claude" }, cwd = cwd() } },
    }
  end
end

-- Popups run through a login shell so ~/.local/bin is on PATH.
local function popup(w, h, build)
  return function(ctx)
    rex.session.new_layer{
      session_id = ctx.session_id,
      bounds = { (1 - w) / 2, (1 - h) / 2, w, h },
      focus = true,
      layout = rex.layout.block{ flavor = shell, options = { command = build(ctx), cwd = cwd() } },
    }
  end
end

local home_host = "pitower-rex"

-- rex.server only knows hosts the client was connected to when the action
-- started, so the first press connects and the next one creates the session.
local function home_session(options)
  return function()
    local ok, server = pcall(rex.server, home_host)
    if not ok then
      rex.client.queue("client.host.connect", { host = home_host })
      return
    end
    local created = server.call("session.create", {
      initial_windows = { { layout = rex.layout.block{ flavor = shell, options = options } } },
    })
    rex.invoke("session.select", { session_id = created.session_id })
  end
end

rex.action{ name = "new_session", title = "New session on " .. home_host, run = home_session() }
rex.action{ name = "sandbox_session", title = "New session in an agent-sandbox pod",
  run = home_session{ command = { "rex-sandbox" } } }

rex.action{ name = "claude_right", title = "Claude in split right", run = claude_split("horizontal", "after") }
rex.action{ name = "claude_down", title = "Claude in split below", run = claude_split("vertical", "after") }
rex.action{ name = "sesh", title = "Jump to session / start one at a directory",
  run = popup(0.8, 0.7, function() return { "rex-sesh" } end) }
rex.action{ name = "new_worktree", title = "New worktree as a sibling of the repo",
  run = popup(0.6, 0.2, function() return { "rex-new-worktree", cwd() } end) }
rex.action{ name = "urls", title = "Open URLs from the current pane",
  run = popup(0.8, 0.6, function(ctx) return { "rex-urls", ctx.block_id } end) }
rex.action{ name = "rename_session", title = "Rename session (default: cwd basename)",
  run = popup(0.6, 0.2, function(ctx) return { "rex-rename-session", ctx.session_id, cwd() } end) }

rex.bind("ctrl+space>r", "client.config.reload")
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+space>shift+-", "pane.split", { direction = "down" })
rex.bind("ctrl+space>shift+t", "client.tab.new")

rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+space>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+t", "client.tab.new")

rex.bind("ctrl+space>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+space>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+space>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+space>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+space>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+space>shift+s", "client.settings")

rex.bind("ctrl+space>shift+v", "claude_right")
rex.bind("ctrl+space>shift+c", "claude_down")
rex.bind("ctrl+space>s", "sesh")
rex.bind("ctrl+space>shift+g", "new_worktree")
rex.bind("ctrl+space>u", "urls")
rex.bind("ctrl+space>.", "rename_session")
rex.bind("cmd+n", "new_session")
rex.bind("ctrl+space>n", "new_session")
rex.bind("ctrl+space>shift+n", "sandbox_session")
