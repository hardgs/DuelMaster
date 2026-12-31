-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41685633, "Thunder Dragon Titan", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "When a Thunder monster's effect is activated in the hand, even during the Damage Step (Quick Effect): You can destroy 1 card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card would be destroyed by card effect, you can banish 2 cards from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = {}, n = { min = 2, max = 2 } } })
    end,
  }
end)
