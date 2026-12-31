-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30794966, "Hieratic Dragon of Asar", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "You can Special Summon this card (from your hand) by banishing 1 LIGHT Dragon-Type monster and 1 Dragon-Type Normal Monster from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
