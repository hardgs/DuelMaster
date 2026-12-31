-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48357738, "Tyrant's Tummyache", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate by Tributing 1 monster. Neither player can Special Summon a Level 6 or higher monster. If you have 3 or more cards in your hand, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMin = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
