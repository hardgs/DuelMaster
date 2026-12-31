-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67757079, "King of the Beasts", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute 1 face-up \"Moja\" you control to Special Summon this card from your hand or Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
