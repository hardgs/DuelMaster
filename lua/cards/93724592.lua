-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93724592, "Karakuri Ninja mdl 339 \"Sazank\"", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card is selected as an attack target, change it to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card is flipped face-up, select 1 face-up monster on the field, and send it to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
