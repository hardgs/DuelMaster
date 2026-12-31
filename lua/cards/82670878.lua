-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82670878, "Ogre of the Scarlet Sorrow", function(c)
  c:ignition{
    range = { "hand" },
    description = "During your opponent's turn, when your opponent declares a second direct attack during the same Battle Phase, you can Special Summon this card from your hand.",
    condition = function(g) return (not g.isMyTurn) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
