-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95466842, "Mermail Abysslung", function(c)
  c:continuous{
    range = { "monster" },
    description = "All WATER monsters you control gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "WATER", kind = "monster" }, t, g) end,
  }
end)
