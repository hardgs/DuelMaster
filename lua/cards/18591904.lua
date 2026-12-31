-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18591904, "Final Destiny", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 5 cards from your hand. Destroy all cards on the field.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 5, filter = {} })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
