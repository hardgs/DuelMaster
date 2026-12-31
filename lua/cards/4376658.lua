-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4376658, "Familiar-Possessed - Hiita", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand or Deck) by sending 1 face-up \"Hiita the Fire Charmer\" and 1 face-up FIRE monster you control to the GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card Special Summoned by its own effect attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
end)
