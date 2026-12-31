-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93187568, "Spell Striker", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "You can Special Summon this card (from your hand) by banishing 1 Spell Card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly.",
    props = { "direct_attack" },
  }
end)
