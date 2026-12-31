-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12398280, "Freya, Spirit of Victory", function(c)
  c:continuous{
    range = { "monster" },
    description = "All Fairy-Type monsters you control gain 400 ATK and DEF.",
    stat = { atk = 400, def = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Fairy", kind = "monster" }, t, g) end,
  }
end)
