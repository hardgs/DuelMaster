-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50323155, "Black Horn of Heaven", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent would Special Summon exactly 1 monster: Negate the Special Summon, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
