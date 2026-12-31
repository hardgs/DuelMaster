-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72237166, "Samsara Kaiser", function(c)
  c:ignition{
    range = { "monster" },
    description = "When you Tribute Summon a monster by Tributing this card, return this card to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
