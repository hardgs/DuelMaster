-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90452877, "Kozmojo", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Kozmo\" monster you control; destroy it, and if you do, banish 1 card your opponent controls or in their Graveyard.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "kozmo" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
