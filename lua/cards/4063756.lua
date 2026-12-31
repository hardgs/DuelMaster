-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4063756, "Mediclius the Extraordinary Power Patron", function(c)
  c:ignition{
    range = { "monster" },
    description = "Gains these effects based on the number of monsters it points to.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: Once per turn, during your Main Phase: You can negate the effects of all fac", "2+: Unaffected by your opponent's activated effects.", "3: Once per opponent's turn (Quick Effect): You can banish this card, also all c" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
        kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
