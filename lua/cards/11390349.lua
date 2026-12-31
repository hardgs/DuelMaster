-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11390349, "Naturia Fruitfly", function(c)
  c:continuous{
    range = { "monster" },
    description = "All face-up monsters your opponent controls lose 300 ATK and DEF for each face-up \"Naturia\" monster you control.",
    stat = { atk = -300, def = -300 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "naturia" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
