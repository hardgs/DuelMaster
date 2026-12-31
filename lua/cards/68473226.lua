-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68473226, "Hardened Armed Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "(This card is not treated as an \"Armed Dragon\" card.)\nYou can Special Summon this card (from your hand) by sending 1 Level 8 or higher monster from your hand to the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If you Tribute this card for the Tribute Summon of a Level 7 or higher monster, that monster cannot be destroyed by card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", levelMin = 7 }, t, g) end,
  }
end)
