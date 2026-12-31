-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19028307, "Beast Machine King Barbaros \u{dc}r", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by banishing 1 Machine-Type monster and 1 Beast-Warrior-Type monster from your hand, field, and/or Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
