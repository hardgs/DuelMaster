-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52222372, "Genex Turbine", function(c)
  c:continuous{
    range = { "monster" },
    description = "All face-up \"Genex\" monsters you control gain 400 ATK.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "genex" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
