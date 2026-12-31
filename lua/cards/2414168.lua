-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2414168, "Interrupt Resistor", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you take battle damage: You can Special Summon this card from your hand, and if you do, it gains ATK equal to the damage you took.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
