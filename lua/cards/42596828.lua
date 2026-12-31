-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42596828, "Dracoon Lamp", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can discard 1 Wyrm monster; this card gains 1000 DEF until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Wyrm", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 1000 })
    end,
  }
end)
