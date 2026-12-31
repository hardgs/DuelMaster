-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1149109, "Deck Lockdown", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Neither player can add cards from the Deck to their hand except by drawing them. Monsters cannot be Special Summoned from the Main Deck. Destroy this card during your 2nd Standby Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
