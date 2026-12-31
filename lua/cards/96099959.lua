-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96099959, "X-Saber Palomuro", function(c)
  c:ignition{
    range = { "monster" },
    description = "When another \"Saber\" monster you control is destroyed by battle and sent to the Graveyard, you can pay 500 Life Points to Special Summon this card from the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
