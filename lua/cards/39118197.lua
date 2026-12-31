-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39118197, "Karakuri Bushi mdl 6318 \"Muzanichiha\"", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card is selected as an attack target, change it to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If another \"Karakuri\" monster on the field is destroyed, this card gains 400 ATK.",
    stat = { atk = 400 },
  }
end)
