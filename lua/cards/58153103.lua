-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58153103, "Armed Dragon Thunder LV10", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card was Special Summoned by the effect of an \"Armed Dragon\" monster, it gains the following effects based on its ATK.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: Its name becomes \"Armed Dragon LV10\".", "10+: Control of it cannot switch.", "100+: Cannot be destroyed by battle.", "1000+: Once per opponent's turn (Quick Effect): You can send 1 card from your ha", "10000+: Once per turn: You can destroy all other cards on the field." }, "Choose an effect")
      if opt == 4 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      end
      if opt == 5 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
