-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34796454, "Triple Star Trion", function(c)
  c:ignition{
    range = { "grave" },
    description = "During the End Phase, if this card is in the Graveyard because it was sent there this turn as a Tribute for a successful Tribute Summon: You can Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
