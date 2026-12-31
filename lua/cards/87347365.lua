-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87347365, "Revival Golem", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is sent from your Deck to the Graveyard: Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon this card from the Graveyard.", "Add this card from the Graveyard to your hand." }, "Choose an effect")
      if opt == 1 then
        if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
