-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1475311, "Allure of Darkness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Draw 2 cards, then banish 1 DARK monster from your hand, or, if you do not have any in your hand, send your entire hand to the GY.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
