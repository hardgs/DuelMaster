-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64382839, "Zeta Reticulant", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute 1 \"Eva Token\" to Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
