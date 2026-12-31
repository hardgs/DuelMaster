-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1586457, "Deep-Space Cruiser IX", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by sending 1 other Machine-Type monster from your hand to the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
