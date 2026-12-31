-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51126152, "Night Express Knight", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Normal Summon this card without Tributing, but its original ATK becomes 0.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
    end,
  }
end)
