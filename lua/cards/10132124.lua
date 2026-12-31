-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10132124, "Wingtortoise", function(c)
  c:ignition{
    range = { "hand", "banished" },
    description = "When a face-up Fish, Sea Serpent, or Aqua-Type monster(s) you control is banished: You can Special Summon this card from your hand or Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
