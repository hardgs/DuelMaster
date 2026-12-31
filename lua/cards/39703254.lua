-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39703254, "Inmato", function(c)
  c:ignition{
    range = { "monster" },
    description = "When 1 other face-up Plant-Type monster is targeted by the effect of a Spell or Trap Card your opponent controls, you can Tribute this card to draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
