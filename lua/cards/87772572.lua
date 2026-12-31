-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87772572, "Quantum Cat", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by declaring 1 Monster Type and 1 Attribute; Special Summon this card as a Normal Monster (Level 4/ATK 0/DEF 2200) with that Type and Attribute. (This card is also still a Trap Card.)",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
