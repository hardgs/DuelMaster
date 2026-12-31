-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82315772, "Heraldic Beast Eale", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control 2 or more \"Heraldic Beast\" monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
