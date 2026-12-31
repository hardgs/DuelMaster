-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8487449, "Jester Confit", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) in Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
