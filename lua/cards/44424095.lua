-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44424095, "Morphtronic Accelerator", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Return 1 \"Morphtronic\" monster from your hand to the Deck. Destroy 1 card on the field, and draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
