-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54977057, "Cards from the Sky", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish 1 LIGHT Fairy monster in your hand, and if you do, draw 2 cards. You cannot Special Summon or conduct your Battle Phase the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { race = "Fairy", attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
