-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40465719, "Common Charity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Draw 2 cards, then banish 1 Normal Monster from your hand, or, if you do not have any in your hand, send your entire hand to the GY.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
