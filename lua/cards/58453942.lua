-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58453942, "Psychic Snail", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can pay 800 Life Points and select 1 other face-up Psychic-Type monster you control. That monster can attack twice during each Battle Phase. This card cannot attack the turn you activate this effect.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
