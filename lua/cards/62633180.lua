-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62633180, "Assault on GHQ", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster you control; destroy it, then send 2 cards from the top of your opponent's Deck to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 2, max = 2 } } })
    end,
  }
end)
