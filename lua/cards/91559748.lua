-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91559748, "Prickle Fairy", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Your opponent cannot attack Insect monsters. If this card battled a monster, at the end of the Damage Step: Change that monster to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
