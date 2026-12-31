-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83986578, "King Tiger Wanghu", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a monster(s) with 1400 or less ATK is Normal Summoned or Special Summoned: Destroy those monsters with 1400 or less ATK.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
