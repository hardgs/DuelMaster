-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66378485, "Neo Flamvell Origin", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a face-up \"Flamvell\" monster, except \"Neo Flamvell Origin\", and your opponent has 3 or less cards in their Graveyard, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
