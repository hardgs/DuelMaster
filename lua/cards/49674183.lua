-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49674183, "Fallen Angel of Roses", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by returning 1 Plant-Type monster you control to the hand, except \"Fallen Angel of Roses\", but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
