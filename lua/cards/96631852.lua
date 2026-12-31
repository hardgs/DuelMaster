-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96631852, "Impenetrable Formation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 monster on your side of the field to activate this card. While you have 2 or more monsters on your side of the field, and all monsters on your side of the field are in Defense Position, the selected monster gains 700 DEF.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 700 })
    end,
  }
end)
