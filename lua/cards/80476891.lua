-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80476891, "Poly-Chemicritter Hydragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When another Gemini monster is Normal Summoned: You can make that monster gain 5", "If a Gemini monster(s) you control would be destroyed by a card effect, you can " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
