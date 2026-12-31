-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94766498, "Chronomaly Aztec Mask Golem", function(c)
  c:ignition{
    range = { "hand" },
    description = "During your turn, if you have activated a \"Chronomaly\" Spell Card previously this turn, you can Special Summon this card (from your hand).",
    condition = function(g) return g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
