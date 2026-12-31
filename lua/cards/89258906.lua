-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89258906, "Blackwing - Breeze the Zephyr", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is added from your Deck to your hand by a card effect: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
