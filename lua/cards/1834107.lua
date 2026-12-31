-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1834107, "Wattcine", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a Thunder-Type monster you control inflicts Battle Damage to your opponent, gain Life Points equal to the damage inflicted.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
