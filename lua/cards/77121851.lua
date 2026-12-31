-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77121851, "Manticore of Darkness", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "During the End Phase of the turn this card was sent to the Graveyard: You can send to the Graveyard 1 Beast, Beast-Warrior, or Winged Beast-Type monster from your hand or your side of the field; Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
