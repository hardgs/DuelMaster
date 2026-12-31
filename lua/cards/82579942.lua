-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82579942, "Lightray Madoor", function(c)
  c:ignition{
    range = { "hand", "banished" },
    description = "If 3 or more of your LIGHT monsters are banished, you can Special Summon this card (from your hand).",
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
