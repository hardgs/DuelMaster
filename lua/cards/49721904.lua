-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49721904, "Legendary Six Samurai - Kizan", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a \"Six Samurai\" monster with a different name, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control 2 or more other \"Six Samurai\" monsters, this card gains 300 ATK and DEF.",
    stat = { atk = 300, def = 300 },
  }
end)
