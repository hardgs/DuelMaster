-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1595137, "Evolved Daneen", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 \"GMX\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "GY: Special Summon this card." }, "Choose an effect")
      if opt == 1 then
        if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      end
    end,
  }
end)
