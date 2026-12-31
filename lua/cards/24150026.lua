-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24150026, "Karakuri Muso mdl 818 \"Haipa\"", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card is selected as an attack target, change it to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
