-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24348804, "Lose 1 Turn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card only if you currently control no Special Summoned monsters. While a monster is face-up on the field, negate its effects during the turn that monster was Special Summoned. If an Effect Monster(s) is Special Summoned in Attack Position: Change it to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
