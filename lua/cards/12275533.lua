-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12275533, "Trifortressops", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "if your opponent Summoned 3 or more monsters this turn: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
