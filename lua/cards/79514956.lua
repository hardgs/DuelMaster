-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79514956, "Elegy the Melodious Diva", function(c)
  c:continuous{
    range = { "monster" },
    description = "Special Summoned \"Melodious\" monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "melodious" }, kind = "monster" }, t, g) end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card was Special Summoned, all Fairy-Type monsters you control gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Fairy", kind = "monster" }, t, g) end,
  }
end)
