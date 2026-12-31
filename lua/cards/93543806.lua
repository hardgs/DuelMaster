-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93543806, "Chronomaly Sol Monolith", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Chronomaly\" monster you control; its Level becomes 6.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "chronomaly" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, value = 6, dur = "permanent" })
    end,
  }
end)
