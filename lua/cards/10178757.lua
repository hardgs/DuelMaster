-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10178757, "R-Genex Oracle", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is added from your Deck to your hand by the effect of a \"Genex\" monster, you can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
