-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28190303, "Blackwing - Gladius the Midnight Sun", function(c)
  c:ignition{
    range = { "hand" },
    description = "If the only face-up monster you control is 1 \"Blackwing\" monster other than \"Blackwing - Gladius the Midnight Sun\", you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Once per turn, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
