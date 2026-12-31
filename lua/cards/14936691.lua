-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14936691, "Worm Erokin", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Special Summoned. Once per turn, select 1 face-up Reptile-Type \"Worm\" monster on the field and change it to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
