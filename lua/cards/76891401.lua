-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76891401, "Sea Dragon Lord Gishilnodon", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a face-up Level 3 or lower monster on the field is sent to the Graveyard, this card's ATK becomes 3000 until the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 3000 })
    end,
  }
end)
