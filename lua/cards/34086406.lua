-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34086406, "Lavalval Chain", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card to activate 1 of these effects; \u{25cf} Send 1 card from your Deck to the Graveyard.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Choose 1 monster from your Deck and place it on top of your Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      end
    end,
  }
end)
