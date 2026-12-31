-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66362965, "The Fiend Megacyber", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls at least 2 more monsters than you do, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
