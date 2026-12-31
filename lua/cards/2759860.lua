-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2759860, "Graydle Impact", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can target 1 other \"Graydle\" card you control and 1 card your opponent controls; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { names = { "graydle" }, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your End Phase: You can add 1 \"Graydle\" card from your Deck to your hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "graydle" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
