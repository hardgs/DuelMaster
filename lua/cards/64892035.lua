-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64892035, "Tardy Orc", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot attack the turn it is Normal Summoned.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
