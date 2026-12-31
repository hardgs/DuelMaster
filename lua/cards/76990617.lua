-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76990617, "Sonata the Melodious Diva", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a \"Melodious\" monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While this Special Summoned card is on the field, all Fairy-Type monsters you control gain 500 ATK and DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Fairy", kind = "monster" }, t, g) end,
  }
end)
