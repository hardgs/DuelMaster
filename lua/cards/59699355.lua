-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59699355, "Scrap Rage", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during damage calculation, if a Defense Position \"Scrap\" monster on the field is being attacked. It gains 2000 DEF and is destroyed at the end of the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 2000 })
    end,
  }
end)
