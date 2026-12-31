-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86489182, "Simorgh, Bird of Ancestry", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Both players Tribute Summon WIND monsters with 1 less Tribute than required. If you Tribute Summon this card by Tributing only WIND monsters, return up to 2 cards your opponent controls to their owner's hand. This card is treated as a Normal Monster while in your hand.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "WIND", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "tributeSummon", sel = { t = "self" }, tributes = { t = "cards", who = "opponent", where = "monster", filter = { attribute = "WIND", kind = "monster" }, n = { min = 1, max = 2 } } })
    end,
  }
end)
