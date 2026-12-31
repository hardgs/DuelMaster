-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18235577, "Silent Strider", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send this card from your hand to the Graveyard to reduce the Level of 1 monster on the field by 1, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
