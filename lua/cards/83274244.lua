-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83274244, "Dododo Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Normal Summon this card without Tributing, but its original ATK becomes 1800.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1800 })
    end,
  }
end)
