-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59907935, "Cyber Archfiend", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your End Phase, if you have 1 or more card(s) in your hand, destroy this card.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
