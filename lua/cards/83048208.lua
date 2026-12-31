-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83048208, "Digital Bug LEDybug", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this face-up card is changed from Attack Position to Defense Position: You can add 1 Level 3 Insect monster from your Deck to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When this card destroys a monster by battle, draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
