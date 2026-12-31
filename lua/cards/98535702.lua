-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98535702, "Damage Vaccine Omega MAX", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When you take damage by battle or by a card effect: Gain Life Points equal to the damage you took.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
