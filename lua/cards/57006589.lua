-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57006589, "Energy-Absorbing Monolith", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Chain this card to an opponent's card effect that would inflict damage to you. That damage is negated, and you gain Life Points equal to the amount you would have taken.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
