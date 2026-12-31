-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19980975, "Diamond-Dust Cyclone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 monster with 4 or more Fog Counters. Destroy it and then draw 1 card for every 4 Fog Counters that were on it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
