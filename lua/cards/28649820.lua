-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28649820, "Embodiment of Apophis", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During either player's Main Phase: Special Summon this card as a Normal Monster (Reptile-Type/EARTH/Level 4/ATK 1600/DEF 1800). (This card is also still a Trap Card.)",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
