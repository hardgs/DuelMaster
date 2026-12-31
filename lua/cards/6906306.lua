-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6906306, "Rubysapphirus, the Adamant Jewel", function(c)
  c:ignition{
    range = { "monster" },
    description = "Gains the following effects, based on the Attributes of its attached materials.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "FIRE: When this card declares an attack on a monster with higher ATK: You can ma", "WATER: Once per opponent's turn (Quick Effect): You can target 1 card you contro" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "scaleStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
      end
    end,
  }
end)
