-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14778250, "The Tricky", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by discarding 1 card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
