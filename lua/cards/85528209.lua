-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85528209, "Superheavy Samurai Beast Kyubi", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card can attack while in face-up Defense Position. If it does, apply its DEF for damage calculation. If you have no Spell/Trap Cards in your Graveyard, this card gains 900 DEF for each Special Summoned monster your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 900 })
    end,
  }
end)
