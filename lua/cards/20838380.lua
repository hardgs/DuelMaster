-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20838380, "Shark Stickers", function(c)
  c:ignition{
    range = { "hand" },
    description = "When a Fish, Sea Serpent, or Aqua-Type monster is Normal or Special Summoned to your side of the field: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
