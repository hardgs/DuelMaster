-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4483989, "Prepare to Strike Back", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time your opponent declares a face-up Defense Position monster as an attack target, toss a coin and call it. If you call it right, change the targeted monster to Attack Position. If you call it wrong, the controller of this card takes damage equal to the amount that the ATK of the attacking mon",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
