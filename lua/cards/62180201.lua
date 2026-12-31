-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62180201, "The Wicked Dreadroot", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Special Summoned. This card cannot be Normal Summoned or Set except by Tributing 3 monsters. Halve the ATK and DEF of all monsters on the field, except this card.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, factor = 0.5, dur = "permanent" })
    end,
  }
end)
