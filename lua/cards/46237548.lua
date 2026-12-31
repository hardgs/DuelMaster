-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46237548, "Knight of the Red Lotus", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you have exactly 3 Normal Monsters in your Graveyard, you can Special Summon this card from your hand by removing from play 2 Normal Monsters from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
