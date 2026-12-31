-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64104037, "Ghost Lancer, the Underworld Spearman", function(c)
  c:ignition{
    range = { "hand" },
    description = "If only your opponent controls a monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, except with monsters Special Summoned from the Extra Deck.",
    props = { "indestructible_battle" },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
end)
