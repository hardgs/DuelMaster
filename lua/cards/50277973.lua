-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50277973, "Swamp Mirrorer", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by declaring 1 Monster Type and 1 Attribute; Special Summon this card as a Normal Monster (Level 4/ATK 1800/DEF 1000) with that Type and Attribute. (This card is also still a Trap Card.)",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
