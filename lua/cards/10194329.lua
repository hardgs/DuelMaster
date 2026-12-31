-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10194329, "Raidraptor - Avenge Vulture", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you take damage: You can Special Summon this card from your hand, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except \"Raidraptor\" monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
