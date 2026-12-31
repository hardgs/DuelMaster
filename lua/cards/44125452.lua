-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44125452, "Rose Fairy", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is added from your Deck to your hand by a card effect: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
