-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26775203, "Blackwing - Ghibli the Searing Wind", function(c)
  c:ignition{
    range = { "hand" },
    description = "When your opponent declares a direct attack: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
